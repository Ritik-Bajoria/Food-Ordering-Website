using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Security.Cryptography;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace OnlineFoodOedering
{
	public partial class Signup : System.Web.UI.Page
	{
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSignup_Click(object sender, EventArgs e)
        {
            if (txtPassword.Text != txtConfirmPassword.Text)
            {
                ShowMessage("Passwords do not match", true);
                return;
            }

            string strcon = ConfigurationManager.ConnectionStrings["con"].ConnectionString;

            using (SqlConnection connection = new SqlConnection(strcon))
            {
                string query = @"INSERT INTO Users 
                                (FullName, Email, PasswordHash, PhoneNumber, Address, UserType) 
                                VALUES 
                                (@FullName, @Email, @PasswordHash, @PhoneNumber, @Address, 'Customer');
                                SELECT SCOPE_IDENTITY();";

                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    command.Parameters.AddWithValue("@FullName", txtFullName.Text.Trim());
                    command.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                    command.Parameters.AddWithValue("@PasswordHash", HashPassword(txtPassword.Text));
                    command.Parameters.AddWithValue("@PhoneNumber", string.IsNullOrEmpty(txtPhoneNumber.Text) ? (object)DBNull.Value : txtPhoneNumber.Text.Trim());
                    command.Parameters.AddWithValue("@Address", string.IsNullOrEmpty(txtAddress.Text) ? (object)DBNull.Value : txtAddress.Text.Trim());

                    try
                    {
                        connection.Open();
                        int userId = Convert.ToInt32(command.ExecuteScalar());
                        ShowMessage("Registration successful! Redirecting to login...", false);
                        Response.AddHeader("REFRESH", "3;URL=Login.aspx");
                    }
                    catch (SqlException ex)
                    {
                        if (ex.Number == 2627) // Unique constraint violation
                        {
                            ShowMessage("Email or phone number already exists", true);
                        }
                        else
                        {
                            ShowMessage("An error occurred during registration. Please try again.", true);
                        }
                    }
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

        private void ShowMessage(string message, bool isError)
        {
            lblMessage.Text = message;
            lblMessage.Visible = true;
            lblMessage.CssClass = isError ? "error-message" : "success-message";
        }
    }
}