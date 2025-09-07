using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Collections.Generic;
using System.Web.Script.Serialization;

namespace OnlineFoodOrdering
{
    public partial class Dashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserID"] == null || Session["UserType"].ToString() != "Admin")
                {
                    Response.Redirect("Login.aspx");
                }

                // Load dashboard data
                LoadDashboardStats();
            }
        }

        private string GetConnectionString()
        {
            return ConfigurationManager.ConnectionStrings["con"].ConnectionString;
        }

        private void LoadDashboardStats()
        {
            // Register startup script to pass data to frontend
            var stats = GetDashboardStatistics();
            var revenueData = GetRevenueData();
            var orderStatusData = GetOrderStatusData();
            var topProducts = GetTopProducts(5);
            var recentOrders = GetRecentOrders(5);

            string script = $@"
                <script>
                    // Update stats cards
                    document.getElementById('totalRevenue').textContent = '{stats.TotalRevenue.ToString("N0")}';
                    document.getElementById('totalOrders').textContent = '{stats.TotalOrders.ToString("N0")}';
                    document.getElementById('activeUsers').textContent = '{stats.ActiveUsers.ToString("N0")}';
                    document.getElementById('pendingDeliveries').textContent = '{stats.PendingDeliveries.ToString("N0")}';

                    // Update charts with real data
                    if (window.revenueChart) {{
                        window.revenueChart.data.datasets[0].data = {new JavaScriptSerializer().Serialize(revenueData)};
                        window.revenueChart.update();
                    }}
                    
                    if (window.orderStatusChart) {{
                        window.orderStatusChart.data.datasets[0].data = [
                            {orderStatusData.Delivered},
                            {orderStatusData.OutForDelivery},
                            {orderStatusData.Pending}
                        ];
                        window.orderStatusChart.update();
                    }}

                    // Populate top products table
                    const topProductsData = {new JavaScriptSerializer().Serialize(topProducts)};
                    const topProductsTable = document.querySelector('#topProductsTable tbody');
                    topProductsTable.innerHTML = '';
                    topProductsData.forEach(item => {{
                        const row = document.createElement('tr');
                        row.innerHTML = `
                            <td>${{item.ProductName}}</td>
                            <td>${{item.CategoryName}}</td>
                            <td>${{item.TotalSales}}</td>
                            <td>$${{item.TotalRevenue.toLocaleString()}}</td>
                        `;
                        topProductsTable.appendChild(row);
                    }});

                    // Populate recent orders table
                    const recentOrdersData = {new JavaScriptSerializer().Serialize(recentOrders)};
                    const recentOrdersTable = document.querySelector('#recentOrdersTable tbody');
                    recentOrdersTable.innerHTML = '';
                    recentOrdersData.forEach(item => {{
                        // Determine badge color based on status
                        let badgeClass = '';
                        if (item.OrderStatus === 'Delivered') badgeClass = 'bg-success';
                        else if (item.OrderStatus === 'Out for Delivery') badgeClass = 'bg-primary';
                        else if (item.OrderStatus === 'Pending') badgeClass = 'bg-warning';
                        
                        const row = document.createElement('tr');
                        row.innerHTML = `
                            <td>${{item.OrderID}}</td>
                            <td>${{item.CustomerName}}</td>
                            <td>$${{item.TotalAmount.toFixed(2)}}</td>
                            <td><span class='badge ${{badgeClass}}'>${{item.OrderStatus}}</span></td>
                        `;
                        recentOrdersTable.appendChild(row);
                    }});
                </script>
            ";

            ClientScript.RegisterStartupScript(this.GetType(), "DashboardData", script);
        }
        protected string GetStatusBadgeClass(string status)
        {
            switch (status)
            {
                case "Delivered": return "bg-success";
                case "Out for Delivery": return "bg-primary";
                case "Pending": return "bg-warning";
                default: return "bg-secondary";
            }
        }
        private DashboardStats GetDashboardStatistics()
        {
            var stats = new DashboardStats();

            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                // Total Revenue
                string query = "SELECT ISNULL(SUM(TotalAmount), 0) FROM Orders WHERE OrderStatus != 'Canceled'";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    conn.Open();
                    stats.TotalRevenue = Convert.ToDecimal(cmd.ExecuteScalar());
                    conn.Close();
                }

                // Total Orders
                query = "SELECT COUNT(*) FROM Orders";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    conn.Open();
                    stats.TotalOrders = Convert.ToInt32(cmd.ExecuteScalar());
                    conn.Close();
                }

                // Active Users (last 30 days)
                query = "SELECT COUNT(*) FROM Users WHERE CreatedAt >= DATEADD(day, -30, GETDATE())";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    conn.Open();
                    stats.ActiveUsers = Convert.ToInt32(cmd.ExecuteScalar());
                    conn.Close();
                }

                // Pending Deliveries
                query = "SELECT COUNT(*) FROM Delivery WHERE DeliveryStatus = 'Pending'";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    conn.Open();
                    stats.PendingDeliveries = Convert.ToInt32(cmd.ExecuteScalar());
                    conn.Close();
                }
            }

            return stats;
        }

        private List<decimal> GetRevenueData()
        {
            var revenueData = new List<decimal>();

            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                string query = @"
                    SELECT 
                        MONTH(OrderDate) AS Month,
                        ISNULL(SUM(TotalAmount), 0) AS MonthlyRevenue
                    FROM Orders
                    WHERE YEAR(OrderDate) = YEAR(GETDATE())
                    GROUP BY MONTH(OrderDate)
                    ORDER BY MONTH(OrderDate)";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    conn.Open();
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        // Initialize all months with 0
                        for (int i = 1; i <= 12; i++)
                        {
                            revenueData.Add(0);
                        }

                        // Update with actual data
                        while (reader.Read())
                        {
                            int month = Convert.ToInt32(reader["Month"]);
                            decimal revenue = Convert.ToDecimal(reader["MonthlyRevenue"]);
                            revenueData[month - 1] = revenue;
                        }
                    }
                }
            }

            return revenueData;
        }

        private OrderStatusData GetOrderStatusData()
        {
            var data = new OrderStatusData();

            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                string query = @"
                    SELECT 
                        OrderStatus,
                        COUNT(*) AS StatusCount
                    FROM Orders
                    GROUP BY OrderStatus";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    conn.Open();
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            string status = reader["OrderStatus"].ToString();
                            int count = Convert.ToInt32(reader["StatusCount"]);

                            switch (status)
                            {
                                case "Delivered":
                                    data.Delivered = count;
                                    break;
                                case "Out for Delivery":
                                    data.OutForDelivery = count;
                                    break;
                                case "Pending":
                                    data.Pending = count;
                                    break;
                            }
                        }
                    }
                }
            }

            return data;
        }

        private List<TopProduct> GetTopProducts(int count)
        {
            var topProducts = new List<TopProduct>();

            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                string query = @"
                    SELECT TOP (@Count)
                        p.ProductName,
                        c.CategoryName,
                        SUM(oi.Quantity) AS TotalSales,
                        SUM(oi.Quantity * oi.UnitPrice) AS TotalRevenue
                    FROM OrderItems oi
                    JOIN Products p ON oi.ProductID = p.ProductID
                    JOIN Categories c ON p.CategoryID = c.CategoryID
                    JOIN Orders o ON oi.OrderID = o.OrderID
                    WHERE o.OrderStatus != 'Canceled'
                    GROUP BY p.ProductName, c.CategoryName
                    ORDER BY TotalRevenue DESC";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Count", count);
                    conn.Open();
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            topProducts.Add(new TopProduct
                            {
                                ProductName = reader["ProductName"].ToString(),
                                CategoryName = reader["CategoryName"].ToString(),
                                TotalSales = Convert.ToInt32(reader["TotalSales"]),
                                TotalRevenue = Convert.ToDecimal(reader["TotalRevenue"])
                            });
                        }
                    }
                }
            }

            return topProducts;
        }

        private List<RecentOrder> GetRecentOrders(int count)
        {
            var recentOrders = new List<RecentOrder>();

            using (SqlConnection conn = new SqlConnection(GetConnectionString()))
            {
                string query = @"
                    SELECT TOP (@Count)
                        o.OrderID,
                        u.FullName AS CustomerName,
                        o.TotalAmount,
                        o.OrderStatus
                    FROM Orders o
                    JOIN Users u ON o.UserID = u.UserID
                    ORDER BY o.OrderDate DESC";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Count", count);
                    conn.Open();
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            recentOrders.Add(new RecentOrder
                            {
                                OrderID = reader["OrderID"].ToString(),
                                CustomerName = reader["CustomerName"].ToString(),
                                TotalAmount = Convert.ToDecimal(reader["TotalAmount"]),
                                OrderStatus = reader["OrderStatus"].ToString()
                            });
                        }
                    }
                }
            }

            return recentOrders;
        }
    }

    #region Data Classes
    public class DashboardStats
    {
        public decimal TotalRevenue { get; set; }
        public int TotalOrders { get; set; }
        public int ActiveUsers { get; set; }
        public int PendingDeliveries { get; set; }
    }

    public class OrderStatusData
    {
        public int Delivered { get; set; }
        public int OutForDelivery { get; set; }
        public int Pending { get; set; }
    }

    public class TopProduct
    {
        public string ProductName { get; set; }
        public string CategoryName { get; set; }
        public int TotalSales { get; set; }
        public decimal TotalRevenue { get; set; }
    }

    public class RecentOrder
    {
        public string OrderID { get; set; }
        public string CustomerName { get; set; }
        public decimal TotalAmount { get; set; }
        public string OrderStatus { get; set; }
    }
    #endregion
}