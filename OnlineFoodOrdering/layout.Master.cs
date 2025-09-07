using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;
using System.Web.UI.HtmlControls;

namespace OnlineFoodOrdering
{
    public partial class layout : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Check if user is authenticated
                if (Session["FullName"] != null)
                {
                    // User is logged in
                    pnlLoggedIn.Visible = true;
                    pnlLoggedOut.Visible = false;
                    LoadCartCount();

                    // Load user data
                    lblUsername.Text = Session["FullName"].ToString();

                    if (Session["AvatarUrl"] != null)
                    {
                        imgUserAvatar.ImageUrl = Session["AvatarUrl"].ToString();
                    }
                }
                else
                {
                    // User is not logged in
                    pnlLoggedIn.Visible = false;
                    pnlLoggedOut.Visible = true;
                }

                if (Session["CartCount"] != null)
                {
                    cartCount.InnerText = Session["CartCount"].ToString();
                    cartCount.Style["display"] = "flex";
                }
                // Set active navigation link
                SetActiveNavigationLink();
            }
        }
        private void LoadCartCount()
        {
            int userId = Convert.ToInt32(Session["UserID"]);
            string connectionString = ConfigurationManager.ConnectionStrings["con"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT COUNT(*) FROM Cart WHERE UserID = @UserID";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@UserID", userId);
                    con.Open();
                    int count = Convert.ToInt32(cmd.ExecuteScalar());
                    Session["CartCount"] = count;
                }
            }
        }
        private void SetActiveNavigationLink()
        {
            string currentPage = System.IO.Path.GetFileName(Request.Url.AbsolutePath).ToLower();

            // Reset all links
            homeLink.Attributes.Remove("class");
            menuLink.Attributes.Remove("class");
            offersLink.Attributes.Remove("class");
            aboutLink.Attributes.Remove("class");

            // Set active class based on current page
            switch (currentPage)
            {
                case "default.aspx":
                    homeLink.Attributes["class"] = "active";
                    break;
                case "menu.aspx":
                    menuLink.Attributes["class"] = "active";
                    break;
                case "offers.aspx":
                    offersLink.Attributes["class"] = "active";
                    break;
                case "about.aspx":
                    aboutLink.Attributes["class"] = "active";
                    break;
                    // Add more cases as needed
            }
        }

        protected void lnkLogout_Click(object sender, EventArgs e)
        {
            // Clear all session variables
            Session.Clear();
            Session.Abandon();

            // Redirect to login page
            Response.Redirect("Login.aspx");
        }

    }
}