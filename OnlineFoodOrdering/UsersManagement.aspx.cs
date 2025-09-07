using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Security.Cryptography;

namespace OnlineFoodOedering
{
	public partial class UsersMangement : System.Web.UI.Page
	{
        private string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["con"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserID"] == null || Session["UserType"].ToString() != "Admin")
                {
                    Response.Redirect("Login.aspx");
                }
                BindUsers();
            }
            else
            {
                if (Request["__EVENTTARGET"] == "DeleteUser")
                {
                    int userId = Convert.ToInt32(Request["__EVENTARGUMENT"]);
                    DeleteUser(userId);
                    BindUsers();
                }
            }
        }

        private void BindUsers(int pageIndex = 1, string searchTerm = "", string userType = "")
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                StringBuilder query = new StringBuilder("SELECT UserID, FullName, Email, PhoneNumber, Address, UserType, CreatedAt FROM Users WHERE 1=1");

                if (!string.IsNullOrEmpty(searchTerm))
                {
                    query.Append(" AND (FullName LIKE @SearchTerm OR Email LIKE @SearchTerm OR PhoneNumber LIKE @SearchTerm)");
                }

                if (!string.IsNullOrEmpty(userType))
                {
                    query.Append(" AND UserType = @UserType");
                }

                query.Append(" ORDER BY CreatedAt DESC");

                SqlCommand cmd = new SqlCommand(query.ToString(), con);

                if (!string.IsNullOrEmpty(searchTerm))
                {
                    cmd.Parameters.AddWithValue("@SearchTerm", "%" + searchTerm + "%");
                }

                if (!string.IsNullOrEmpty(userType))
                {
                    cmd.Parameters.AddWithValue("@UserType", userType);
                }

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                // Implement paging logic here
                PagedDataSource pds = new PagedDataSource();
                pds.DataSource = dt.DefaultView;
                pds.AllowPaging = true;
                pds.PageSize = 12;
                pds.CurrentPageIndex = pageIndex - 1;

                rptUsers.DataSource = pds;
                rptUsers.DataBind();

                // Create pager controls
                int totalPages = pds.PageCount;
                CreatePagerControls(totalPages, pageIndex);
            }
        }

        private void CreatePagerControls(int totalPages, int currentPage)
        {
            rptPager.DataSource = GetPagerData(totalPages, currentPage);
            rptPager.DataBind();
        }

        private DataTable GetPagerData(int totalPages, int currentPage)
        {
            DataTable dt = new DataTable();
            dt.Columns.Add("Text");
            dt.Columns.Add("Value");
            dt.Columns.Add("Enabled", typeof(bool));

            // Previous button
            if (currentPage > 1)
            {
                dt.Rows.Add("«", (currentPage - 1).ToString(), true);
            }
            else
            {
                dt.Rows.Add("«", "1", false);
            }

            // Page numbers
            int startPage = Math.Max(1, currentPage - 2);
            int endPage = Math.Min(totalPages, currentPage + 2);

            for (int i = startPage; i <= endPage; i++)
            {
                dt.Rows.Add(i.ToString(), i.ToString(), i != currentPage);
            }

            // Next button
            if (currentPage < totalPages)
            {
                dt.Rows.Add("»", (currentPage + 1).ToString(), true);
            }
            else
            {
                dt.Rows.Add("»", totalPages.ToString(), false);
            }

            return dt;
        }
        private void DeleteUser(int userId)
        {
            // Your delete implementation
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                SqlCommand cmd = new SqlCommand("DELETE FROM Users WHERE UserID = @UserID", con);
                cmd.Parameters.AddWithValue("@UserID", userId);
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }
        protected void Page_Changed(object sender, EventArgs e)
        {
            int pageIndex = int.Parse((sender as LinkButton).CommandArgument);
            BindUsers(pageIndex, txtSearch.Text.Trim(), ddlUserType.SelectedValue);
        }

        protected void txtSearch_TextChanged(object sender, EventArgs e)
        {
            BindUsers(1, txtSearch.Text.Trim(), ddlUserType.SelectedValue);
        }

        protected void ddlUserType_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindUsers(1, txtSearch.Text.Trim(), ddlUserType.SelectedValue);
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                int userId = int.Parse(hfUserId.Value);
                bool isNewUser = userId == 0;

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    SqlCommand cmd;
                    if (isNewUser)
                    {
                        // Check if email already exists
                        cmd = new SqlCommand("SELECT COUNT(*) FROM Users WHERE Email = @Email", con);
                        cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                        con.Open();
                        int count = (int)cmd.ExecuteScalar();
                        con.Close();

                        if (count > 0)
                        {
                            ShowSweetAlert("Error", "This email is already registered", "error");
                            return;
                        }

                        // Insert new user
                        cmd = new SqlCommand(@"INSERT INTO Users (FullName, Email, PasswordHash, PhoneNumber, Address, UserType) 
                                              VALUES (@FullName, @Email, @PasswordHash, @PhoneNumber, @Address, @UserType);
                                              SELECT SCOPE_IDENTITY();", con);

                    }
                    else
                    {
                        // Update existing user
                        cmd = new SqlCommand(@"UPDATE Users SET 
                                              FullName = @FullName, 
                                              Email = @Email, 
                                              PhoneNumber = @PhoneNumber, 
                                              Address = @Address, 
                                              UserType = @UserType,
                                              PasswordHash = @PasswordHash
                                              WHERE UserID = @UserID", con);
                        cmd.Parameters.AddWithValue("@UserID", userId);
                    }

                    string hashedPassword = HashPassword(txtPassword.Text);
                    cmd.Parameters.AddWithValue("@PasswordHash", hashedPassword);
                    cmd.Parameters.AddWithValue("@FullName", txtFullName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                    cmd.Parameters.AddWithValue("@PhoneNumber", string.IsNullOrEmpty(txtPhone.Text) ? (object)DBNull.Value : txtPhone.Text.Trim());
                    cmd.Parameters.AddWithValue("@Address", string.IsNullOrEmpty(txtAddress.Text) ? (object)DBNull.Value : txtAddress.Text.Trim());
                    cmd.Parameters.AddWithValue("@UserType", ddlUserTypeModal.SelectedValue);

                    con.Open();
                    if (isNewUser)
                    {
                        userId = Convert.ToInt32(cmd.ExecuteScalar());
                        // Log this action in audit table
                        LogAudit("User Created", $"New user created with ID {userId}");
                    }
                    else
                    {
                        cmd.ExecuteNonQuery();
                        // Log this action in audit table
                        LogAudit("User Updated", $"User ID {userId} was updated");
                    }

                    ShowSweetAlert("Success", isNewUser ? "User created successfully" : "User updated successfully", "success");
                    BindUsers(); 
                    ClientScript.RegisterStartupScript(this.GetType(), "CloseModal", "closeModal();", true);
                    Response.Redirect(Request.RawUrl, false);
                    Context.ApplicationInstance.CompleteRequest();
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

        private string GenerateTempPassword()
        {
            const string chars = "ABCDEFGHJKLMNPQRSTUVWXYZabcdefghjkmnpqrstuvwxyz23456789!@#$%";
            var random = new Random();
            return new string(Enumerable.Repeat(chars, 10)
              .Select(s => s[random.Next(s.Length)]).ToArray());
        }

        private void LogAudit(string action, string details)
        {
            // Implement your audit logging here
            // Example:
            // using (SqlConnection con = new SqlConnection(connectionString))
            // {
            //     SqlCommand cmd = new SqlCommand("INSERT INTO AuditLog (AdminID, Action, Details, Timestamp) VALUES (@AdminID, @Action, @Details, GETDATE())", con);
            //     cmd.Parameters.AddWithValue("@AdminID", Session["AdminUserID"]);
            //     cmd.Parameters.AddWithValue("@Action", action);
            //     cmd.Parameters.AddWithValue("@Details", details);
            //     con.Open();
            //     cmd.ExecuteNonQuery();
            // }
        }

        private void ShowSweetAlert(string title, string text, string type)
        {
            string script = $"Swal.fire('{title}', '{text}', '{type}');";
            ClientScript.RegisterStartupScript(this.GetType(), "SweetAlert", script, true);
        }

        public string GetInitials(string fullName)
        {
            if (string.IsNullOrWhiteSpace(fullName))
                return "?";

            string[] names = fullName.Split(new[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
            if (names.Length == 0)
                return "?";

            if (names.Length == 1)
                return names[0][0].ToString().ToUpper();

            return (names[0][0].ToString() + names[names.Length - 1][0].ToString()).ToUpper();
        }
    }
}
