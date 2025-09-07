using System;
using System.Data;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Text;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace OnlineFoodOrdering
{
    public partial class Profile : System.Web.UI.Page
    {
        private string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["con"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserID"] == null)
                {
                    Response.Redirect("Login.aspx");
                }
                else
                {
                    LoadUserProfile();
                    LoadOrderHistory();
                }
            }
        }

        private void LoadUserProfile()
        {
            int userId = Convert.ToInt32(Session["UserID"]);

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = "SELECT FullName, Email, PhoneNumber, Address FROM Users WHERE UserID = @UserID";
                SqlCommand command = new SqlCommand(query, connection);
                command.Parameters.AddWithValue("@UserID", userId);

                try
                {
                    connection.Open();
                    SqlDataReader reader = command.ExecuteReader();

                    if (reader.Read())
                    {
                        txtFullName.Text = reader["FullName"].ToString();
                        txtEmail.Text = reader["Email"].ToString();
                        txtPhone.Text = reader["PhoneNumber"] != DBNull.Value ? reader["PhoneNumber"].ToString() : "";
                        txtAddress.Text = reader["Address"] != DBNull.Value ? reader["Address"].ToString() : "";
                    }
                    reader.Close();
                }
                catch (Exception ex)
                {
                    ShowAlert("lblProfileMessage", "Error loading profile: " + ex.Message, false);
                }
            }
        }

        protected void btnUpdateProfile_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                int userId = Convert.ToInt32(Session["UserID"]);

                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = @"UPDATE Users SET 
                                    FullName = @FullName, 
                                    PhoneNumber = @PhoneNumber, 
                                    Address = @Address 
                                    WHERE UserID = @UserID";
                    SqlCommand command = new SqlCommand(query, connection);
                    command.Parameters.AddWithValue("@FullName", txtFullName.Text.Trim());
                    command.Parameters.AddWithValue("@PhoneNumber", string.IsNullOrEmpty(txtPhone.Text.Trim()) ? (object)DBNull.Value : txtPhone.Text.Trim());
                    command.Parameters.AddWithValue("@Address", string.IsNullOrEmpty(txtAddress.Text.Trim()) ? (object)DBNull.Value : txtAddress.Text.Trim());
                    command.Parameters.AddWithValue("@UserID", userId);

                    try
                    {
                        connection.Open();
                        int rowsAffected = command.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            ShowAlert("lblProfileMessage", "Profile updated successfully!", true);
                        }
                        else
                        {
                            ShowAlert("lblProfileMessage", "No changes were made to your profile.", false);
                        }
                    }
                    catch (Exception ex)
                    {
                        ShowAlert("lblProfileMessage", "Error updating profile: " + ex.Message, false);
                    }
                }
            }
        }

        protected void btnChangePassword_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                int userId = Convert.ToInt32(Session["UserID"]);
                string currentPassword = txtCurrentPassword.Text.Trim();
                string newPassword = txtNewPassword.Text.Trim();

                if (VerifyCurrentPassword(userId, currentPassword))
                {
                    if (UpdatePassword(userId, newPassword))
                    {
                        ShowAlert("lblPasswordMessage", "Password changed successfully!", true);
                        // Clear fields
                        txtCurrentPassword.Text = "";
                        txtNewPassword.Text = "";
                        txtConfirmPassword.Text = "";
                    }
                    else
                    {
                        ShowAlert("lblPasswordMessage", "Error changing password. Please try again.", false);
                    }
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "alert",
"alert('Please enter the correct current password');", true);
                }
            }
        }

        private bool VerifyCurrentPassword(int userId, string currentPassword)
        {
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = "SELECT PasswordHash FROM Users WHERE UserID = @UserID";
                SqlCommand command = new SqlCommand(query, connection);
                command.Parameters.AddWithValue("@UserID", userId);

                try
                {
                    connection.Open();
                    string storedPasswordHash = command.ExecuteScalar()?.ToString();

                    // In production, use proper password hashing like BCrypt
                    return storedPasswordHash == HashPassword(currentPassword);
                }
                catch
                {
                    return false;
                }
            }
        }

        private bool UpdatePassword(int userId, string newPassword)
        {
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = "UPDATE Users SET PasswordHash = @PasswordHash WHERE UserID = @UserID";
                SqlCommand command = new SqlCommand(query, connection);
                command.Parameters.AddWithValue("@PasswordHash", HashPassword(newPassword));
                command.Parameters.AddWithValue("@UserID", userId);

                try
                {
                    connection.Open();
                    int rowsAffected = command.ExecuteNonQuery();
                    return rowsAffected > 0;
                }
                catch
                {
                    return false;
                }
            }
        }

        private string HashPassword(string password)
        {
            using (SHA256 sha256 = SHA256.Create())
            {
                byte[] hashedBytes = sha256.ComputeHash(Encoding.UTF8.GetBytes(password));
                StringBuilder builder = new StringBuilder();
                for (int i = 0; i < hashedBytes.Length; i++)
                {
                    builder.Append(hashedBytes[i].ToString("x2"));
                }
                return builder.ToString();
            }
        }

        private void LoadOrderHistory()
        {
            int userId = Convert.ToInt32(Session["UserID"]);

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = @"SELECT OrderID, OrderDate, TotalAmount, OrderStatus, PaymentStatus 
                                FROM Orders 
                                WHERE UserID = @UserID 
                                ORDER BY OrderDate DESC";
                SqlCommand command = new SqlCommand(query, connection);
                command.Parameters.AddWithValue("@UserID", userId);

                try
                {
                    connection.Open();
                    SqlDataAdapter adapter = new SqlDataAdapter(command);
                    DataTable dt = new DataTable();
                    adapter.Fill(dt);

                    if (dt.Rows.Count > 0)
                    {
                        rptOrders.DataSource = dt;
                        rptOrders.DataBind();
                        pnlNoOrders.Visible = false;
                    }
                    else
                    {
                        pnlNoOrders.Visible = true;
                    }
                }
                catch (Exception ex)
                {
                    ShowAlert("lblOrderMessage", "Error loading order history: " + ex.Message, false);
                }
            }
        }

        protected void rptOrders_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            {
                DataRowView row = (DataRowView)e.Item.DataItem;
                int orderId = Convert.ToInt32(row["OrderID"]);

                Repeater rptOrderItems = (Repeater)e.Item.FindControl("rptOrderItems");

                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = @"SELECT p.ProductName, oi.Quantity, oi.UnitPrice, 
                                   (oi.Quantity * oi.UnitPrice) AS Subtotal
                                   FROM OrderItems oi
                                   INNER JOIN Products p ON oi.ProductID = p.ProductID
                                   WHERE oi.OrderID = @OrderID";
                    SqlCommand command = new SqlCommand(query, connection);
                    command.Parameters.AddWithValue("@OrderID", orderId);

                    SqlDataAdapter adapter = new SqlDataAdapter(command);
                    DataTable dt = new DataTable();
                    adapter.Fill(dt);

                    rptOrderItems.DataSource = dt;
                    rptOrderItems.DataBind();
                }
            }
        }

        public string GetStatusBadgeClass(string status)
        {
            switch (status)
            {
                case "Pending": return "badge-warning";
                case "Canceled": return "badge-danger";
                case "Out for Delivery": return "badge-info";
                case "Delivered": return "badge-success";
                default: return "badge-secondary";
            }
        }

        public string GetPaymentBadgeClass(string status)
        {
            switch (status)
            {
                case "Pending": return "badge-warning";
                case "Paid": return "badge-success";
                default: return "badge-secondary";
            }
        }

        protected void btnCancelOrder_Click(object sender, EventArgs e)
        {
            Button btn = (Button)sender;
            int orderId = Convert.ToInt32(btn.CommandArgument);

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = @"UPDATE Orders SET OrderStatus = 'Canceled' 
                                WHERE OrderID = @OrderID AND UserID = @UserID 
                                AND OrderStatus = 'Pending'";
                SqlCommand command = new SqlCommand(query, connection);
                command.Parameters.AddWithValue("@OrderID", orderId);
                command.Parameters.AddWithValue("@UserID", Convert.ToInt32(Session["UserID"]));

                try
                {
                    connection.Open();
                    int rowsAffected = command.ExecuteNonQuery();

                    if (rowsAffected > 0)
                    {
                        ShowAlert("lblOrderMessage", "Order #" + orderId + " has been canceled.", true);
                        LoadOrderHistory();
                    }
                    else
                    {
                        ShowAlert("lblOrderMessage", "Order could not be canceled. It may have already been processed.", false);
                    }
                }
                catch (Exception ex)
                {
                    ShowAlert("lblOrderMessage", "Error canceling order: " + ex.Message, false);
                }
            }
        }

        private void ShowAlert(string controlId, string message, bool isSuccess)
        {
            string script = $"showAlert('{controlId}', '{message.Replace("'", "\\'")}', {(isSuccess ? "true" : "false")});";
            ScriptManager.RegisterStartupScript(this, GetType(), "ShowAlert", script, true);
        }
    }
}