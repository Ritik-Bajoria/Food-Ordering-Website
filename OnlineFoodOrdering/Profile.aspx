 <%@ Page Title="User Profile" Language="C#" MasterPageFile="~/layout.Master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="OnlineFoodOrdering.Profile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="titleContent" runat="server">
    User Profile
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet" />
    <style type="text/css">
        /* Base Styles */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            color: #333;
            line-height: 1.6;
        }
.header-logo{
    display:flex;
    align-items:center;
}
        /* Profile Container */
        .profile-container {
            background-color: #f8f9fa;
            min-height: calc(100vh - 120px);
            padding: 2rem 0;
        }
        
        /* Header */
        .profile-header {
            margin-bottom: 2rem;
            padding-bottom: 1rem;
        }
        .profile-header h2 {
            font-weight: 600;
            color: #2c3e50;
        }
        .profile-header p {
            color: #7f8c8d;
        }
        
        /* Tabs */
        .profile-tabs {
            border-bottom: 1px solid #dee2e6;
            margin-bottom: 2rem;
        }
        .profile-tabs .nav-link {
            color: #495057;
            border: none;
            padding: 0.75rem 1.25rem;
            font-weight: 500;
            margin-right: 0.5rem;
            border-radius: 0;
            transition: all 0.3s ease;
        }
        .profile-tabs .nav-link:hover {
            color: #0d6efd;
            border-bottom: 3px solid rgba(13, 110, 253, 0.3);
        }
        .profile-tabs .nav-link.active {
            color: #0d6efd;
            background-color: transparent;
            border-bottom: 3px solid #0d6efd;
            font-weight: 600;
        }
        
        /* Cards */
        .profile-card {
            border: none;
            border-radius: 0.5rem;
            box-shadow: 0 0.125rem 0.25rem rgba(0, 0, 0, 0.075);
            margin-bottom: 2rem;
        }
        .profile-card .card-header {
            background-color: #0d6efd;
            color: white;
            padding: 1rem 1.5rem;
            border-bottom: none;
            border-radius: 0.5rem 0.5rem 0 0 !important;
        }
        .profile-card .card-body {
            padding: 1.5rem;
            background-color: white;
            border-radius: 0 0 0.5rem 0.5rem;
        }
        
        /* Form Elements */
        .form-group {
            margin-bottom: 1.25rem;
        }
        .form-label {
            font-weight: 500;
            margin-bottom: 0.5rem;
            display: block;
        }
        .input-group-text {
            background-color: #f8f9fa;
            border-right: none;
        }
        .form-control {
            border-radius: 0.375rem;
            padding: 0.5rem 1rem;
            border-left: none;
        }
        .form-control:focus {
            border-color: #86b7fe;
            box-shadow: 0 0 0 0.25rem rgba(13, 110, 253, 0.25);
        }
        .input-group .form-control:focus {
            box-shadow: none;
        }
        
        /* Buttons */
        .btn {
            padding: 0.5rem 1.25rem;
            border-radius: 0.375rem;
            font-weight: 500;
            transition: all 0.2s;
        }
        .btn-primary {
            background-color: #0d6efd;
            border-color: #0d6efd;
        }
        .btn-primary:hover {
            background-color: #0b5ed7;
            border-color: #0a58ca;
        }
        .btn-outline-secondary {
            border-left: none;
        }
        .btn-outline-secondary:hover {
            background-color: #f8f9fa;
        }
        
        /* Alerts */
        .alert-message {
            display: none;
            padding: 0.75rem 1rem;
            border-radius: 0.375rem;
            margin-bottom: 1.5rem;
        }
        .alert-success {
            background-color: #d1e7dd;
            color: #0f5132;
            border: 1px solid #badbcc;
        }
        .alert-danger {
            background-color: #f8d7da;
            color: #842029;
            border: 1px solid #f5c2c7;
        }
        
        /* Order History */
        .order-details {
            background-color: white;
            border-radius: 0.5rem;
            padding: 1.25rem;
            margin-bottom: 1.25rem;
            box-shadow: 0 0.125rem 0.25rem rgba(0, 0, 0, 0.075);
            border: 1px solid #e9ecef;
        }
        .order-item {
            padding: 0.75rem 0;
            border-bottom: 1px solid #e9ecef;
        }
        .order-item:last-child {
            border-bottom: none;
        }
        .order-item:hover {
            background-color: #f8f9fa;
        }
        
        /* Badges */
        .badge {
            font-weight: 500;
            padding: 0.35em 0.65em;
            border-radius: 0.375rem;
            font-size: 0.85em;
        }
        .badge-warning {
            background-color: #fff3cd;
            color: #664d03;
        }
        .badge-danger {
            background-color: #f8d7da;
            color: #842029;
        }
        .badge-info {
            background-color: #cff4fc;
            color: #055160;
        }
        .badge-success {
            background-color: #d1e7dd;
            color: #0f5132;
        }
        
        /* Empty State */
        .no-orders {
            padding: 2.5rem;
            text-align: center;
            background-color: #f8f9fa;
            border-radius: 0.5rem;
            margin: 1.5rem 0;
        }
        .no-orders i {
            font-size: 2.5rem;
            color: #adb5bd;
            margin-bottom: 1rem;
        }
        
        /* Password Strength */
        .password-strength {
            margin-top: 0.5rem;
        }
        .password-strength .progress {
            height: 0.375rem;
            border-radius: 0.375rem;
            background-color: #e9ecef;
        }
        .password-strength-text {
            font-size: 0.85rem;
            margin-top: 0.25rem;
        }
        
        /* Validation */
        .text-danger {
            font-size: 0.85rem;
        }
        
        /* Responsive Adjustments */
        @media (max-width: 767.98px) {
            .profile-tabs .nav-link {
                padding: 0.5rem 1rem;
                font-size: 0.9rem;
                margin-right: 0.25rem;
            }
            .profile-card .card-body {
                padding: 1.25rem;
            }
            .order-item > div {
                margin-bottom: 0.5rem;
            }
        }
    </style>
 </asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="profile-container">
        <div class="container">
            <div class="profile-header">
                <h2 class="mb-2"><i class="fas fa-user-circle me-2"></i>My Profile</h2>
                <p class="text-muted mb-0">Manage your account information and order history</p>
            </div>
            
            <ul class="nav nav-tabs profile-tabs" id="profileTabs" role="tablist">
                <li class="nav-item" role="presentation">
                    <button  class="nav-link active" id="profile-tab" data-bs-toggle="tab" data-bs-target="#profile" type="button" role="tab" aria-controls="profile" aria-selected="true">
                        <i class="fas fa-user me-2"></i>Profile
                    </button>
                </li>
                <li class="nav-item" role="presentation">
                    <button class="nav-link" id="password-tab" data-bs-toggle="tab" data-bs-target="#password" type="button" role="tab" aria-controls="password" aria-selected="false">
                        <i class="fas fa-lock me-2"></i>Password
                    </button>
                </li>
                <li class="nav-item" role="presentation">
                    <button class="nav-link" id="orders-tab" data-bs-toggle="tab" data-bs-target="#orders" type="button" role="tab" aria-controls="orders" aria-selected="false">
                        <i class="fas fa-receipt me-2"></i>Orders
                    </button>
                </li>
            </ul>
            
            <div class="tab-content" id="profileTabsContent">
                <!-- Profile Information Tab -->
                <div class="tab-pane fade show active" id="profile" role="tabpanel" aria-labelledby="profile-tab">
                    <div class="profile-card card">
                        <div class="card-header">
                            <h5 class="mb-0"><i class="fas fa-user-edit me-2"></i>Personal Information</h5>
                        </div>
                        <div class="card-body">
                            <div id="lblProfileMessage" runat="server" class="alert-message" clientidmode="Static"></div>
                            
                            <div class="form-group">
                                <label class="form-label">Full Name</label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="fas fa-user"></i></span>
                                    <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" MaxLength="255"></asp:TextBox>
                                </div>
                                <asp:RequiredFieldValidator ID="rfvFullName" runat="server" ControlToValidate="txtFullName" ValidationGroup="profile"
                                    ErrorMessage="Full name is required" CssClass="text-danger d-block mt-1" Display="Dynamic" EnableClientScript="False" ValidateRequestMode="Enabled"></asp:RequiredFieldValidator>
                            </div>
                            
                            <div class="form-group">
                                <label class="form-label">Email Address
                                <div class="input-group">
                                    <span class="input-group-text"><i class="fas fa-envelope"></i></span>
                                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                                </div>
                            </div>
                            
                            <div class="form-group">
                                <label class="form-label">Phone Number</label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="fas fa-phone"></i></span>
                                    <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" MaxLength="20"></asp:TextBox>
                                </div>
                                <asp:RegularExpressionValidator ID="revPhone" runat="server" ControlToValidate="txtPhone" ValidationGroup="profile"
                                    ErrorMessage="Please enter a valid phone number" CssClass="text-danger d-block mt-1" Display="Dynamic"
                                    ValidationExpression="^[0-9]{10,15}$" EnableClientScript="False"></asp:RegularExpressionValidator>
                            </div>
                            
                            <div class="form-group">
                                <label class="form-label">Address</label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="fas fa-map-marker-alt"></i></span>
                                    <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3"></asp:TextBox>
                                </div>
                            </div>
                            
                            <div class="form-group mt-4">
                                <asp:Button  ID="btnUpdateProfile" runat="server" Text="Update Profile" ValidationGroup="profile"
                                    CssClass="btn btn-primary px-4" OnClick="btnUpdateProfile_Click" />
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Change Password Tab -->
                <div class="tab-pane fade" id="password" role="tabpanel" aria-labelledby="password-tab">
                    <div class="profile-card card">
                        <div class="card-header">
                            <h5 class="mb-0"><i class="fas fa-key me-2"></i>Change Password</h5>
                        </div>
                        <div class="card-body">
                            <div id="lblPasswordMessage" runat="server" class="alert-message" clientidmode="Static"></div>
                            
                            <div class="form-group">
                                <label class="form-label">Current Password</label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="fas fa-lock"></i></span>
                                    <asp:TextBox ID="txtCurrentPassword" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
                                    <button class="btn btn-outline-secondary toggle-password" type="button">
                                        <i class="fas fa-eye"></i>
                                    </button>
                                </div>
                                <asp:RequiredFieldValidator ID="rfvCurrentPassword" runat="server" ControlToValidate="txtCurrentPassword" EnableClientScript="False" ValidationGroup="password"
                                    ErrorMessage="Current password is required" CssClass="text-danger d-block mt-1" Display="Dynamic"></asp:RequiredFieldValidator>
                            </div>
                            
                            <div class="form-group">
                                <label class="form-label">New Password</label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="fas fa-lock"></i></span>
                                    <asp:TextBox ID="txtNewPassword" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
                                    <button class="btn btn-outline-secondary toggle-password" type="button">
                                        <i class="fas fa-eye"></i>
                                    </button>
                                </div>
                                <asp:RequiredFieldValidator ID="rfvNewPassword" runat="server" ControlToValidate="txtNewPassword" EnableClientScript="False" ValidationGroup="password"
                                    ErrorMessage="New password is required" CssClass="text-danger d-block mt-1" Display="Dynamic"></asp:RequiredFieldValidator>
                                <div class="password-strength mt-2">
                                    <div class="progress">
                                        <div class="progress-bar" role="progressbar" style="width: 0%"></div>
                                    </div>
                                    <small class="text-muted password-strength-text">Password strength: Very Weak</small>
                                </div>
                            </div>
                            
                            <div class="form-group">
                                <label class="form-label">Confirm Password</label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="fas fa-lock"></i></span>
                                    <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
                                    <button class="btn btn-outline-secondary toggle-password" type="button">
                                        <i class="fas fa-eye"></i>
                                    </button>
                                </div>
                                <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server" ControlToValidate="txtConfirmPassword" EnableClientScript="False" ValidationGroup="password"
                                    ErrorMessage="Please confirm your new password" CssClass="text-danger d-block mt-1" Display="Dynamic"></asp:RequiredFieldValidator>
                                <asp:CompareValidator ID="cvConfirmPassword" runat="server" ControlToValidate="txtConfirmPassword" EnableClientScript="False" ValidationGroup="password"
                                    ControlToCompare="txtNewPassword" ErrorMessage="Passwords do not match" CssClass="text-danger d-block mt-1"
                                    Display="Dynamic"></asp:CompareValidator>
                            </div>
                            
                            <div class="form-group mt-4">
                                <asp:Button ID="btnChangePassword" runat="server" Text="Change Password" ValidationGroup="password"
                                    CssClass="btn btn-primary px-4" OnClick="btnChangePassword_Click" />
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Order History Tab -->
                <div class="tab-pane fade" id="orders" role="tabpanel" aria-labelledby="orders-tab">
                    <div class="profile-card card">
                        <div class="card-header">
                            <h5 class="mb-0"><i class="fas fa-history me-2"></i>Order History</h5>
                        </div>
                        <div class="card-body">
                            <div id="lblOrderMessage" runat="server" class="alert-message" clientidmode="Static"></div>
                            
                            <asp:Repeater ID="rptOrders" runat="server" OnItemDataBound="rptOrders_ItemDataBound">
                                <ItemTemplate>
                                    <div class="order-details">
                                        <div class="row mb-3">
                                            <div class="col-md-6">
                                                <h6 class="mb-2"><i class="fas fa-receipt me-2"></i>Order #<%# Eval("OrderID") %></h6>
                                                <p class="text-muted mb-1"><i class="far fa-calendar-alt me-2"></i><%# Eval("OrderDate", "{0:dd MMM yyyy HH:mm}") %></p>
                                                <p class="mb-0">
                                                    <i class="fas fa-truck me-2"></i>Status: 
                                                    <span class='badge <%# GetStatusBadgeClass(Eval("OrderStatus").ToString()) %>'>
                                                        <%# Eval("OrderStatus") %>
                                                    </span>
                                                </p>
                                            </div>
                                            <div class="col-md-6 text-md-end">
                                                <h5 class="text-primary mb-2"><%# Eval("TotalAmount", "{0:C}") %></h5>
                                                <p class="mb-0">
                                                    <i class="far fa-credit-card me-2"></i>Payment: 
                                                    <span class='badge <%# GetPaymentBadgeClass(Eval("PaymentStatus").ToString()) %>'>
                                                        <%# Eval("PaymentStatus") %>
                                                    </span>
                                                </p>
                                            </div>
                                        </div>
                                        
                                        <h6 class="mt-3 mb-3"><i class="fas fa-list-ul me-2"></i>Order Items</h6>
                                        <asp:Repeater ID="rptOrderItems" runat="server">
                                            <ItemTemplate>
                                                <div class="order-item">
                                                    <div class="row align-items-center">
                                                        <div class="col-md-6">
                                                            <strong><%# Eval("ProductName") %></strong>
                                                        </div>
                                                        <div class="col-md-2 text-center">
                                                            <%# Eval("Quantity") %> x
                                                        </div>
                                                        <div class="col-md-2 text-end">
                                                            <%# Eval("UnitPrice", "{0:C}") %>
                                                        </div>
                                                        <div class="col-md-2 text-end fw-bold">
                                                            <%# Eval("Subtotal", "{0:C}") %>
                                                        </div>
                                                    </div>
                                                </div>
                                            </ItemTemplate>
                                        </asp:Repeater>
                                        
                                        <div class="mt-3 text-end">
                                            <asp:Button ID="btnCancelOrder" runat="server" Text="Cancel Order" 
                                                CssClass="btn btn-sm btn-outline-danger" Visible='<%# Eval("OrderStatus").ToString() == "Pending" %>'
                                                CommandArgument='<%# Eval("OrderID") %>' OnClick="btnCancelOrder_Click" 
                                                OnClientClick='<%# "return confirmCancel(" + Eval("OrderID") + ");" %>' />
                                        </div>
                                    </div>
                                </ItemTemplate>
                                <AlternatingItemTemplate>
                                    <div class="order-details" style="background-color: #f8fafc;">
                                        <!-- Same content as ItemTemplate -->
                                    </div>
                                </AlternatingItemTemplate>
                            </asp:Repeater>
                            
                            <asp:Panel ID="pnlNoOrders" runat="server" CssClass="no-orders" Visible="false">
                                <i class="fas fa-shopping-basket"></i>
                                <h5 class="mb-3">You haven't placed any orders yet</h5>
                                <p class="text-muted mb-4">When you place orders, they will appear here</p>
                                <a href="Menu.aspx" class="btn btn-primary"><i class="fas fa-utensils me-2"></i>Browse Menu</a>
                            </asp:Panel>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    </label>
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="scripts" runat="server">
        <!-- Required Bootstrap JS Bundle with Popper -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/zxcvbn/4.4.2/zxcvbn.js"></script>
    <script type="text/javascript">
        document.addEventListener("DOMContentLoaded", function () {
            const hash = window.location.hash;

            if (hash) {
                // Use requestAnimationFrame to delay just enough to avoid scroll jump
                requestAnimationFrame(() => {
                    const tabTrigger = document.querySelector('button[data-bs-target="' + hash + '"]');
                    if (tabTrigger) {
                        const tab = new bootstrap.Tab(tabTrigger);
                        tab.show();

                        // Scroll to top after showing the tab
                        window.scrollTo({ top: 0, left: 0, behavior: 'smooth' });
                    }
                });
            }
        });
        // Document ready function
        document.addEventListener('DOMContentLoaded', function() {
            // Toggle password visibility
            document.querySelectorAll('.toggle-password').forEach(function(button) {
                button.addEventListener('click', function() {
                    var input = this.parentNode.querySelector('input');
                    var icon = this.querySelector('i');
                    if (input.type === 'password') {
                        input.type = 'text';
                        icon.classList.remove('fa-eye');
                        icon.classList.add('fa-eye-slash');
                    } else {
                        input.type = 'password';
                        icon.classList.remove('fa-eye-slash');
                        icon.classList.add('fa-eye');
                    }
                });
            });

            // Password strength meter
            var newPasswordInput = document.getElementById('<%= txtNewPassword.ClientID %>');
            if (newPasswordInput) {
                newPasswordInput.addEventListener('input', function () {
                    var password = this.value;
                    var result = zxcvbn(password);
                    var strength = result.score;
                    var progressBar = this.closest('.form-group').querySelector('.progress-bar');
                    var strengthText = this.closest('.form-group').querySelector('.password-strength-text');

                    var strengthInfo = [
                        { class: 'bg-danger', text: 'Very Weak' },
                        { class: 'bg-danger', text: 'Weak' },
                        { class: 'bg-warning', text: 'Fair' },
                        { class: 'bg-info', text: 'Good' },
                        { class: 'bg-success', text: 'Strong' }
                    ];

                    var width = (strength + 1) * 25;
                    if (strength === 0) width = 5;

                    progressBar.style.width = width + '%';
                    progressBar.className = 'progress-bar ' + strengthInfo[strength].class;
                    strengthText.textContent = 'Password strength: ' + strengthInfo[strength].text;
                    strengthText.className = 'text-muted password-strength-text ' +
                        (strength < 2 ? 'text-danger' : strength < 3 ? 'text-warning' : strength < 4 ? 'text-info' : 'text-success');
                });
            }
        });

        // Show alert message
        function showAlert(elementId, message, isSuccess) {
            var alert = document.getElementById(elementId);
            if (!alert) return;

            alert.textContent = message;
            alert.className = 'alert-message ' + (isSuccess ? 'alert-success' : 'alert-danger');
            alert.style.display = 'block';

            // Scroll to the alert
            alert.scrollIntoView({ behavior: 'smooth', block: 'center' });

            // Hide alert after 5 seconds
            setTimeout(function () {
                alert.style.display = 'none';
            }, 5000);
        }

        // Confirm order cancellation
        function confirmCancel(orderId) {
            return confirm('Are you sure you want to cancel order #' + orderId + '?');
        }
    </script>
</asp:Content>