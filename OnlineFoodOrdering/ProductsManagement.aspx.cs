using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace OnlineFoodOrdering
{
    public partial class ProductsManagement : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserID"] == null || Session["UserType"].ToString() != "Admin")
                {
                    Response.Redirect("Login.aspx");
                }
                BindCategories();
                BindProducts();
                BindModalCategories();
            }
            else
            {
                if (Request["__EVENTTARGET"] == "DeleteProduct")
                {
                    int productId = Convert.ToInt32(Request["__EVENTARGUMENT"]);
                    DeleteProduct(productId);
                    BindProducts();
                }
            }
        }
        string connStr = ConfigurationManager.ConnectionStrings["con"].ConnectionString;
        private void BindCategories()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlDataAdapter da = new SqlDataAdapter("SELECT CategoryID, CategoryName FROM Categories ORDER BY CategoryName", con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                ddlCategories.DataSource = dt;
                ddlCategories.DataTextField = "CategoryName";
                ddlCategories.DataValueField = "CategoryID";
                ddlCategories.DataBind();
                ddlCategories.Items.Insert(0, new ListItem("All Categories", "0"));
            }
        }

        private void BindModalCategories()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlDataAdapter da = new SqlDataAdapter("SELECT CategoryID, CategoryName FROM Categories ORDER BY CategoryName", con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                ddlModalCategories.DataSource = dt;
                ddlModalCategories.DataTextField = "CategoryName";
                ddlModalCategories.DataValueField = "CategoryID";
                ddlModalCategories.DataBind();
            }
        }

        private void BindProducts()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"SELECT p.ProductID, p.ProductName, p.CategoryID, c.CategoryName, 
                           p.Description, p.Price, p.StockQuantity, p.ImageUrl
                           FROM Products p
                           INNER JOIN Categories c ON p.CategoryID = c.CategoryID
                           WHERE (@CategoryID = 0 OR p.CategoryID = @CategoryID)
                           AND (@SearchTerm IS NULL OR p.ProductName LIKE '%' + @SearchTerm + '%' 
                           OR p.Description LIKE '%' + @SearchTerm + '%')
                           ORDER BY p.ProductName";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@CategoryID", int.Parse(ddlCategories.SelectedValue));
                    cmd.Parameters.AddWithValue("@SearchTerm", string.IsNullOrEmpty(txtSearch.Text) ? DBNull.Value : (object)txtSearch.Text);

                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);
                        rptProducts.DataSource = dt;
                        rptProducts.DataBind();
                    }
                }
            }
        }


        protected void ddlCategories_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindProducts();
        }

        protected void txtSearch_TextChanged(object sender, EventArgs e)
        {
            BindProducts();
        }

        private void DeleteProduct(int productId)
        {
            // Your delete implementation
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("DELETE FROM Products WHERE ProductID = @ProductID", con);
                cmd.Parameters.AddWithValue("@ProductID", productId);
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }
        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    int productId = 0;
                    if (!string.IsNullOrEmpty(hfProductId.Value) && int.TryParse(hfProductId.Value, out productId))
                    {

                    string imageUrl = SaveUploadedImage();

                    if (productId == 0) // Add new product
                    {
                        string query = @"INSERT INTO Products (ProductName, CategoryID, Description, Price, StockQuantity, ImageUrl)
                                    VALUES (@ProductName, @CategoryID, @Description, @Price, @StockQuantity, @ImageUrl)";

                        SqlCommand cmd = new SqlCommand(query, con);

                        cmd.Parameters.AddWithValue("@ProductName", txtProductName.Text.Trim());
                        cmd.Parameters.AddWithValue("@CategoryID", int.Parse(ddlModalCategories.SelectedValue));
                        cmd.Parameters.AddWithValue("@Description", string.IsNullOrEmpty(txtDescription.Text) ? (object)DBNull.Value : txtDescription.Text.Trim());
                        cmd.Parameters.AddWithValue("@Price", decimal.Parse(txtPrice.Text));
                        cmd.Parameters.AddWithValue("@StockQuantity", int.Parse(txtStock.Text));
                        cmd.Parameters.AddWithValue("@ImageUrl", string.IsNullOrEmpty(imageUrl) ? (object)DBNull.Value : imageUrl);

                        con.Open();
                        cmd.ExecuteNonQuery();
                        ShowAlert("Success", "Product added successfully", "success");
                        BindProducts();
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "closeModal", "closeModal();", true);
                            Response.Redirect(Request.RawUrl, false);
                            Context.ApplicationInstance.CompleteRequest();

                        }
                    else // Update existing product
                    {
                        string query = @"UPDATE Products SET 
                                    ProductName = @ProductName,
                                    CategoryID = @CategoryID,
                                    Description = @Description,
                                    Price = @Price,
                                    StockQuantity = @StockQuantity,
                                    ImageUrl = CASE WHEN @ImageUrl IS NOT NULL THEN @ImageUrl ELSE ImageUrl END
                                    WHERE ProductID = @ProductID";

                        SqlCommand cmd = new SqlCommand(query, con);
                        cmd.Parameters.AddWithValue("@ProductID", productId);
                        cmd.Parameters.AddWithValue("@ProductName", txtProductName.Text.Trim());
                        cmd.Parameters.AddWithValue("@CategoryID", int.Parse(ddlModalCategories.SelectedValue));
                        cmd.Parameters.AddWithValue("@Description", string.IsNullOrEmpty(txtDescription.Text) ? (object)DBNull.Value : txtDescription.Text.Trim());
                        cmd.Parameters.AddWithValue("@Price", decimal.Parse(txtPrice.Text));
                        cmd.Parameters.AddWithValue("@StockQuantity", int.Parse(txtStock.Text));
                        cmd.Parameters.AddWithValue("@ImageUrl", string.IsNullOrEmpty(imageUrl) ? (object)DBNull.Value : imageUrl);

                        con.Open();
                        cmd.ExecuteNonQuery();
                        ShowAlert("Success", "Product updated successfully", "success");
                        BindProducts();
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "closeModal", "closeModal();", true);

                    }
                    }
                }
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "showError",
                    $"Swal.fire('Error!', '{Server.HtmlEncode(ex.Message)}', 'error');", true);
            }
        }

        private string SaveUploadedImage()
        {
            // Check if file upload control exists and has a file
            if (fuImage == null || !fuImage.HasFile)
            {
                ShowAlert("Error", "No file was uploaded", "error");
                return null;
            }

            try
            {
                string fileName = Path.GetFileName(fuImage.FileName);
                string ext = Path.GetExtension(fileName).ToLower();

                // Validate file type (including AVIF)
                string[] allowedExtensions = { ".jpg", ".jpeg", ".png", ".gif" };
                if (!allowedExtensions.Contains(ext))
                {
                    ShowAlert("Error", "Only JPG, JPEG, PNG and GIF files are allowed", "error");
                    return null;
                }

                // Validate file size 
                const int maxFileSize = 20 * 1024 * 1024; 
                if (fuImage.PostedFile.ContentLength > maxFileSize)
                {
                    ShowAlert("Error", "Image size must be less than 2MB", "error");
                    return null;
                }

                // Generate unique filename
                string newFileName = $"{Guid.NewGuid()}{ext}";
                string relativePath = "~/images/products/";
                string absolutePath = Server.MapPath(relativePath);

                // Ensure directory exists
                if (!Directory.Exists(absolutePath))
                {
                    Directory.CreateDirectory(absolutePath);
                }

                // Combine paths and ensure proper formatting
                string fullPath = Path.Combine(absolutePath, newFileName);

                // Verify we're saving within the intended directory
                if (!fullPath.StartsWith(absolutePath, StringComparison.OrdinalIgnoreCase))
                {
                    ShowAlert("Error", "Invalid file path", "error");
                    return null;
                }

                // Save the file with proper permissions
                try
                {
                    fuImage.SaveAs(fullPath);

                    // Verify the file was actually saved
                    if (!File.Exists(fullPath))
                    {
                        ShowAlert("Error", "The file could not be saved", "error");
                        return null;
                    }
                }
                catch (UnauthorizedAccessException)
                {
                    ShowAlert("Error", "Permission denied when saving the image", "error");
                    return null;
                }
                catch (IOException ioEx)
                {
                    ShowAlert("Error", $"File system error: {ioEx.Message}", "error");
                    return null;
                }

                // Return the web-accessible path
                return VirtualPathUtility.ToAbsolute(relativePath + newFileName);
            }
            catch (Exception ex)
            {
                // Log detailed error for debugging
                System.Diagnostics.Trace.WriteLine($"Image upload failed: {ex}");
                ShowAlert("Error", "An unexpected error occurred while saving your image", "error");
                return null;
            }
        }

        public static string GetStockStatusClass(int stockQuantity)
        {
            if (stockQuantity == 0) return "out";
            if (stockQuantity < 10) return "low";
            return "";
        }

        private void ShowAlert(string title, string message, string type)
        {
            ScriptManager.RegisterStartupScript(this, this.GetType(), "alert",
                $"Swal.fire('{title}', '{message}', '{type}');", true);
        }

        protected void Page_Changed(object sender, EventArgs e)
        {
            BindProducts();
        }
    }
}