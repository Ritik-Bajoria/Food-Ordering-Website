using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;
using System.Web.UI;
using System.Web;
using System.Web.Services.Description;
using System.Web.UI.HtmlControls;

namespace OnlineFoodOrdering
{
    public partial class Menu : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ViewState["SelectedCategory"] = "0";
                ViewState["SearchTerm"] = string.Empty;
                BindProducts();
            }
            else if (Request["__EVENTTARGET"] == "AddToCart")
            {
                int productId = Convert.ToInt32(Request["__EVENTARGUMENT"]);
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
            BindCategories();
        }

        private void BindCategories()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["con"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT CategoryID, CategoryName FROM Categories ORDER BY CategoryName";
                SqlCommand cmd = new SqlCommand(query, con);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                // Add "All Categories" row
                DataRow allRow = dt.NewRow();
                //allRow["CategoryID"] = "0";
                //allRow["CategoryName"] = "All Categories";
                //dt.Rows.InsertAt(allRow, 0);

                rptCategories.DataSource = dt;
                rptCategories.DataBind();
            }
        }

        protected void rptCategories_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "SelectCategory")
            {
                ViewState["SelectedCategory"] = e.CommandArgument.ToString();
                ViewState["SearchTerm"] = string.Empty;
                txtSearch.Text = string.Empty;
                BindProducts();
            }
        }

        protected string GetTabClass(object dataItem)
        {
            DataRowView row = (DataRowView)dataItem;
            string categoryId = row["CategoryID"].ToString();
            string selectedCategory = ViewState["SelectedCategory"]?.ToString() ?? "0";

            // Update hidden field with selected tab
            hfSelectedTab.Value = selectedCategory;

            return "nav-link" + (categoryId == selectedCategory ? " active" : "");
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            ViewState["SearchTerm"] = txtSearch.Text.Trim();
            ViewState["SelectedCategory"] = "0"; // Show in All Categories
            BindProducts();
        }

        private void BindProducts()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["con"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = @"SELECT ProductID, ProductName, Description, Price, StockQuantity, 
                        COALESCE(NULLIF(LTRIM(RTRIM(ImageUrl)), ''), '/images/default.jpg') AS ImageUrl,
                        CategoryID FROM Products WHERE 1=1";

                string selectedCategory = ViewState["SelectedCategory"]?.ToString() ?? "0";
                string searchTerm = ViewState["SearchTerm"]?.ToString() ?? "";

                if (selectedCategory != "0")
                {
                    query += " AND CategoryID = @CategoryID";
                }

                if (!string.IsNullOrEmpty(searchTerm))
                {
                    query += " AND (ProductName LIKE @SearchText OR Description LIKE @SearchText)";
                }

                query += " ORDER BY ProductName";

                SqlCommand cmd = new SqlCommand(query, con);

                if (selectedCategory != "0")
                {
                    cmd.Parameters.AddWithValue("@CategoryID", selectedCategory);
                }

                if (!string.IsNullOrEmpty(searchTerm))
                {
                    cmd.Parameters.AddWithValue("@SearchText", $"%{searchTerm}%");
                }

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    rptProducts.DataSource = dt;
                    rptProducts.DataBind();
                    lblNoProducts.Visible = false;
                }
                else
                {
                    rptProducts.DataSource = null;
                    rptProducts.DataBind();
                    lblNoProducts.Visible = true;
                }
            }
        }



        protected void CategoryTab_Click(object sender, EventArgs e)
        {
            // Reset all tab styles first
            ResetTabStyles();

            // Set the clicked tab as active
            LinkButton clickedTab = (LinkButton)sender;
            clickedTab.CssClass = "nav-link active";

            // Store selected category
            ViewState["SelectedCategory"] = clickedTab.CommandArgument;
            ViewState["SearchTerm"] = string.Empty;
            txtSearch.Text = string.Empty;

            // Bind products for the selected category
            BindProducts();
        }
        private void ResetTabStyles()
        {
            // Reset All Categories tab
            lnkAllCategories.CssClass = "nav-link";

            // Reset other category tabs
            foreach (RepeaterItem item in rptCategories.Items)
            {
                LinkButton tab = (LinkButton)item.FindControl("lnkCategory");
                tab.CssClass = "nav-link";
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
    }
}