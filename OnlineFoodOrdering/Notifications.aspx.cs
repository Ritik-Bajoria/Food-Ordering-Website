using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace OnlineFoodOrdering
{
    public partial class Notifications : System.Web.UI.Page
    {
        private int currentPage = 1;
        private const int PageSize = 10;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserID"] == null)
                {
                    Response.Redirect("Login.aspx");
                }

                currentPage = 1;
                BindNotifications();
            }
        }

        private void BindNotifications()
        {
            int userId = Convert.ToInt32(Session["UserID"]);

            string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["con"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT NotificationID, Message, NotificationDate, IsRead
                    FROM Notifications
                    WHERE UserID = @UserID
                    ORDER BY NotificationDate DESC
                    OFFSET @Offset ROWS FETCH NEXT @PageSize ROWS ONLY;
                    
                    SELECT COUNT(*) FROM Notifications WHERE UserID = @UserID;
                ";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@UserID", userId);
                    cmd.Parameters.AddWithValue("@Offset", (currentPage - 1) * PageSize);
                    cmd.Parameters.AddWithValue("@PageSize", PageSize);

                    con.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.HasRows)
                        {
                            rptNotifications.DataSource = reader;
                            rptNotifications.DataBind();

                            // Read the second result set for total count
                            if (reader.NextResult() && reader.Read())
                            {
                                int totalRecords = reader.GetInt32(0);
                                if (currentPage * PageSize < totalRecords)
                                {
                                    btnLoadMore.Visible = true;
                                }
                            }
                        }
                        else
                        {
                            pnlNoNotifications.Visible = true;
                            btnLoadMore.Visible = false;
                        }
                    }
                }
            }
        }

        protected void btnMarkAllRead_Click(object sender, EventArgs e)
        {
            int userId = Convert.ToInt32(Session["UserID"]);

            string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["con"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "UPDATE Notifications SET IsRead = 1 WHERE UserID = @UserID AND IsRead = 0";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@UserID", userId);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }

            // Rebind the notifications to reflect changes
            BindNotifications();
        }

        protected void rptNotifications_ItemCommand(object source, System.Web.UI.WebControls.RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "MarkRead")
            {
                int notificationId = Convert.ToInt32(e.CommandArgument);

                string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["con"].ConnectionString;

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "UPDATE Notifications SET IsRead = 1 WHERE NotificationID = @NotificationID";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@NotificationID", notificationId);

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                // Rebind the notifications to reflect changes
                BindNotifications();
            }
        }

        protected void btnLoadMore_Click(object sender, EventArgs e)
        {
            currentPage++;
            BindNotifications();
        }
    }
}