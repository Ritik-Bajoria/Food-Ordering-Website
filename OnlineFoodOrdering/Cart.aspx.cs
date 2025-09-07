using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

namespace OnlineFoodOrdering
{
    public partial class Cart : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserID"] == null)
                {
                    Response.Redirect("Login.aspx?returnUrl=Cart.aspx");
                }
                else
                {
                    BindCartItems();
                }
            }
        }

        private void BindCartItems()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["con"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = @"SELECT c.CartID, c.ProductID, p.ProductName, p.Price, c.Quantity, 
                                COALESCE(NULLIF(LTRIM(RTRIM(p.ImageUrl)), ''), '/images/default.png') AS ImageUrl
                                FROM Cart c
                                INNER JOIN Products p ON c.ProductID = p.ProductID
                                WHERE c.UserID = @UserID";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@UserID", Session["UserID"]);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    rptCartItems.DataSource = dt;
                    rptCartItems.DataBind();
                    pnlCartItems.Visible = true;
                    pnlCartSummary.Visible = true;
                    pnlEmptyCart.Visible = false;
                    CalculateTotals(dt);
                }
                else
                {
                    pnlCartItems.Visible = false;
                    pnlCartSummary.Visible = false;
                    pnlEmptyCart.Visible = true;
                }
            }
        }

        private void CalculateTotals(DataTable cartItems)
        {
            decimal subtotal = 0;
            foreach (DataRow row in cartItems.Rows)
            {
                subtotal += Convert.ToDecimal(row["Price"]) * Convert.ToInt32(row["Quantity"]);
            }

            decimal deliveryFee = 2.99m; // Could be dynamic based on business rules
            decimal total = subtotal + deliveryFee;

            lblSubtotal.InnerText = subtotal.ToString("C");
            lblDeliveryFee.InnerText = deliveryFee.ToString("C");
            lblTotal.InnerText = total.ToString("C");
        }

        protected void rptCartItems_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int productId = Convert.ToInt32(e.CommandArgument);
            int userId = Convert.ToInt32(Session["UserID"]);

            switch (e.CommandName)
            {
                case "Increase":
                    UpdateCartItemQuantity(userId, productId, 1);
                    break;
                case "Decrease":
                    UpdateCartItemQuantity(userId, productId, -1);
                    break;
                case "Remove":
                    RemoveCartItem(userId, productId);
                    break;
            }

            BindCartItems();
        }

        private void UpdateCartItemQuantity(int userId, int productId, int change)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["con"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                // First get current quantity
                string getQuery = "SELECT Quantity FROM Cart WHERE UserID = @UserID AND ProductID = @ProductID";
                SqlCommand getCmd = new SqlCommand(getQuery, con);
                getCmd.Parameters.AddWithValue("@UserID", userId);
                getCmd.Parameters.AddWithValue("@ProductID", productId);

                con.Open();
                int currentQuantity = (int)getCmd.ExecuteScalar();
                int newQuantity = currentQuantity + change;

                if (newQuantity > 0)
                {
                    // Update quantity
                    string updateQuery = "UPDATE Cart SET Quantity = @Quantity WHERE UserID = @UserID AND ProductID = @ProductID";
                    SqlCommand updateCmd = new SqlCommand(updateQuery, con);
                    updateCmd.Parameters.AddWithValue("@Quantity", newQuantity);
                    updateCmd.Parameters.AddWithValue("@UserID", userId);
                    updateCmd.Parameters.AddWithValue("@ProductID", productId);
                    updateCmd.ExecuteNonQuery();
                }
                else
                {
                    // Remove item if quantity would be 0 or less
                    RemoveCartItem(userId, productId);
                }
            }
        }

        private void RemoveCartItem(int userId, int productId)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["con"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "DELETE FROM Cart WHERE UserID = @UserID AND ProductID = @ProductID";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@UserID", userId);
                cmd.Parameters.AddWithValue("@ProductID", productId);

                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        protected void btnCheckout_Click(object sender, EventArgs e)
        {
            if (Session["UserID"] != null)
            {
                Response.Redirect("Checkout.aspx");
            }
            else
            {
                Response.Redirect("Login.aspx?returnUrl=Cart.aspx");
            }
        }
    }
}