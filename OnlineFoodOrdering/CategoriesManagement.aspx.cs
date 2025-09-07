using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;
using System.Web.UI;
using System.Diagnostics;

namespace OnlineFoodOrdering
{
    public partial class CategoriesManagement : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["con"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserID"] == null || Session["UserType"].ToString() != "Admin")
                {
                    Response.Redirect("Login.aspx");
                }
                LoadCategories();
            }
            else
            {;
                if (Request["__EVENTTARGET"] == "DeleteCategory")
                {
                    int categoryId = Convert.ToInt32(Request["__EVENTARGUMENT"]);
                    DeleteCategory(categoryId);
                }
            }
        }

        private void LoadCategories()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlDataAdapter da = new SqlDataAdapter("SELECT CategoryID, CategoryName, Description FROM Categories", con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                // Bind to Repeater instead of GridView
                rptCategories.DataSource = dt;
                rptCategories.DataBind();
            }
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"INSERT INTO Categories 
                                (CategoryName, Description, CreatedAt) 
                                VALUES (@CategoryName, @Description, GETDATE())";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@CategoryName", txtCategoryName.Text.Trim());
                cmd.Parameters.AddWithValue("@Description", txtDescription.Text.Trim());

                con.Open();
                cmd.ExecuteNonQuery();

                // Clear fields and reload data
                txtCategoryName.Text = string.Empty;
                txtDescription.Text = string.Empty;
                LoadCategories();
            }
                ScriptManager.RegisterStartupScript(this, GetType(), "showSuccess",
            "Swal.fire('Success!', 'Category added successfully!', 'success');", true);
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "showError",
                    $"Swal.fire('Error!', '{Server.HtmlEncode(ex.Message)}', 'error');", true);
            }
        }

        // New method for handling edits via modal
        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            int categoryId;
            if (!int.TryParse(hfCategoryId.Value, out categoryId))
            {
                Response.Write("Invalid Category ID! " + categoryId);
                return;
            }
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"UPDATE Categories SET 
                        CategoryName = @CategoryName,
                        Description = @Description
                        WHERE CategoryID = @CategoryID";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@CategoryID", categoryId);
                    cmd.Parameters.AddWithValue("@CategoryName", txtEditCategoryName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Description", txtEditDescription.Text.Trim());

                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }
            Response.Redirect(Request.RawUrl);
        }


        // New method for handling deletes
        protected void DeleteCategory(int categoryId)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "DELETE FROM Categories WHERE CategoryID = @CategoryID";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@CategoryID", categoryId);

                con.Open();
                cmd.ExecuteNonQuery();
                LoadCategories();
            }
        }
    }
}