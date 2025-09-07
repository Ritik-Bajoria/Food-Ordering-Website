using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Text;
using System.Web;
using System.Web.SessionState;
using System.Web.UI;

namespace OnlineFoodOrdering
{
    public partial class login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Redirect to home if already logged in
            //if (Session["UserID"] != null)
            //{
                
            //}
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text;

            if (string.IsNullOrEmpty(email) || string.IsNullOrEmpty(password))
            {
                ShowMessage("Please enter both email and password", true);
                return;
            }

            string connectionString = ConfigurationManager.ConnectionStrings["con"].ConnectionString;

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = @"SELECT UserID, FullName, Email, PasswordHash, UserType 
                                FROM Users 
                                WHERE Email = @Email OR PhoneNumber = @Email";

                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    command.Parameters.AddWithValue("@Email", email);

                    try
                    {
                        connection.Open();
                        SqlDataReader reader = command.ExecuteReader();

                        if (reader.Read())
                        {
                            string storedHash = reader["PasswordHash"].ToString();
                            string userType = reader["UserType"].ToString();

                            if (VerifyPassword(password, storedHash))
                            {
                                // Create user session
                                Session["UserID"] = reader["UserID"].ToString();
                                Session["FullName"] = reader["FullName"].ToString();
                                Session["Email"] = reader["Email"].ToString();
                                Session["UserType"] = userType;

                                // Redirect based on user role
                                RedirectAfterLogin(userType);
                            }
                            else
                            {
                                ShowMessage("Invalid username or password", true);
                            }
                        }
                        else
                        {
                            ShowMessage("User not found", true);
                        }
                    }
                    catch (Exception ex)
                    {
                        ShowMessage("An error occurred: " + ex.Message, true);
                    }
                }
            }
        }

        private bool VerifyPassword(string enteredPassword, string storedHash)
        {
            using (SHA256 sha256 = SHA256.Create())
            {
                byte[] enteredHash = sha256.ComputeHash(Encoding.UTF8.GetBytes(enteredPassword));
                StringBuilder builder = new StringBuilder();
                for (int i = 0; i < enteredHash.Length; i++)
                {
                    builder.Append(enteredHash[i].ToString("x2"));
                }
                return builder.ToString() == storedHash;
            }
        }

        private void RedirectAfterLogin(string userType)
        {
            switch (userType)
            {
                case "Admin":
                    Response.Redirect("AdminDashboard.aspx");
                    break;
                case "Customer":
                    Response.Redirect("Default.aspx");
                    break;
                default:
                    Response.Redirect("Default.aspx");
                    break;
            }
        }

        private void ShowMessage(string message, bool isError)
        {
            lblMessage.Text = message;
            lblMessage.Visible = true;
            lblMessage.CssClass = isError ? "error-message" : "success-message";
        }

    }
}