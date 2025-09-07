using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace OnlineFoodOrdering
{
    public partial class DeliveryManagement : System.Web.UI.Page
    {
        private string connectionString = ConfigurationManager.ConnectionStrings["con"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserID"] == null || Session["UserType"].ToString() != "Admin")
                {
                    Response.Redirect("Login.aspx");
                }

                BindDeliveries();
            }
            BindDeliveries();
        }

        private void BindDeliveries()
        {
            string query = @"
                SELECT d.DeliveryID, d.OrderID, u.FullName AS CustomerName, o.DeliveryAddress, 
                       d.DeliveryStatus, d.DeliveryPerson, d.ContactNumber, d.DeliveryDate
                FROM Delivery d
                INNER JOIN Orders o ON d.OrderID = o.OrderID
                INNER JOIN Users u ON o.UserID = u.UserID
                WHERE 1=1";

            // Apply filters
            if (!string.IsNullOrEmpty(ddlStatus.SelectedValue))
            {
                query += " AND d.DeliveryStatus = @Status";
            }

            if (!string.IsNullOrEmpty(txtDateFrom.Text))
            {
                query += " AND CAST(d.DeliveryDate AS DATE) >= @DateFrom";
            }

            if (!string.IsNullOrEmpty(txtDateTo.Text))
            {
                query += " AND CAST(d.DeliveryDate AS DATE) <= @DateTo";
            }

            query += " ORDER BY d.DeliveryDate DESC";

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    if (!string.IsNullOrEmpty(ddlStatus.SelectedValue))
                    {
                        cmd.Parameters.AddWithValue("@Status", ddlStatus.SelectedValue);
                    }

                    if (!string.IsNullOrEmpty(txtDateFrom.Text))
                    {
                        cmd.Parameters.AddWithValue("@DateFrom", DateTime.Parse(txtDateFrom.Text));
                    }

                    if (!string.IsNullOrEmpty(txtDateTo.Text))
                    {
                        cmd.Parameters.AddWithValue("@DateTo", DateTime.Parse(txtDateTo.Text));
                    }

                    con.Open();
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    gvDeliveries.DataSource = dt;
                    gvDeliveries.DataBind();
                }
            }
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            BindDeliveries();
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            ddlStatus.SelectedIndex = 0;
            txtDateFrom.Text = "";
            txtDateTo.Text = "";
            BindDeliveries();
        }

        protected void gvDeliveries_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvDeliveries.PageIndex = e.NewPageIndex;
            BindDeliveries();
        }

        public string GetStatusIcon(string status)
        {
            switch (status)
            {
                case "Pending":
                    return "fa-clock";
                case "Out for Delivery":
                    return "fa-truck";
                case "Delivered":
                    return "fa-check-circle";
                default:
                    return "fa-question-circle";
            }
        }

        public string GetActionButtons(string deliveryId, string status)
        {
            string buttons = "";

            // Always show edit button
            buttons += $"<i class='fas fa-edit action-icon edit' title='Update Status' " +
                      $"onclick='openStatusModal(\"{deliveryId}\", \"{status}\")'></i>";

            // Show assign button only for Pending status
            if (status == "Pending")
            {
                buttons += $"<i class='fas fa-user-tie action-icon assign' title='Assign Delivery Person' " +
                          $"onclick='openAssignModal(\"{deliveryId}\")'></i>";
            }

            // Show complete button only for Out for Delivery status
            if (status == "Out for Delivery")
            {
                buttons += $"<i class='fas fa-check action-icon complete' title='Mark as Delivered' " +
                          $"onclick='openStatusModal(\"{deliveryId}\", \"{status}\")'></i>";
            }

            return buttons;
        }

        [WebMethod]
        public static AjaxResponse UpdateDeliveryStatus(int deliveryId, string newStatus, string deliveryDate)
        {
            try
            {
                string connectionString = ConfigurationManager.ConnectionStrings["con"].ConnectionString;
                DateTime? deliveryDateTime = null;

                if (!string.IsNullOrEmpty(deliveryDate))
                {
                    deliveryDateTime = DateTime.Parse(deliveryDate);
                }

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "UPDATE Delivery SET DeliveryStatus = @Status, DeliveryDate = @DeliveryDate WHERE DeliveryID = @DeliveryID";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@Status", newStatus);
                        cmd.Parameters.AddWithValue("@DeliveryID", deliveryId);

                        if (deliveryDateTime.HasValue)
                        {
                            cmd.Parameters.AddWithValue("@DeliveryDate", deliveryDateTime.Value);
                        }
                        else
                        {
                            cmd.Parameters.AddWithValue("@DeliveryDate", DBNull.Value);
                        }

                        con.Open();
                        int rowsAffected = cmd.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            // Update order status as well if delivered
                            if (newStatus == "Delivered")
                            {
                                UpdateOrderStatus(con, deliveryId, "Delivered");
                            }
                            else if (newStatus == "Out for Delivery")
                            {
                                UpdateOrderStatus(con, deliveryId, "Out for Delivery");
                            }

                            return new AjaxResponse(true, "Delivery status updated successfully!");
                        }
                    }
                }

                return new AjaxResponse(false, "Failed to update delivery status.");
            }
            catch (Exception ex)
            {
                return new AjaxResponse(false, "Error: " + ex.Message);
            }
        }

        private static void UpdateOrderStatus(SqlConnection con, int deliveryId, string status)
        {
            string query = @"
                UPDATE Orders 
                SET OrderStatus = @Status 
                WHERE OrderID = (SELECT OrderID FROM Delivery WHERE DeliveryID = @DeliveryID)";

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@Status", status);
                cmd.Parameters.AddWithValue("@DeliveryID", deliveryId);
                cmd.ExecuteNonQuery();
            }
        }

        [WebMethod]
        public static AjaxResponse AssignDeliveryPerson(int deliveryId, string deliveryPerson, string contactNumber)
        {
            try
            {
                string connectionString = ConfigurationManager.ConnectionStrings["con"].ConnectionString;

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = @"
                        UPDATE Delivery 
                        SET DeliveryPerson = @DeliveryPerson, 
                            ContactNumber = @ContactNumber,
                            DeliveryStatus = 'Out for Delivery',
                            DeliveryDate = GETDATE()
                        WHERE DeliveryID = @DeliveryID";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@DeliveryPerson", deliveryPerson);
                        cmd.Parameters.AddWithValue("@ContactNumber", contactNumber);
                        cmd.Parameters.AddWithValue("@DeliveryID", deliveryId);

                        con.Open();
                        int rowsAffected = cmd.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            // Update order status to "Out for Delivery"
                            UpdateOrderStatus(con, deliveryId, "Out for Delivery");

                            return new AjaxResponse(true, "Delivery person assigned successfully!");
                        }
                    }
                }

                return new AjaxResponse(false, "Failed to assign delivery person.");
            }
            catch (Exception ex)
            {
                return new AjaxResponse(false, "Error: " + ex.Message);
            }
        }
    }

    public class AjaxResponse
    {
        public bool success { get; set; }
        public string message { get; set; }

        public AjaxResponse(bool success, string message)
        {
            this.success = success;
            this.message = message;
        }
    }
}