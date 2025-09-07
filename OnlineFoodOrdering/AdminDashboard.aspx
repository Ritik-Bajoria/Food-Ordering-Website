<%@ Page Title="" Language="C#" MasterPageFile="~/admin.Master" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="OnlineFoodOedering.AdminDashboard" %>
<asp:Content ID="Content1" ContentPlaceHolderID="titleContent" runat="server">
    Admin Dashboard | FoodExpress
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
    <style>
        main{
            padding:0;
        }
        .admin-container {
            display: flex;
        }
        .admin-sidebar {
            width: 250px;
            background: #2c3e50;
            color: white;
            padding: 20px 0;
        }
        .admin-content {
            flex: 1;
            padding: 20px;
            background: #f5f5f5;
        }
        .admin-menu-item {
            padding: 12px 20px;
            cursor: pointer;
            transition: all 0.3s;
            border-left: 4px solid transparent;
        }
        .admin-menu-item:hover, .admin-menu-item.active {
            background: #34495e;
            border-left: 4px solid #e74c3c;
        }
        .admin-menu-item i {
    margin-right: 8px;
    color: #dc3545; /* red icon for logout */
}

.admin-menu-item .aspNetDisabled,
.admin-menu-item a {
    text-decoration: none;
    color: #dc3545; /* red text */
    font-weight: bold;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    transition: color 0.3s ease;
}

.admin-menu-item a:hover {
    color: #bd2130;
}

    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="admin-container">
        <!-- Sidebar Navigation -->
        <div class="admin-sidebar">
            <div class="admin-menu-item active" data-target="DashboardContent">
                <i class="fas fa-tachometer-alt"></i> Dashboard Overview
            </div>
            <div class="admin-menu-item" data-target="UsersContent">
                <i class="fas fa-users"></i> Manage Users
            </div>
            <div class="admin-menu-item" data-target="CategoriesContent">
                <i class="fas fa-tags"></i> Category Management
            </div>
            <div class="admin-menu-item" data-target="ProductsContent">
                <i class="fas fa-utensils"></i> Manage Products
            </div>
            <div class="admin-menu-item" data-target="OrdersContent">
                <i class="fas fa-shopping-cart"></i> Manage Orders
            </div>
            <div class="admin-menu-item" data-target="DeliveryContent">
                <i class="fas fa-truck"></i> Delivery Management
            </div>
            <div class="admin-menu-item" data-target="DeliveryContent">
                <asp:LinkButton ID="lnkLogout" runat="server" OnClick="lnkLogout_Click"><i class="fas fa-sign-out-alt"></i> Logout</asp:LinkButton>
            </div>
        </div>

        <!-- Content Area -->
        <div class="admin-content">
            <asp:ScriptManager ID="ScriptManager1" runat="server" EnablePartialRendering="true"></asp:ScriptManager>
            
            <asp:UpdatePanel ID="MainUpdatePanel" runat="server" UpdateMode="Conditional">
                <ContentTemplate>
                    <!-- Initial Content -->
                    <div id="DashboardContent" class="content-section">
                        <h2><i class="fas fa-tachometer-alt"></i> Dashboard Overview</h2>
                        <div class="dashboard-stats">
                        <iframe src="Dashboard.aspx" frameborder="0" style="width:100%; height:100vh"></iframe>
                        </div>
                    </div>

                    <!-- Dynamic Content Sections (initially hidden) -->
                    <div id="UsersContent" class="content-section" style="display:none;">
                        <iframe src="UsersManagement.aspx" frameborder="0" style="width:100%; height:100vh;"></iframe>
                    </div>

                    <div id="CategoriesContent" class="content-section" style="display:none;">
                        <iframe src="categoriesManagement.aspx" frameborder="0" style="width:100%; height:100vh;"></iframe>
                    </div>

                    <div id="ProductsContent" class="content-section" style="display:none;">
                        <iframe src="ProductsManagement.aspx" frameborder="0" style="width:100%; height:100vh;"></iframe>
                    </div>

                    <div id="OrdersContent" class="content-section" style="display:none;">
                        <iframe src="OrderManagement.aspx" frameborder="0" style="width:100%; height:100vh;"></iframe>
                    </div>

                    <div id="DeliveryContent" class="content-section" style="display:none;">
                        <iframe src="DeliveryManagement.aspx" frameborder="0" style="width:100%; height:100vh;"></iframe>
                    </div>
                </ContentTemplate>
            </asp:UpdatePanel>
        </div>
    </div>

    <script>
        // Handle menu clicks
        document.querySelectorAll('.admin-menu-item').forEach(item => {
            item.addEventListener('click', function () {
                // Update active menu item
                document.querySelectorAll('.admin-menu-item').forEach(i => i.classList.remove('active'));
                this.classList.add('active');

                // Hide all content sections
                document.querySelectorAll('.content-section').forEach(section => {
                    section.style.display = 'none';
                });

                // Show selected content
                const target = this.getAttribute('data-target');
                document.getElementById(target).style.display = 'block';

                // Refresh iframe content when shown
                const iframe = document.querySelector(`#${target} iframe`);
                if (iframe) {
                    iframe.src = iframe.src; // Refresh iframe
                }
            });
        });
    </script>
</asp:Content>
