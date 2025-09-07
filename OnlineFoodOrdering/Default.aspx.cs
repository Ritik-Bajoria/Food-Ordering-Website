using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web;

namespace OnlineFoodOrdering
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Load popular items from database
                LoadPopularItems();

                // Load food categories from database
                LoadFoodCategories();
            }
        }

        private void LoadPopularItems()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["con"].ConnectionString;

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = @"SELECT TOP 4 p.ProductID, p.ProductName, p.Description, p.Price,  CASE 
                       WHEN ISNULL(LTRIM(RTRIM(p.ImageUrl)), '') = '' THEN '/images/default.jpg' 
                       ELSE p.ImageUrl END AS ImageUrl , 
                               ISNULL(AVG(f.Rating), 0) as AverageRating, COUNT(f.FeedbackID) as ReviewCount
                               FROM Products p
                               LEFT JOIN Feedback f ON p.ProductID = f.ProductID
                               GROUP BY p.ProductID, p.ProductName, p.Description, p.Price, p.ImageUrl
                               ORDER BY ReviewCount DESC, AverageRating DESC";

                SqlCommand command = new SqlCommand(query, connection);
                SqlDataAdapter adapter = new SqlDataAdapter(command);
                DataTable dt = new DataTable();

                try
                {
                    connection.Open();
                    adapter.Fill(dt);
                    rptPopularItems.DataSource = dt;
                    rptPopularItems.DataBind();
                }
                catch (Exception ex)
                {
                    // Log error
                    System.Diagnostics.Debug.WriteLine("Error loading popular items: " + ex.Message);
                }
            }
        }

        private void LoadFoodCategories()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["con"].ConnectionString;

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = "SELECT TOP 5 CategoryID, CategoryName, Description FROM Categories ORDER BY CategoryName";

                SqlCommand command = new SqlCommand(query, connection);
                SqlDataAdapter adapter = new SqlDataAdapter(command);
                DataTable dt = new DataTable();

                try
                {
                    connection.Open();
                    adapter.Fill(dt);
                    rptCategories.DataSource = dt;
                    rptCategories.DataBind();
                }
                catch (Exception ex)
                {
                    // Log error
                    System.Diagnostics.Debug.WriteLine("Error loading categories: " + ex.Message);
                }
            }
        }

        protected string GetCategoryIcon(string categoryName)
        {
            switch (categoryName.ToLower())
            {
                case "burgers": return "fas fa-hamburger";
                case "pizza": return "fas fa-pizza-slice";
                case "asian": return "fas fa-utensils";
                case "chicken": return "fas fa-drumstick-bite";
                case "vegetarian": return "fas fa-leaf";
                default: return "fas fa-tags";
            }
        }

        protected string GetRatingStars(object ratingObj)
        {
            if (ratingObj == DBNull.Value) return string.Empty;

            double rating = Convert.ToDouble(ratingObj);
            string stars = "";

            int fullStars = (int)rating;
            bool hasHalfStar = (rating - fullStars) >= 0.5;

            // Full stars
            for (int i = 0; i < fullStars; i++)
            {
                stars += "<i class='fas fa-star'></i>";
            }

            // Half star
            if (hasHalfStar)
            {
                stars += "<i class='fas fa-star-half-alt'></i>";
                fullStars++; // Increment for remaining empty stars
            }

            // Empty stars
            for (int i = fullStars; i < 5; i++)
            {
                stars += "<i class='far fa-star'></i>";
            }

            return stars;
        }

        protected void rptCategories_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "SelectCategory")
            {
                string categoryId = e.CommandArgument.ToString();
                Response.Redirect($"Menu.aspx");
            }
        }
        public static string AddToCart(int productId)
        {
            try
            {
                // Check if user is logged in
                if (HttpContext.Current.Session["UserID"] == null)
                {
                    return "login_required";
                }

                int userId = Convert.ToInt32(HttpContext.Current.Session["UserID"]);
                string connectionString = ConfigurationManager.ConnectionStrings["con"].ConnectionString;

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    con.Open();

                    // First check stock availability
                    string stockQuery = "SELECT StockQuantity FROM Products WHERE ProductID = @ProductID";
                    SqlCommand stockCmd = new SqlCommand(stockQuery, con);
                    stockCmd.Parameters.AddWithValue("@ProductID", productId);
                    int stockQuantity = (int)stockCmd.ExecuteScalar();

                    if (stockQuantity <= 0)
                    {
                        return "out_of_stock";
                    }

                    // Check if product exists in cart
                    string checkQuery = @"
                SELECT CartID, Quantity 
                FROM Cart 
                WHERE UserID = @UserID AND ProductID = @ProductID";

                    SqlCommand checkCmd = new SqlCommand(checkQuery, con);
                    checkCmd.Parameters.AddWithValue("@UserID", userId);
                    checkCmd.Parameters.AddWithValue("@ProductID", productId);

                    using (SqlDataReader reader = checkCmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            // Update existing cart item
                            int cartId = Convert.ToInt32(reader["CartID"]);
                            int currentQuantity = Convert.ToInt32(reader["Quantity"]);
                            reader.Close();

                            string updateQuery = @"
                        UPDATE Cart 
                        SET Quantity = @Quantity 
                        WHERE CartID = @CartID";

                            SqlCommand updateCmd = new SqlCommand(updateQuery, con);
                            updateCmd.Parameters.AddWithValue("@Quantity", currentQuantity + 1);
                            updateCmd.Parameters.AddWithValue("@CartID", cartId);
                            updateCmd.ExecuteNonQuery();
                        }
                        else
                        {
                            reader.Close();

                            // Add new item to cart
                            string insertQuery = @"
                        INSERT INTO Cart (UserID, ProductID, Quantity) 
                        VALUES (@UserID, @ProductID, 1)";

                            SqlCommand insertCmd = new SqlCommand(insertQuery, con);
                            insertCmd.Parameters.AddWithValue("@UserID", userId);
                            insertCmd.Parameters.AddWithValue("@ProductID", productId);
                            insertCmd.ExecuteNonQuery();
                        }
                    }
                    return "success";
                }
            }
            catch (Exception ex)
            {
                return "error";
            }
        }
        protected void rptPopularItems_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "AddToCart")
            {
                int productId = int.Parse(e.CommandArgument.ToString());
                string result = AddToCart(productId);
                if (result == "login_required")
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
                        "Swal.fire({ title: 'Error!', text: 'You need to login first', icon: 'error', timer: 2000, showConfirmButton: false });", true);
                    Response.Redirect("/login.aspx");
                }
                else if (result == "success")
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
                        "Swal.fire('Success!', 'Product added to cart!', 'success');", true);
                    Response.Redirect(Request.RawUrl);
                }
                else if (result == "error")
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
                        "Swal.fire('Error!', 'An error occurred!', 'error');", true);
                }
            }
        }
    }
}