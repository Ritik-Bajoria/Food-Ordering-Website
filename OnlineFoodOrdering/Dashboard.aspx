<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Dashboard.aspx.cs" Inherits="OnlineFoodOrdering.Dashboard" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Dashboard - Food Ordering System</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <!-- Chart.js -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        :root {
            --primary-color: #4e73df;
            --secondary-color: #1cc88a;
            --danger-color: #e74a3b;
            --warning-color: #f6c23e;
        }
        .card {
            border: none;
            border-radius: 0.35rem;
            box-shadow: 0 0.15rem 1.75rem 0 rgba(58, 59, 69, 0.15);
        }
        .card-header {
            background-color: #f8f9fc;
            border-bottom: 1px solid #e3e6f0;
        }
        .bg-primary {
            background-color: var(--primary-color) !important;
        }
        .bg-success {
            background-color: var(--secondary-color) !important;
        }
        .bg-danger {
            background-color: var(--danger-color) !important;
        }
        .bg-warning {
            background-color: var(--warning-color) !important;
        }
        .stat-card {
            border-left: 0.25rem solid;
        }
        .stat-card .text-xs {
            font-size: 0.7rem;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container-fluid">
            <div class="row">
                <!-- Main Content -->
                <div class="ms-sm-auto px-md-4 py-4">
                    <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
                        <h1 class="h2">Dashboard Overview</h1>
                        <div class="btn-toolbar mb-2 mb-md-0">
                            <div class="btn-group me-2">
                                <asp:Button ID="btnToday" runat="server" Text="Today" CssClass="btn btn-sm btn-outline-secondary" />
                                <asp:Button ID="btnWeek" runat="server" Text="Week" CssClass="btn btn-sm btn-outline-secondary" />
                                <asp:Button ID="btnMonth" runat="server" Text="Month" CssClass="btn btn-sm btn-outline-secondary" />
                            </div>
                            <asp:DropDownList ID="ddlDateRange" runat="server" CssClass="form-select form-select-sm">
                                <asp:ListItem Text="Date Range" Value=""></asp:ListItem>
                                <asp:ListItem Text="Last 7 Days" Value="7"></asp:ListItem>
                                <asp:ListItem Text="Last 30 Days" Value="30"></asp:ListItem>
                                <asp:ListItem Text="Last 90 Days" Value="90"></asp:ListItem>
                                <asp:ListItem Text="Custom Range" Value="custom"></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>

                    <!-- Tab Content -->
                    <div class="tab-content">
                        <!-- Dashboard Tab -->
                        <div class="tab-pane fade show active" id="dashboard">
                            <!-- Stats Cards -->
                            <div class="row mb-4">
                                <div class="col-xl-3 col-md-6 mb-4">
                                    <div class="card stat-card border-left-primary shadow h-100 py-2">
                                        <div class="card-body">
                                            <div class="row no-gutters align-items-center">
                                                <div class="col mr-2">
                                                    <div class="text-xs font-weight-bold text-primary text-uppercase mb-1">
                                                        Total Revenue</div>
                                                    <div class="h5 mb-0 font-weight-bold text-gray-800">$<asp:Literal ID="litTotalRevenue" runat="server" Text="0"></asp:Literal></div>
                                                </div>
                                                <div class="col-auto">
                                                    <i class="fas fa-dollar-sign fa-2x text-gray-300"></i>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <div class="col-xl-3 col-md-6 mb-4">
                                    <div class="card stat-card border-left-success shadow h-100 py-2">
                                        <div class="card-body">
                                            <div class="row no-gutters align-items-center">
                                                <div class="col mr-2">
                                                    <div class="text-xs font-weight-bold text-success text-uppercase mb-1">
                                                        Total Orders</div>
                                                    <div class="h5 mb-0 font-weight-bold text-gray-800"><asp:Literal ID="litTotalOrders" runat="server" Text="0"></asp:Literal></div>
                                                </div>
                                                <div class="col-auto">
                                                    <i class="fas fa-shopping-cart fa-2x text-gray-300"></i>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <div class="col-xl-3 col-md-6 mb-4">
                                    <div class="card stat-card border-left-info shadow h-100 py-2">
                                        <div class="card-body">
                                            <div class="row no-gutters align-items-center">
                                                <div class="col mr-2">
                                                    <div class="text-xs font-weight-bold text-info text-uppercase mb-1">
                                                        Active Users</div>
                                                    <div class="h5 mb-0 font-weight-bold text-gray-800"><asp:Literal ID="litActiveUsers" runat="server" Text="0"></asp:Literal></div>
                                                </div>
                                                <div class="col-auto">
                                                    <i class="fas fa-users fa-2x text-gray-300"></i>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <div class="col-xl-3 col-md-6 mb-4">
                                    <div class="card stat-card border-left-warning shadow h-100 py-2">
                                        <div class="card-body">
                                            <div class="row no-gutters align-items-center">
                                                <div class="col mr-2">
                                                    <div class="text-xs font-weight-bold text-warning text-uppercase mb-1">
                                                        Pending Deliveries</div>
                                                    <div class="h5 mb-0 font-weight-bold text-gray-800"><asp:Literal ID="litPendingDeliveries" runat="server" Text="0"></asp:Literal></div>
                                                </div>
                                                <div class="col-auto">
                                                    <i class="fas fa-truck fa-2x text-gray-300"></i>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Charts Row -->
                            <div class="row">
                                <!-- Revenue Chart -->
                                <div class="col-xl-8 mb-4">
                                    <div class="card shadow">
                                        <div class="card-header py-3 d-flex flex-row align-items-center justify-content-between">
                                            <h6 class="m-0 font-weight-bold text-primary">Revenue Overview</h6>
                                            <div class="dropdown no-arrow">
                                                <a class="dropdown-toggle" href="#" role="button" id="dropdownMenuLink"
                                                    data-bs-toggle="dropdown" aria-expanded="false">
                                                    <i class="fas fa-ellipsis-v fa-sm fa-fw text-gray-400"></i>
                                                </a>
                                                <ul class="dropdown-menu dropdown-menu-end shadow animated--fade-in"
                                                    aria-labelledby="dropdownMenuLink">
                                                    <li><a class="dropdown-item" href="#">This Week</a></li>
                                                    <li><a class="dropdown-item" href="#">This Month</a></li>
                                                    <li><a class="dropdown-item" href="#">This Year</a></li>
                                                </ul>
                                            </div>
                                        </div>
                                        <div class="card-body">
                                            <div class="chart-area">
                                                <canvas id="revenueChart" height="300"></canvas>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <!-- Order Status Chart -->
                                <div class="col-xl-4 mb-4">
                                    <div class="card shadow">
                                        <div class="card-header py-3 d-flex flex-row align-items-center justify-content-between">
                                            <h6 class="m-0 font-weight-bold text-primary">Order Status</h6>
                                        </div>
                                        <div class="card-body">
                                            <div class="chart-pie pt-4 pb-2">
                                                <canvas id="orderStatusChart" height="250"></canvas>
                                            </div>
                                            <div class="mt-4 text-center small">
                                                <span class="mr-2">
                                                    <i class="fas fa-circle text-primary"></i> Delivered
                                                </span>
                                                <span class="mr-2">
                                                    <i class="fas fa-circle text-success"></i> Out for Delivery
                                                </span>
                                                <span class="mr-2">
                                                    <i class="fas fa-circle text-info"></i> Pending
                                                </span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Second Row -->
                            <div class="row">
                                <!-- Top Products -->
                                <div class="col-lg-6 mb-4">
                                    <div class="card shadow">
                                        <div class="card-header py-3">
                                            <h6 class="m-0 font-weight-bold text-primary">Top Selling Products</h6>
                                        </div>
                                        <div class="card-body">
                                            <div class="table-responsive">
                                                <asp:GridView ID="gvTopProducts" runat="server" AutoGenerateColumns="False" 
                                                    CssClass="table table-bordered" Width="100%" GridLines="None">
                                                    <Columns>
                                                        <asp:BoundField DataField="ProductName" HeaderText="Product" />
                                                        <asp:BoundField DataField="CategoryName" HeaderText="Category" />
                                                        <asp:BoundField DataField="TotalSales" HeaderText="Sales" />
                                                        <asp:BoundField DataField="TotalRevenue" HeaderText="Revenue" DataFormatString="${0:N2}" />
                                                    </Columns>
                                                    <EmptyDataTemplate>
                                                        No products found.
                                                    </EmptyDataTemplate>
                                                </asp:GridView>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <!-- Recent Orders -->
                                <div class="col-lg-6 mb-4">
                                    <div class="card shadow">
                                        <div class="card-header py-3">
                                            <h6 class="m-0 font-weight-bold text-primary">Recent Orders</h6>
                                        </div>
                                        <div class="card-body">
                                            <div class="table-responsive">
                                                <asp:GridView ID="gvRecentOrders" runat="server" AutoGenerateColumns="False" 
                                                    CssClass="table table-bordered" Width="100%" GridLines="None">
                                                    <Columns>
                                                        <asp:BoundField DataField="OrderID" HeaderText="Order ID" />
                                                        <asp:BoundField DataField="CustomerName" HeaderText="Customer" />
                                                        <asp:BoundField DataField="TotalAmount" HeaderText="Amount" DataFormatString="${0:N2}" />
                                                        <asp:TemplateField HeaderText="Status">
                                                            <ItemTemplate>
                                                                <span class='badge <%# GetStatusBadgeClass(Eval("OrderStatus").ToString()) %>'>
                                                                    <%# Eval("OrderStatus") %>
                                                                </span>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                    </Columns>
                                                    <EmptyDataTemplate>
                                                        No recent orders found.
                                                    </EmptyDataTemplate>
                                                </asp:GridView>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Other tabs would go here (Orders, Products, Categories, etc.) -->
                        <div class="tab-pane fade" id="orders">
                            <!-- Orders management content -->
                        </div>
                        <div class="tab-pane fade" id="products">
                            <!-- Products management content -->
                        </div>
                        <!-- More tabs... -->
                    </div>
                </div>
            </div>
        </div>
    </form>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <!-- Custom JS -->
    <script>
        // Initialize charts when DOM is loaded
        document.addEventListener('DOMContentLoaded', function () {
            // Revenue Chart
            var ctx = document.getElementById('revenueChart').getContext('2d');
            window.revenueChart = new Chart(ctx, {
                type: 'line',
                data: {
                    labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'],
                    datasets: [{
                        label: 'Revenue',
                        data: [],
                        backgroundColor: 'rgba(78, 115, 223, 0.05)',
                        borderColor: 'rgba(78, 115, 223, 1)',
                        pointBackgroundColor: 'rgba(78, 115, 223, 1)',
                        pointBorderColor: '#fff',
                        pointHoverBackgroundColor: '#fff',
                        pointHoverBorderColor: 'rgba(78, 115, 223, 1)',
                        borderWidth: 2,
                        tension: 0.3
                    }]
                },
                options: {
                    maintainAspectRatio: false,
                    plugins: {
                        legend: {
                            display: false
                        }
                    },
                    scales: {
                        y: {
                            beginAtZero: true,
                            ticks: {
                                callback: function (value) {
                                    return '$' + value.toLocaleString();
                                }
                            }
                        }
                    }
                }
            });

            // Order Status Chart
            var ctx2 = document.getElementById('orderStatusChart').getContext('2d');
            window.orderStatusChart = new Chart(ctx2, {
                type: 'doughnut',
                data: {
                    labels: ['Delivered', 'Out for Delivery', 'Pending'],
                    datasets: [{
                        data: [],
                        backgroundColor: ['#4e73df', '#1cc88a', '#36b9cc'],
                        hoverBackgroundColor: ['#2e59d9', '#17a673', '#2c9faf'],
                        hoverBorderColor: "rgba(234, 236, 244, 1)",
                    }]
                },
                options: {
                    maintainAspectRatio: false,
                    plugins: {
                        legend: {
                            display: false
                        }
                    },
                    cutout: '70%',
                }
            });
        });
    </script>
</body>
</html>