<%@ Page Language="C#" AutoEventWireup="true" CodeFile="OrderManagement.aspx.cs" Inherits="OnlineFoodOrdering.OrderManagement" EnableEventValidation="false" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Order Management | FoodExpress</title>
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

        /* Orders Table */
        .orders-table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 30px;
            background: white;
            box-shadow: 0 2px 4px rgba(0,0,0,0.05);
        }

            .orders-table th, .orders-table td {
                padding: 12px 15px;
                text-align: left;
                border-bottom: 1px solid #eee;
            }

            .orders-table th {
                background-color: #f8f9fa;
                font-weight: 600;
                color: #495057;
            }

            .orders-table tr:hover {
                background-color: #f8f9fa;
            }

        /* Status Badges */
        .badge {
            padding: 5px 10px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: 600;
        }

        .badge-pending {
            background-color: #fff3cd;
            color: #856404;
        }

        .badge-delivered {
            background-color: #d4edda;
            color: #155724;
        }

        .badge-canceled {
            background-color: #f8d7da;
            color: #721c24;
        }

        .badge-out-for-delivery {
            background-color: #cce5ff;
            color: #004085;
        }

        /* Action Buttons */
        .action-icon {
            cursor: pointer;
            margin-right: 10px;
            font-size: 16px;
        }

        .fa-eye {
            color: #17a2b8;
        }

        .fa-truck {
            color: #007bff;
        }

        .fa-check {
            color: #28a745;
        }

        .fa-times {
            color: #dc3545;
        }

        /* Order Details Modal */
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
            max-width: 800px;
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

        .order-details {
            margin-top: 20px;
        }

        .row {
            display: flex;
            margin-bottom: 10px;
        }

        .col {
            flex: 1;
        }

        .order-items {
            margin-top: 20px;
        }

            .order-items table {
                width: 100%;
                border-collapse: collapse;
            }

            .order-items th, .order-items td {
                padding: 10px;
                border-bottom: 1px solid #eee;
                text-align: left;
            }

            .order-items th {
                background-color: #f8f9fa;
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
                background-color: #007bff;
                color: white;
                border-color: #007bff;
            }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server" EnablePageMethods="true" />
        
        <div class="admin-container">
            <div class="admin-content">
                <div class="admin-header">
                    <h2><i class="fas fa-shopping-cart"></i> Order Management</h2>
                </div>
                
                <div class="filter-bar">
                    <div class="form-group" style="flex: 1;">
                        <label>Search:</label>
                        <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" 
                            placeholder="Search by order ID or customer name" AutoPostBack="true" OnTextChanged="txtSearch_TextChanged"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label>Status:</label>
                        <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control" 
                            AutoPostBack="true" OnSelectedIndexChanged="ddlStatus_SelectedIndexChanged">
                            <asp:ListItem Value="">All Orders</asp:ListItem>
                            <asp:ListItem Value="Pending">Pending</asp:ListItem>
                            <asp:ListItem Value="Out for Delivery">Out for Delivery</asp:ListItem>
                            <asp:ListItem Value="Delivered">Delivered</asp:ListItem>
                            <asp:ListItem Value="Canceled">Canceled</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="form-group">
                        <label>Date From:</label>
                        <asp:TextBox ID="txtDateFrom" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label>Date To:</label>
                        <asp:TextBox ID="txtDateTo" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    </div>
                    <div class="form-group" style="align-self: flex-end;">
                        <asp:Button ID="btnFilter" runat="server" Text="Apply" CssClass="btn btn-primary" OnClick="btnFilter_Click" />
                    </div>
                </div>
                
                <asp:GridView ID="gvOrders" runat="server" 
    AutoGenerateColumns="false" 
    CssClass="orders-table"
    OnRowCommand="gvOrders_RowCommand" 
    OnRowEditing="gvOrders_RowEditing"
    OnRowCancelingEdit="gvOrders_RowCancelingEdit"
    DataKeyNames="OrderID"
    AutoGenerateEditButton="false"
    AutoGenerateDeleteButton="false">
    <Columns>
        <asp:BoundField DataField="OrderID" HeaderText="Order ID" />
        <asp:BoundField DataField="CustomerName" HeaderText="Customer" />
        <asp:BoundField DataField="OrderDate" HeaderText="Order Date" DataFormatString="{0:dd MMM yyyy HH:mm}" />
        <asp:BoundField DataField="TotalAmount" HeaderText="Total" DataFormatString="{0:C}" />
        <asp:TemplateField HeaderText="Status">
            <ItemTemplate>
                <span class='badge badge-<%# GetStatusClass(Eval("OrderStatus").ToString()) %>'>
                    <%# Eval("OrderStatus") %>
                </span>
            </ItemTemplate>
        </asp:TemplateField>
        <asp:TemplateField HeaderText="Payment">
            <ItemTemplate>
                <%# Eval("PaymentStatus") %>
            </ItemTemplate>
        </asp:TemplateField>
        <asp:TemplateField HeaderText="Actions">
            <ItemTemplate>
                <i class="fas fa-eye action-icon" title="View Details" 
                   onclick='showOrderDetails(<%# Eval("OrderID") %>, "<%# Eval("CustomerName").ToString().Replace("\"", "\\\"") %>")'></i>
                <asp:LinkButton ID="btnProcess" runat="server" CommandName="ProcessOrder" CommandArgument='<%# Eval("OrderID") %>'
                    ToolTip="Process Order" Visible='<%# Eval("OrderStatus").ToString() == "Pending" %>'>
                    <i class="fas fa-truck action-icon"></i>
                </asp:LinkButton>
                <asp:LinkButton ID="btnComplete" runat="server" CommandName="CompleteOrder" CommandArgument='<%# Eval("OrderID") %>'
                    ToolTip="Mark as Delivered" Visible='<%# Eval("OrderStatus").ToString() == "Out for Delivery" %>'>
                    <i class="fas fa-check action-icon"></i>
                </asp:LinkButton>
                <asp:LinkButton ID="btnCancel" runat="server" CommandName="CancelOrder" CommandArgument='<%# Eval("OrderID") %>'
                    ToolTip="Cancel Order" Visible='<%# Eval("OrderStatus").ToString() == "Pending" %>'
                    OnClientClick="return confirmCancel();">
                    <i class="fas fa-times action-icon"></i>
                </asp:LinkButton>
            </ItemTemplate>
        </asp:TemplateField>
    </Columns>
    <EmptyDataTemplate>
        <div style="text-align: center; padding: 20px;">
            No orders found matching your criteria.
        </div>
    </EmptyDataTemplate>
</asp:GridView>
                
                <div class="pagination">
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
        
        <!-- Order Details Modal -->
        <div id="orderDetailsModal" class="modal">
            <div class="modal-content">
                <span class="modal-close" onclick="closeModal()">&times;</span>
                <h3 class="modal-title">Order Details - #<span id="modalOrderId"></span></h3>
                <h4 id="modalCustomerName" style="margin-top: 5px;"></h4>
                
                <div class="order-details">
                    <div class="row">
                        <div class="col">
                            <strong>Order Date:</strong> <span id="modalOrderDate"></span>
                        </div>
                        <div class="col">
                            <strong>Status:</strong> <span id="modalOrderStatus"></span>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col">
                            <strong>Payment Status:</strong> <span id="modalPaymentStatus"></span>
                        </div>
                        <div class="col">
                            <strong>Total Amount:</strong> <span id="modalTotalAmount"></span>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col">
                            <strong>Delivery Address:</strong> <span id="modalDeliveryAddress"></span>
                        </div>
                    </div>
                </div>
                
                <div class="order-items">
                    <h5>Order Items</h5>
                    <table>
                        <thead>
                            <tr>
                                <th>Product</th>
                                <th>Price</th>
                                <th>Quantity</th>
                                <th>Subtotal</th>
                            </tr>
                        </thead>
                        <tbody id="modalOrderItems">
                            <!-- Items will be populated by JavaScript -->
                        </tbody>
                    </table>
                </div>
                
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" onclick="closeModal()">Close</button>
                </div>
            </div>
        </div>
    </form>

    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <script>
        // Show order details modal
        function showOrderDetails(orderId, customerName) {
            console.log('Fetching details for order:', orderId);

            PageMethods.GetOrderDetails(orderId,
                function (response) {
                    console.log('Response received:', response);
                    const order = JSON.parse(response);

                    // Populate modal
                    document.getElementById('modalOrderId').textContent = orderId;
                    document.getElementById('modalCustomerName').textContent = customerName;
                    document.getElementById('modalOrderDate').textContent = new Date(order.OrderDate).toLocaleString();
                    document.getElementById('modalOrderStatus').textContent = order.OrderStatus;
                    document.getElementById('modalPaymentStatus').textContent = order.PaymentStatus;
                    document.getElementById('modalTotalAmount').textContent = '$' + parseFloat(order.TotalAmount).toFixed(2);
                    document.getElementById('modalDeliveryAddress').textContent = order.DeliveryAddress;

                    // Populate order items
                    const itemsContainer = document.getElementById('modalOrderItems');
                    itemsContainer.innerHTML = '';

                    order.OrderItems.forEach(item => {
                        const row = document.createElement('tr');
                        row.innerHTML = `
                            <td>${item.ProductName}</td>
                            <td>$${parseFloat(item.UnitPrice).toFixed(2)}</td>
                            <td>${item.Quantity}</td>
                            <td>$${(parseFloat(item.UnitPrice) * parseInt(item.Quantity)).toFixed(2)}</td>
                        `;
                        itemsContainer.appendChild(row);
                    });

                    // Show modal
                    document.getElementById('orderDetailsModal').style.display = 'block';
                },
                function (error) {
                    console.error('Error:', error);
                    Swal.fire('Error', 'Could not load order details', 'error');
                }
            );
        }

        // Close modal
        function closeModal() {
            document.getElementById('orderDetailsModal').style.display = 'none';
        }

        // Confirm order cancellation
        function confirmCancel() {
            return Swal.fire({
                title: 'Cancel Order?',
                text: "Are you sure you want to cancel this order?",
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#dc3545',
                cancelButtonColor: '#6c757d',
                confirmButtonText: 'Yes, cancel it!'
            }).then((result) => {
                return result.isConfirmed;
            });
        }

        // Close modal when clicking outside
        window.onclick = function (event) {
            var modal = document.getElementById('orderDetailsModal');
            if (event.target == modal) {
                closeModal();
            }
        }
    </script>
</body>
</html>