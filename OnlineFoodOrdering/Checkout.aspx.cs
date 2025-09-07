using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;
using System.Net.Mail;
using System.Net;
using System.Web.UI;
using System.Web.Services.Description;

namespace OnlineFoodOrdering
{
    public partial class Checkout : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserID"] == null)
                {
                    Response.Redirect("Login.aspx?returnUrl=Checkout.aspx");
                }
                else
                {
                    LoadUserAddress();
                    LoadOrderSummary();
                }
            }
        }

        private void LoadUserAddress()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["con"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT FullName, Address, PhoneNumber FROM Users WHERE UserID = @UserID";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@UserID", Session["UserID"]);

                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    // Check if address exists
                    if (!string.IsNullOrEmpty(reader["Address"].ToString()))
                    {
                        string address = $"{reader["FullName"]}<br>{reader["Address"]}<br>{reader["PhoneNumber"]}";
                        lblSavedAddressText.Text = address;

                        // Pre-fill new address form
                        txtFullName.Text = reader["FullName"].ToString();
                        txtAddress.Text = reader["Address"].ToString();
                        txtPhone.Text = reader["PhoneNumber"].ToString();

                        rbSavedAddress.Enabled = true;
                        rbSavedAddress.Checked = true;
                    }
                    else
                    {
                        // No saved address, force new address
                        rbSavedAddress.Enabled = false;
                        rbNewAddress.Checked = true;
                        pnlSavedAddress.Visible = false;
                        pnlNewAddress.Visible = true;

                        // Still pre-fill available info
                        txtFullName.Text = reader["FullName"].ToString();
                        txtPhone.Text = reader["PhoneNumber"].ToString();
                    }
                }
                reader.Close();
            }
        }

        private void LoadOrderSummary()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["con"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = @"SELECT p.ProductID, p.ProductName, p.Price, c.Quantity, 
                                COALESCE(NULLIF(LTRIM(RTRIM(p.ImageUrl)), ''), '/images/default.png') AS ImageUrl
                                FROM Cart c
                                INNER JOIN Products p ON c.ProductID = p.ProductID
                                WHERE c.UserID = @UserID";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@UserID", Session["UserID"]);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptOrderItems.DataSource = dt;
                rptOrderItems.DataBind();

                // Calculate totals
                decimal subtotal = 0;
                foreach (DataRow row in dt.Rows)
                {
                    subtotal += Convert.ToDecimal(row["Price"]) * Convert.ToInt32(row["Quantity"]);
                }

                decimal deliveryFee = 2.99m;
                decimal total = subtotal + deliveryFee;

                lblSubtotal.InnerText = subtotal.ToString("C");
                lblDeliveryFee.InnerText = deliveryFee.ToString("C");
                lblTotal.InnerText = total.ToString("C");

                // Store total in hidden field for later use
                hfOrderTotal.Value = total.ToString();
            }
        }

        protected void AddressOption_Changed(object sender, EventArgs e)
        {
            pnlSavedAddress.Visible = rbSavedAddress.Checked;
            pnlNewAddress.Visible = rbNewAddress.Checked;
        }

        protected void btnPlaceOrder_Click(object sender, EventArgs e)
        {
            if (Page.IsValid) // Add this check
            {
                // Get delivery address
                string deliveryAddress;
                if (rbSavedAddress.Checked)
                {
                    deliveryAddress = lblSavedAddressText.Text.Replace("<br>", ", ");
                }
                else
                {
                    // Validate new address
                    if (string.IsNullOrEmpty(txtFullName.Text) || string.IsNullOrEmpty(txtAddress.Text) || string.IsNullOrEmpty(txtPhone.Text))
                    {
                        ShowError("Please fill in all address fields");
                        return;
                    }
                    deliveryAddress = $"{txtFullName.Text}, {txtAddress.Text}, {txtPhone.Text}";
                }

                // Store order details in session for the payment modal
                Session["DeliveryAddress"] = deliveryAddress;
                Session["OrderTotal"] = hfOrderTotal.Value;
                ScriptManager.RegisterStartupScript(this, GetType(), "showModal",
        "setTimeout(function() { $('#paymentModal').modal('show'); }, 100);", true);

            }
        }

        protected void btnProcessPayment_Click(object sender, EventArgs e)
        {
            if (Page.IsValid) // Add this check
            {
                if (string.IsNullOrEmpty(txtEmail.Text))
                {
                    ShowError("Please enter a valid email address for order confirmation");
                    return;
                }

                // Validate payment details if online payment selected
                if (rbOnlinePayment.Checked)
                {
                    if (string.IsNullOrEmpty(txtCardNumber.Text) || string.IsNullOrEmpty(txtCardName.Text) ||
                        string.IsNullOrEmpty(txtExpiryDate.Text) || string.IsNullOrEmpty(txtCVV.Text))
                    {
                        ShowError("Please fill in all payment details");
                        return;
                    }
                }

                // Create order in database
                int orderId = CreateOrder();

                if (orderId > 0)
                {
                    // Process payment
                    bool paymentSuccess = rbCashOnDelivery.Checked ? true : ProcessOnlinePayment(orderId);

                    if (paymentSuccess)
                    {
                        // Send confirmation email
                        SendConfirmationEmail(orderId, txtEmail.Text);

                        // Clear cart
                        ClearCart();

                        // Set confirmation details
                        litConfirmationEmail.Text = txtEmail.Text;
                        litOrderId.Text = orderId.ToString();

                        // Show confirmation modal
                        ScriptManager.RegisterStartupScript(this, GetType(), "showConfirmation",
        "setTimeout(function() { $('#confirmationModal').modal('show'); }, 100);", true);
                    }
                    else
                    {
                        ShowError("Payment processing failed. Please try another payment method.");
                    }
                }
                else
                {
                    ShowError("Failed to create order. Please try again.");
                }
            }
        }

        private int CreateOrder()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["con"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                // Get order details from session
                string deliveryAddress = Session["DeliveryAddress"].ToString();
                decimal total = Convert.ToDecimal(Session["OrderTotal"]);

                // Create order
                string orderQuery = @"INSERT INTO Orders (UserID, TotalAmount, OrderStatus, PaymentStatus, DeliveryAddress, PaymentMethod, Email)
                                    VALUES (@UserID, @TotalAmount,'Pending', @PaymentStatus, @DeliveryAddress, @PaymentMethod, @Email);
                                    SELECT SCOPE_IDENTITY();";

                SqlCommand orderCmd = new SqlCommand(orderQuery, con);
                orderCmd.Parameters.AddWithValue("@UserID", Session["UserID"]);
                orderCmd.Parameters.AddWithValue("@TotalAmount", total);
                orderCmd.Parameters.AddWithValue("@DeliveryAddress", deliveryAddress);
                orderCmd.Parameters.AddWithValue("@PaymentMethod", rbOnlinePayment.Checked ? "Online" : "Cash on Delivery");
                orderCmd.Parameters.AddWithValue("@PaymentStatus", rbOnlinePayment.Checked ? "Paid" : "Pending");
                orderCmd.Parameters.AddWithValue("@Email", txtEmail.Text);

                con.Open();
                int orderId = Convert.ToInt32(orderCmd.ExecuteScalar());

                if (orderId > 0)
                {
                    // Add order items
                    string itemsQuery = @"INSERT INTO OrderItems (OrderID, ProductID, Quantity, UnitPrice)
                                        VALUES (@OrderID, @ProductID, @Quantity, @UnitPrice)";

                    foreach (DataRow row in GetCartItems().Rows)
                    {
                        SqlCommand itemsCmd = new SqlCommand(itemsQuery, con);
                        itemsCmd.Parameters.AddWithValue("@OrderID", orderId);
                        itemsCmd.Parameters.AddWithValue("@ProductID", row["ProductID"]);
                        itemsCmd.Parameters.AddWithValue("@Quantity", row["Quantity"]);
                        itemsCmd.Parameters.AddWithValue("@UnitPrice", row["Price"]);
                        itemsCmd.ExecuteNonQuery();
                    }

                    // Record payment
                    string paymentQuery = @"INSERT INTO Payments (OrderID, UserID, PaymentMethod, AmountPaid, Status, Email)
                                          VALUES (@OrderID, @UserID, @PaymentMethod, @AmountPaid, @Status, @Email)";

                    SqlCommand paymentCmd = new SqlCommand(paymentQuery, con);
                    paymentCmd.Parameters.AddWithValue("@OrderID", orderId);
                    paymentCmd.Parameters.AddWithValue("@UserID", Session["UserID"]);
                    paymentCmd.Parameters.AddWithValue("@PaymentMethod", rbOnlinePayment.Checked ? "Online" : "Cash on Delivery");
                    paymentCmd.Parameters.AddWithValue("@AmountPaid", total);
                    paymentCmd.Parameters.AddWithValue("@Status", "Completed");
                    paymentCmd.Parameters.AddWithValue("@Email", txtEmail.Text);
                    paymentCmd.ExecuteNonQuery();

                    // Create delivery record
                    string deliveryQuery = @"INSERT INTO Delivery (OrderID, DeliveryStatus)
                                           VALUES (@OrderID, 'Pending')";

                    SqlCommand deliveryCmd = new SqlCommand(deliveryQuery, con);
                    deliveryCmd.Parameters.AddWithValue("@OrderID", orderId);
                    deliveryCmd.ExecuteNonQuery();

                    // Store order ID in session for confirmation
                    Session["OrderID"] = orderId;
                }

                return orderId;
            }
        }

        private bool ProcessOnlinePayment(int orderId)
        {
            // In a real application, this would integrate with a payment gateway
            // For this example, we'll just simulate a successful payment

            string connectionString = ConfigurationManager.ConnectionStrings["con"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                // Update order status
                string orderQuery = @"UPDATE Orders 
                                    SET OrderStatus = 'Processing', 
                                        PaymentStatus = 'Paid'
                                    WHERE OrderID = @OrderID";

                SqlCommand orderCmd = new SqlCommand(orderQuery, con);
                orderCmd.Parameters.AddWithValue("@OrderID", orderId);

                // Update payment status
                string paymentQuery = @"UPDATE Payments 
                                      SET Status = 'Completed',
                                          PaymentDate = GETDATE()
                                      WHERE OrderID = @OrderID";

                SqlCommand paymentCmd = new SqlCommand(paymentQuery, con);
                paymentCmd.Parameters.AddWithValue("@OrderID", orderId);

                con.Open();
                int orderRows = orderCmd.ExecuteNonQuery();
                int paymentRows = paymentCmd.ExecuteNonQuery();

                return orderRows > 0 && paymentRows > 0;
            }
        }

        public static void SendConfirmationEmail(int orderId, string email)
        {
            try
            {
                string fromEmail = "ritikagrwl122@gmail.com"; 
                string fromDisplayName = "CuisineCloud";
                string appPassword = "husz nsew aglz ewzj"; 

                // Example/mock data (in real case, fetch from DB using orderId)
                string userName = "Valued Customer";
                string deliveryAddress = "Kathmandu, Nepal";

                var fromAddress = new MailAddress(fromEmail, fromDisplayName);
                var toAddress = new MailAddress(email);
                string subject = $"Your Order Confirmation #{orderId} - CuisineCloud";

                string body = $@"
            <html>
            <head>
                <style>
                    body {{ font-family: 'Segoe UI', sans-serif; }}
                    .container {{ max-width: 600px; margin: auto; background-color: #f9f9f9; padding: 20px; border-radius: 8px; }}
                    .header {{ background-color: #24A13B; color: white; padding: 15px; text-align: center; border-radius: 8px 8px 0 0; }}
                    .content {{ padding: 20px; }}
                    .footer {{ text-align: center; font-size: 12px; color: gray; padding-top: 10px; }}
                </style>
            </head>
            <body>
                <div class='container'>
                    <div class='header'>
                        <h2>Order Confirmation</h2>
                    </div>
                    <div class='content'>
                        <p>Hi {userName},</p>
                        <p>Thank you for your order! We're preparing it for delivery.</p>
                        <h4>Order Details:</h4>
                        <p><strong>Order ID:</strong> {orderId}</p>
                        <p><strong>Delivery Address:</strong> {deliveryAddress}</p>
                        <br/>
                        <p>Enjoy your meal!</p>
                        <p><strong>- CuisineCloud</strong></p>
                    </div>
                    <div class='footer'>
                        <p>© {DateTime.Now.Year} CuisineCloud. All rights reserved.</p>
                    </div>
                </div>
            </body>
            </html>";

                var message = new MailMessage
                {
                    From = fromAddress,
                    Subject = subject,
                    Body = body,
                    IsBodyHtml = true
                };
                message.To.Add(toAddress);

                var smtp = new SmtpClient("smtp.gmail.com", 587)
                {
                    EnableSsl = true,
                    UseDefaultCredentials = false,
                    Credentials = new NetworkCredential(fromEmail, appPassword),
                    DeliveryMethod = SmtpDeliveryMethod.Network
                };

                smtp.Send(message);
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("SendConfirmationEmail Error: " + ex.Message);
            }
        }


        private void ClearCart()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["con"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "DELETE FROM Cart WHERE UserID = @UserID";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@UserID", Session["UserID"]);

                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        private DataTable GetCartItems()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["con"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = @"SELECT c.ProductID, p.Price, c.Quantity
                                FROM Cart c
                                INNER JOIN Products p ON c.ProductID = p.ProductID
                                WHERE c.UserID = @UserID";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@UserID", Session["UserID"]);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                return dt;
            }
        }

        protected void btnConfirmOrder_Click(object sender, EventArgs e)
        {
            Response.Redirect("Default.aspx");
        }

        private void ShowError(string message)
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "showError",
                $"alert('{message.Replace("'", "\\'")}');", true);
        }
    }
}