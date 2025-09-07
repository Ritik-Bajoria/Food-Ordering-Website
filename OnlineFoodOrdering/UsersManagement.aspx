<%@ Page Language="C#" AutoEventWireup="true" CodeFile="UsersManagement.aspx.cs" Inherits="OnlineFoodOedering.UsersMangement" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Manage Users | FoodExpress</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css" />
    <style>
        /* Admin Layout */
        .admin-container {
            display: flex;
            min-height: 100vh;
        }

        .admin-content {
            flex: 1;
            padding: 20px;
            background: #f5f5f5;
        }

        .admin-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            padding-bottom: 15px;
            border-bottom: 1px solid #eee;
        }

        /* Filter Bar */
        .filter-bar {
            display: flex;
            gap: 15px;
            margin-bottom: 20px;
            padding: 15px;
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.05);
        }

        .form-group {
            margin-bottom: 0;
        }

            .form-group label {
                display: block;
                margin-bottom: 5px;
                font-weight: 500;
                color: #555;
            }

        .form-control {
            width: 100%;
            padding: 8px 12px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 14px;
        }

        /* Users Grid */
        .users-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        /* User Card */
        .user-card {
            background: white;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            transition: transform 0.3s, box-shadow 0.3s;
            overflow: hidden;
            position: relative;
            padding: 20px;
        }

            .user-card:hover {
                transform: translateY(-5px);
                box-shadow: 0 6px 12px rgba(0,0,0,0.15);
            }

        .user-avatar {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            background: #e74c3c;
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 32px;
            font-weight: bold;
            margin: 0 auto 15px;
        }

        .user-name {
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 5px;
            color: #333;
            text-align: center;
        }

        .user-email {
            font-size: 14px;
            color: #7f8c8d;
            margin-bottom: 10px;
            text-align: center;
            word-break: break-all;
        }

        .user-details {
            font-size: 13px;
            color: #555;
            margin-bottom: 5px;
        }

            .user-details i {
                width: 20px;
                color: #e74c3c;
            }

        .user-type {
            position: absolute;
            top: 15px;
            right: 15px;
            padding: 3px 8px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: bold;
        }

            .user-type.admin {
                background: #e74c3c;
                color: white;
            }

            .user-type.customer {
                background: #3498db;
                color: white;
            }

        .user-actions {
            display: flex;
            justify-content: center;
            gap: 10px;
            margin-top: 15px;
        }

        /* Modal */
        .modal {
            display: none;
            position: fixed;
            z-index: 1000;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0,0,0,0.5);
            overflow: auto;
        }

        .modal-content {
            background-color: #fff;
            margin: 5% auto;
            padding: 25px;
            border-radius: 8px;
            width: 90%;
            max-width: 500px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.3);
            position: relative;
        }

        .modal-close {
            position: absolute;
            top: 15px;
            right: 20px;
            font-size: 24px;
            cursor: pointer;
            color: #aaa;
        }

            .modal-close:hover {
                color: #333;
            }

        .modal-title {
            margin-top: 0;
            color: #2c3e50;
            font-size: 22px;
            padding-bottom: 10px;
            border-bottom: 1px solid #eee;
        }

        .modal-footer {
            margin-top: 20px;
            padding-top: 15px;
            border-top: 1px solid #eee;
            text-align: right;
        }

        /* Buttons */
        .btn {
            padding: 8px 16px;
            border: none;
            border-radius: 4px;
            font-size: 14px;
            cursor: pointer;
            transition: all 0.3s;
        }

        .btn-primary {
            background-color: #e74c3c;
            color: white;
        }

            .btn-primary:hover {
                background-color: #c0392b;
            }

        .btn-secondary {
            background-color: #95a5a6;
            color: white;
        }

            .btn-secondary:hover {
                background-color: #7f8c8d;
            }

        .action-icon {
            color: #7f8c8d;
            cursor: pointer;
            transition: color 0.3s;
        }

            .action-icon:hover {
                color: #e74c3c;
            }

        /* Validation */
        .validation-error {
            color: #e74c3c;
            font-size: 12px;
            margin-top: 5px;
            display: block;
        }

        /* Pagination */
        .pagination {
            display: flex;
            justify-content: center;
            gap: 5px;
            margin-top: 30px;
        }

        .page-link {
            padding: 5px 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            color: #333;
            text-decoration: none;
        }

            .page-link:hover {
                background-color: #f5f5f5;
            }

            .page-link.current {
                background-color: #e74c3c;
                color: white;
                border-color: #e74c3c;
            }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server" />
        
        <div class="admin-container">
            <div class="admin-content">
                <div class="admin-header">
                    <h2><i class="fas fa-users"></i> Manage Users</h2>
                    <button class="btn btn-primary" onclick="openAddModal(); return false;">
                        <i class="fas fa-plus"></i> Add User
                    </button>
                </div>
                
                <div class="filter-bar">
                    <div class="form-group" style="flex-grow: 1;">
                        <label>Search:</label>
                        <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" 
                            placeholder="Search users..." AutoPostBack="true" OnTextChanged="txtSearch_TextChanged"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label>User Type:</label>
                        <asp:DropDownList ID="ddlUserType" runat="server" CssClass="form-control" 
                            AutoPostBack="true" OnSelectedIndexChanged="ddlUserType_SelectedIndexChanged">
                            <asp:ListItem Value="">All Users</asp:ListItem>
                            <asp:ListItem Value="Admin">Admins</asp:ListItem>
                            <asp:ListItem Value="Customer">Customers</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>
                
                <div class="users-grid" runat="server">
                    <asp:Repeater ID="rptUsers" runat="server">
                        <ItemTemplate>
                            <div class="user-card">
                                <div class="user-avatar">
                                    <%# GetInitials(Eval("FullName").ToString()) %>
                                </div>
                                <span class='user-type <%# Eval("UserType").ToString().ToLower() %>'>
                                    <%# Eval("UserType") %>
                                </span>
                                <h3 class="user-name"><%# Eval("FullName") %></h3>
                                <div class="user-email"><%# Eval("Email") %></div>
                                
                                <div class="user-details">
                                    <i class="fas fa-phone"></i> <%# string.IsNullOrEmpty(Eval("PhoneNumber").ToString()) ? "Not provided" : Eval("PhoneNumber") %>
                                </div>
                                <div class="user-details">
                                    <i class="fas fa-map-marker-alt"></i> <%# string.IsNullOrEmpty(Eval("Address").ToString()) ? "Not provided" : Eval("Address") %>
                                </div>
                                <div class="user-details">
                                    <i class="fas fa-calendar-alt"></i> Joined: <%# Convert.ToDateTime(Eval("CreatedAt")).ToString("MMM dd, yyyy") %>
                                </div>
                                
                                <div class="user-actions">
                                    <i class="fas fa-edit action-icon" 
                                       onclick="openEditUserModal(
                                           '<%# Eval("UserID") %>', 
                                           '<%# Eval("FullName").ToString().Replace("'", "\\'") %>', 
                                           '<%# Eval("Email").ToString().Replace("'", "\\'") %>', 
                                           '<%# Eval("PhoneNumber") != null ? Eval("PhoneNumber").ToString().Replace("'", "\\'") : "" %>', 
                                           '<%# Eval("Address") != null ? Eval("Address").ToString().Replace("'", "\\'") : "" %>', 
                                           '<%# Eval("UserType") %>'
                                       )"
                                       title="Edit"></i>
       
                                    <i class="fas fa-trash action-icon" 
                                       onclick="confirmDeleteUser('<%# Eval("UserID") %>')"
                                       title="Delete"></i>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
                
                <div class="pagination" runat="server">
                    <asp:Repeater ID="rptPager" runat="server">
                        <ItemTemplate>
                            <asp:LinkButton ID="lnkPage" runat="server" Text='<%#Eval("Text") %>' 
                                CommandArgument='<%# Eval("Value") %>' CssClass='<%# Convert.ToBoolean(Eval("Enabled")) ? "page-link" : "page-link current" %>'
                                OnClick="Page_Changed" OnClientClick='<%# !Convert.ToBoolean(Eval("Enabled")) ? "return false;" : "" %>'>
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>
        </div>
        
        <!-- Add/Edit Modal -->
        <div id="userModal" class="modal">
            <div class="modal-content">
                <span class="modal-close" onclick="closeModal()">&times;</span>
                <h3 class="modal-title">
                    <asp:Label ID="lblModalTitle" runat="server" Text="Add New User"></asp:Label>
                </h3>
                <asp:HiddenField ID="hfUserId" runat="server" />
                
                <div class="form-group">
                    <label>Full Name</label>
                    <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" 
                        placeholder="Enter full name"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvFullName" runat="server" 
                        ControlToValidate="txtFullName" ErrorMessage="Required" 
                        CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
                
                <div class="form-group">
                    <label>Email</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" 
                        placeholder="Enter email" TextMode="Email"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvEmail" runat="server" 
                        ControlToValidate="txtEmail" ErrorMessage="Required" 
                        CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="revEmail" runat="server" 
                        ControlToValidate="txtEmail" ValidationExpression="^\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*$"
                        ErrorMessage="Invalid email format" CssClass="validation-error" Display="Dynamic"></asp:RegularExpressionValidator>
                </div>
                
                <div class="form-row">
                    <div class="form-group" style="flex: 1;">
                        <label>Phone Number</label>
                        <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" 
                            placeholder="Enter phone number"></asp:TextBox>
                    </div>
                    
                    <div class="form-group" style="flex: 1;">
                        <label>User Type</label>
                        <asp:DropDownList ID="ddlUserTypeModal" runat="server" CssClass="form-control">
                            <asp:ListItem Value="Admin">Admin</asp:ListItem>
                            <asp:ListItem Value="Customer" Selected="True">Customer</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>
                
                <div class="form-group">
                    <label>Address</label>
                    <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" 
                        TextMode="MultiLine" Rows="3" placeholder="Enter address"></asp:TextBox>
                </div>
                
                <div class="form-group" id="passwordGroup" runat="server">
                    <label>Password</label>
                    <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" 
                        placeholder="Enter password" TextMode="Password"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvPassword" runat="server" 
                        ControlToValidate="txtPassword" ErrorMessage="Required" 
                        CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
                
                <div class="modal-footer">
                    <asp:Button ID="btnSave" runat="server" Text="Save User" 
                        CssClass="btn btn-primary" OnClick="btnSave_Click" />
                    <button type="button" class="btn btn-secondary" onclick="closeModal()">Cancel</button>
                </div>
            </div>
        </div>
    </form>

    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <script>
        // Modal functions
        function openAddModal() {
            closeModal();
            document.querySelector("[id$='hfUserId']").value = '0';
            document.getElementById('<%= lblModalTitle.ClientID %>').innerText = 'Add New User';
            document.getElementById('<%= passwordGroup.ClientID %>').style.display = 'block';
            document.getElementById('userModal').style.display = 'block';
        }

        function closeModal() {
            document.getElementById('userModal').style.display = 'none';
        }

        // Close modal when clicking outside
        window.onclick = function(event) {
            var modal = document.getElementById('userModal');
            if (event.target == modal) {
                closeModal();
            }
        }
        function openEditUserModal(userId, fullName, email, phone, address, userType) {
            // Populate your edit modal with user data
            document.querySelector("[id$='hfUserId']").value = userId;
            document.getElementById('<%= txtFullName.ClientID %>').value = fullName;
            document.getElementById('<%= txtEmail.ClientID %>').value = email;
            document.getElementById('<%= txtPhone.ClientID %>').value = phone;
            document.getElementById('<%= txtAddress.ClientID %>').value = address;
            document.getElementById('<%= ddlUserTypeModal.ClientID %>').value = userType;

            // Show the modal
            document.getElementById('userModal').style.display = 'block';
        }

        function confirmDeleteUser(userId) {
            Swal.fire({
                title: 'Delete User?',
                text: "You won't be able to revert this!",
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#e74c3c',
                cancelButtonColor: '#95a5a6',
                confirmButtonText: 'Yes, delete it!'
            }).then((result) => {
                if (result.isConfirmed) {
                    __doPostBack('DeleteUser', userId);
                }
            });
        }
    </script>
</body>
</html>