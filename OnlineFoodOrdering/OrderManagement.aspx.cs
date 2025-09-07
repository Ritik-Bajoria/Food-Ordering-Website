using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Script.Serialization;

namespace OnlineFoodOrdering
{
    public partial class OrderManagement : System.Web.UI.Page
    {
        private string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["con"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                //if (Session["AdminUser"] == null)
                //{
                //    Response.Redirect("Login.aspx");
                //}

                BindOrders();
            }
        }
        protected void gvOrders_RowEditing(object sender, GridViewEditEventArgs e)
        {
            // Empty handler to prevent the error
        }

        protected void gvOrders_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            // Empty handler to prevent the error
        }
        private void BindOrders(int pageIndex = 1, string searchTerm = "", string status = "", DateTime? dateFrom = null, DateTime? dateTo = null)
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT o.OrderID, u.FullName AS CustomerName, o.OrderDate, o.TotalAmount, 
                           o.OrderStatus, o.PaymentStatus, o.DeliveryAddress
                    FROM Orders o
                    JOIN Users u ON o.UserID = u.UserID
                    WHERE 1=1";

                if (!string.IsNullOrEmpty(searchTerm))
                {
                    query += " AND (o.OrderID LIKE @SearchTerm OR u.FullName LIKE @SearchTerm)";
                }

                if (!string.IsNullOrEmpty(status))
                {
                    query += " AND o.OrderStatus = @Status";
                }

                if (dateFrom.HasValue)
                {
                    query += " AND o.OrderDate >= @DateFrom";
                }

                if (dateTo.HasValue)
                {
                    query += " AND o.OrderDate <= @DateTo";
                }

                query += " ORDER BY o.OrderDate DESC";

                SqlCommand cmd = new SqlCommand(query, con);

                if (!string.IsNullOrEmpty(searchTerm))
                {
                    cmd.Parameters.AddWithValue("@SearchTerm", "%" + searchTerm + "%");
                }

                if (!string.IsNullOrEmpty(status))
                {
                    cmd.Parameters.AddWithValue("@Status", status);
                }

                if (dateFrom.HasValue)
                {
                    cmd.Parameters.AddWithValue("@DateFrom", dateFrom.Value);
                }

                if (dateTo.HasValue)
                {
                    cmd.Parameters.AddWithValue("@DateTo", dateTo.Value.AddDays(1).AddSeconds(-1));
                }

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                // Implement paging logic here
                PagedDataSource pds = new PagedDataSource();
                pds.DataSource = dt.DefaultView;
                pds.AllowPaging = true;
                pds.PageSize = 10;
                pds.CurrentPageIndex = pageIndex - 1;

                gvOrders.DataSource = pds;
                gvOrders.DataBind();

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

        protected void Page_Changed(object sender, EventArgs e)
        {
            int pageIndex = int.Parse((sender as LinkButton).CommandArgument);
            DateTime? dateFrom = string.IsNullOrEmpty(txtDateFrom.Text) ? (DateTime?)null : DateTime.Parse(txtDateFrom.Text);
            DateTime? dateTo = string.IsNullOrEmpty(txtDateTo.Text) ? (DateTime?)null : DateTime.Parse(txtDateTo.Text);
            BindOrders(pageIndex, txtSearch.Text.Trim(), ddlStatus.SelectedValue, dateFrom, dateTo);
        }

        protected void txtSearch_TextChanged(object sender, EventArgs e)
        {
            DateTime? dateFrom = string.IsNullOrEmpty(txtDateFrom.Text) ? (DateTime?)null : DateTime.Parse(txtDateFrom.Text);
            DateTime? dateTo = string.IsNullOrEmpty(txtDateTo.Text) ? (DateTime?)null : DateTime.Parse(txtDateTo.Text);
            BindOrders(1, txtSearch.Text.Trim(), ddlStatus.SelectedValue, dateFrom, dateTo);
        }

        protected void ddlStatus_SelectedIndexChanged(object sender, EventArgs e)
        {
            DateTime? dateFrom = string.IsNullOrEmpty(txtDateFrom.Text) ? (DateTime?)null : DateTime.Parse(txtDateFrom.Text);
            DateTime? dateTo = string.IsNullOrEmpty(txtDateTo.Text) ? (DateTime?)null : DateTime.Parse(txtDateTo.Text);
            BindOrders(1, txtSearch.Text.Trim(), ddlStatus.SelectedValue, dateFrom, dateTo);
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            DateTime? dateFrom = string.IsNullOrEmpty(txtDateFrom.Text) ? (DateTime?)null : DateTime.Parse(txtDateFrom.Text);
            DateTime? dateTo = string.IsNullOrEmpty(txtDateTo.Text) ? (DateTime?)null : DateTime.Parse(txtDateTo.Text);
            BindOrders(1, txtSearch.Text.Trim(), ddlStatus.SelectedValue, dateFrom, dateTo);
        }

        protected void gvOrders_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int orderId = Convert.ToInt32(e.CommandArgument);

            switch (e.CommandName)
            {
                case "ProcessOrder":
                    UpdateOrderStatus(orderId, "Out for Delivery");
                    break;
                case "CompleteOrder":
                    UpdateOrderStatus(orderId, "Delivered");
                    break;
                case "CancelOrder":
                    UpdateOrderStatus(orderId, "Canceled");
                    break;
            }

            BindOrders();
        }

        private void UpdateOrderStatus(int orderId, string status)
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "UPDATE Orders SET OrderStatus = @Status WHERE OrderID = @OrderID";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Status", status);
                cmd.Parameters.AddWithValue("@OrderID", orderId);

                con.Open();
                cmd.ExecuteNonQuery();

                // Log this action
                //LogAdminAction(Session["AdminUserID"].ToString(), $"Updated order {orderId} status to {status}");
            }

            // Show success message
            string script = $"Swal.fire('Success', 'Order status updated to {status}', 'success');";
            ClientScript.RegisterStartupScript(this.GetType(), "OrderStatusUpdated", script, true);
        }

        [WebMethod]
        public static string GetOrderDetails(int orderId)
        {
            string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["con"].ConnectionString;
            var serializer = new JavaScriptSerializer();

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                // Get order header
                string query = @"
                    SELECT o.*, u.FullName AS CustomerName 
                    FROM Orders o
                    JOIN Users u ON o.UserID = u.UserID
                    WHERE o.OrderID = @OrderID";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@OrderID", orderId);

                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    var order = new
                    {
                        OrderID = orderId,
                        CustomerName = reader["CustomerName"].ToString(),
                        OrderDate = Convert.ToDateTime(reader["OrderDate"]),
                        TotalAmount = Convert.ToDecimal(reader["TotalAmount"]),
                        OrderStatus = reader["OrderStatus"].ToString(),
                        PaymentStatus = reader["PaymentStatus"].ToString(),
                        DeliveryAddress = reader["DeliveryAddress"].ToString(),
                        OrderItems = new List<object>()
                    };

                    reader.Close();

                    // Get order items
                    query = @"
                        SELECT oi.*, p.ProductName 
                        FROM OrderItems oi
                        JOIN Products p ON oi.ProductID = p.ProductID
                        WHERE oi.OrderID = @OrderID";

                    cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@OrderID", orderId);

                    reader = cmd.ExecuteReader();

                    while (reader.Read())
                    {
                        order.OrderItems.Add(new
                        {
                            ProductName = reader["ProductName"].ToString(),
                            UnitPrice = Convert.ToDecimal(reader["UnitPrice"]),
                            Quantity = Convert.ToInt32(reader["Quantity"])
                        });
                    }

                    return serializer.Serialize(order);
                }
            }

            return "{}";
        }

        public string GetStatusClass(string status)
        {
            switch (status)
            {
                case "Pending": return "pending";
                case "Out for Delivery": return "out-for-delivery";
                case "Delivered": return "delivered";
                case "Canceled": return "canceled";
                default: return "";
            }
        }

        //private void LogAdminAction(string adminId, string action)
        //{
        //    using (SqlConnection con = new SqlConnection(connectionString))
        //    {
        //        SqlCommand cmd = new SqlCommand("INSERT INTO AdminLogs (AdminID, Action, Timestamp) VALUES (@AdminID, @Action, GETDATE())", con);
        //        cmd.Parameters.AddWithValue("@AdminID", adminId);
        //        cmd.Parameters.AddWithValue("@Action", action);
        //        con.Open();
        //        cmd.ExecuteNonQuery();
        //    }
        //}
    }
}