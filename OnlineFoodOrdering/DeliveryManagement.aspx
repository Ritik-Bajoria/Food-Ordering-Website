<%@ Page Language="C#" AutoEventWireup="true" CodeFile="DeliveryManagement.aspx.cs" Inherits="OnlineFoodOrdering.DeliveryManagement" EnableEventValidation="false"%>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Delivery Management</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <style type="text/css">
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        margin: 0;
        padding: 20px;
        background-color: #f8f9fa;
    }
    .container {
        max-width: 1400px;
        margin: 0 auto;
        background-color: white;
        padding: 25px;
        border-radius: 8px;
        box-shadow: 0 2px 10px rgba(0,0,0,0.08);
    }
    h1 {
        color: #2c3e50;
        border-bottom: 1px solid #eaeaea;
        padding-bottom: 15px;
        margin-bottom: 25px;
        font-weight: 600;
    }
    .filter-section {
        background-color: #f8f9fa;
        padding: 20px;
        margin-bottom: 25px;
        border-radius: 6px;
        border: 1px solid #eaeaea;
    }
    .gridview {
        width: 100%;
        border-collapse: collapse;
        margin-top: 20px;
    }
    .gridview th {
        background-color: #3498db;
        color: white;
        padding: 12px 15px;
        text-align: left;
        font-weight: 500;
    }
    .gridview td {
        padding: 10px 15px;
        border-bottom: 1px solid #eaeaea;
        vertical-align: middle;
    }
    .gridview tr:nth-child(even) {
        background-color: #f8f9fa;
    }
    .gridview tr:hover {
        background-color: #f1f7fd;
    }
    .status-pending {
        color: #e67e22;
        font-weight: 600;
        background-color: #fef5e7;
        padding: 5px 10px;
        border-radius: 4px;
        display: inline-block;
    }
    .status-out {
        color: #2980b9;
        font-weight: 600;
        background-color: #eaf2f8;
        padding: 5px 10px;
        border-radius: 4px;
        display: inline-block;
    }
    .status-delivered {
        color: #27ae60;
        font-weight: 600;
        background-color: #e8f8f0;
        padding: 5px 10px;
        border-radius: 4px;
        display: inline-block;
    }
    .delivery-actions {
        display: flex;
        gap: 10px;
    }
    .action-icon {
        cursor: pointer;
        font-size: 16px;
        padding: 8px;
        border-radius: 4px;
        transition: all 0.2s;
    }
    .action-icon.edit {
        color: #3498db;
        background-color: #eaf2f8;
    }
    .action-icon.edit:hover {
        background-color: #d4e6f1;
    }
    .action-icon.assign {
        color: #e67e22;
        background-color: #fef5e7;
    }
    .action-icon.assign:hover {
        background-color: #fae5d3;
    }
    .action-icon.complete {
        color: #27ae60;
        background-color: #e8f8f0;
    }
    .action-icon.complete:hover {
        background-color: #d5f5e3;
    }
    .modal {
        display: none;
        position: fixed;
        z-index: 1000;
        left: 0;
        top: 0;
        width: 100%;
        height: 100%;
        overflow: auto;
        background-color: rgba(0,0,0,0.5);
    }
    .modal-content {
        background-color: white;
        margin: 10% auto;
        padding: 25px;
        border-radius: 8px;
        box-shadow: 0 4px 20px rgba(0,0,0,0.15);
        width: 450px;
        max-width: 90%;
        animation: modalopen 0.3s;
    }
    @keyframes modalopen {
        from {opacity: 0; transform: translateY(-20px);}
        to {opacity: 1; transform: translateY(0);}
    }
    .modal-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 20px;
        padding-bottom: 15px;
        border-bottom: 1px solid #eaeaea;
    }
    .modal-header h2 {
        margin: 0;
        color: #2c3e50;
        font-size: 22px;
    }
    .close {
        color: #7f8c8d;
        font-size: 24px;
        font-weight: bold;
        cursor: pointer;
    }
    .close:hover {
        color: #34495e;
    }
    .form-group {
        margin-bottom: 20px;
    }
    .form-group label {
        display: block;
        margin-bottom: 8px;
        font-weight: 500;
        color: #34495e;
    }
    .form-group input, 
    .form-group select,
    .form-group textarea {
        width: 100%;
        padding: 10px;
        border: 1px solid #ddd;
        border-radius: 4px;
        font-size: 14px;
        transition: border 0.3s;
    }
    .form-group input:focus, 
    .form-group select:focus {
        border-color: #3498db;
        outline: none;
    }
    .btn {
        padding: 10px 20px;
        border: none;
        border-radius: 4px;
        font-size: 14px;
        font-weight: 500;
        cursor: pointer;
        transition: all 0.2s;
    }
    .btn-primary {
        background-color: #3498db;
        color: white;
    }
    .btn-primary:hover {
        background-color: #2980b9;
    }
    .btn-secondary {
        background-color: #95a5a6;
        color: white;
    }
    .btn-secondary:hover {
        background-color: #7f8c8d;
    }
    .btn-success {
        background-color: #2ecc71;
        color: white;
    }
    .btn-success:hover {
        background-color: #27ae60;
    }
    .alert {
        padding: 12px 15px;
        border-radius: 4px;
        margin-bottom: 20px;
    }
    .alert-success {
        background-color: #d5f5e3;
        color: #27ae60;
        border: 1px solid #a3e4bf;
    }
    .alert-danger {
        background-color: #fadbd8;
        color: #e74c3c;
        border: 1px solid #f5b7b1;
    }
    .pager {
        margin-top: 20px;
        display: flex;
        justify-content: center;
    }
    .pager a {
        padding: 8px 12px;
        margin: 0 5px;
        border: 1px solid #ddd;
        border-radius: 4px;
        text-decoration: none;
        color: #3498db;
    }
    .pager a:hover {
        background-color: #f1f7fd;
    }
    .pager span {
        padding: 8px 12px;
        margin: 0 5px;
        background-color: #3498db;
        color: white;
        border-radius: 4px;
    }
</style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h1><i class="fas fa-truck"></i> Delivery Management</h1>
            
            <div class="filter-section">
                <h3><i class="fas fa-filter"></i> Filter Deliveries</h3>
                <div style="display: flex; gap: 15px; align-items: center; flex-wrap: wrap;">
                    <div style="min-width: 200px;">
                        <div class="form-group">
                            <label for="ddlStatus"><i class="fas fa-tag"></i> Status</label>
                            <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control">
                                <asp:ListItem Value="">All Statuses</asp:ListItem>
                                <asp:ListItem Value="Pending">Pending</asp:ListItem>
                                <asp:ListItem Value="Out for Delivery">Out for Delivery</asp:ListItem>
                                <asp:ListItem Value="Delivered">Delivered</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>
                    <div style="min-width: 200px;">
                        <div class="form-group">
                            <label for="txtDateFrom"><i class="fas fa-calendar-alt"></i> From Date</label>
                            <asp:TextBox ID="txtDateFrom" runat="server" TextMode="Date" CssClass="form-control"></asp:TextBox>
                        </div>
                    </div>
                    <div style="min-width: 200px;">
                        <div class="form-group">
                            <label for="txtDateTo"><i class="fas fa-calendar-alt"></i> To Date</label>
                            <asp:TextBox ID="txtDateTo" runat="server" TextMode="Date" CssClass="form-control"></asp:TextBox>
                        </div>
                    </div>
                    <div style="align-self: flex-end;">
                        <asp:Button ID="btnFilter" runat="server" Text="Apply Filters" CssClass="btn btn-primary" OnClick="btnFilter_Click" />
                        <asp:Button ID="btnReset" runat="server" Text="Reset" CssClass="btn btn-secondary" OnClick="btnReset_Click" />
                    </div>
                </div>
            </div>
            
            <asp:GridView ID="gvDeliveries" runat="server" AutoGenerateColumns="False" CssClass="gridview"
                DataKeyNames="DeliveryID" AllowPaging="True" PageSize="10"
                OnPageIndexChanging="gvDeliveries_PageIndexChanging" PagerStyle-CssClass="pager">
                <Columns>
                    <asp:BoundField DataField="DeliveryID" HeaderText="Delivery ID" />
                    <asp:BoundField DataField="OrderID" HeaderText="Order ID" />
                    <asp:BoundField DataField="CustomerName" HeaderText="Customer" />
                    <asp:BoundField DataField="DeliveryAddress" HeaderText="Delivery Address" />
                    <asp:TemplateField HeaderText="Delivery Status">
                        <ItemTemplate>
                            <span class='status-<%# Eval("DeliveryStatus").ToString().ToLower().Replace(" ", "-") %>'>
                                <i class='fas <%# GetStatusIcon(Eval("DeliveryStatus").ToString()) %>'></i>
                                <%# Eval("DeliveryStatus") %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="DeliveryPerson" HeaderText="Delivery Person" NullDisplayText="-" />
                    <asp:BoundField DataField="ContactNumber" HeaderText="Contact Number" NullDisplayText="-" />
                    <asp:BoundField DataField="DeliveryDate" HeaderText="Delivery Date" DataFormatString="{0:g}" NullDisplayText="-" />
                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <div class="delivery-actions">
                                <%# GetActionButtons(Eval("DeliveryID").ToString(), Eval("DeliveryStatus").ToString()) %>
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <EmptyDataTemplate>
                    <div style="text-align: center; padding: 20px; color: #7f8c8d;">
                        <i class="fas fa-box-open" style="font-size: 48px; margin-bottom: 15px;"></i>
                        <h3>No deliveries found</h3>
                        <p>There are currently no deliveries matching your criteria</p>
                    </div>
                </EmptyDataTemplate>
            </asp:GridView>
        </div>
        
        <!-- Update Status Modal -->
        <div id="statusModal" class="modal">
            <div class="modal-content">
                <div class="modal-header">
                    <h2><i class="fas fa-sync-alt"></i> Update Delivery Status</h2>
                    <span class="close" onclick="closeModal('statusModal')">&times;</span>
                </div>
                <div class="form-group">
                    <label>Current Status</label>
                    <div id="currentStatusDisplay" class="status-pending" style="padding: 8px;"></div>
                </div>
                <div class="form-group">
                    <label for="ddlNewStatus">New Status</label>
                    <select id="ddlNewStatus" class="form-control" onchange="toggleDeliveryDateField()">
                        <option value="Out for Delivery">Out for Delivery</option>
                        <option value="Delivered">Delivered</option>
                    </select>
                </div>
                <div class="form-group" id="deliveryDateGroup" style="display: none;">
                    <label for="txtDeliveryDate">Delivery Date/Time</label>
                    <input type="datetime-local" id="txtDeliveryDate" class="form-control" />
                </div>
                <input type="hidden" id="hdnDeliveryID" />
                <div style="text-align: right; margin-top: 25px;">
                    <button type="button" class="btn btn-secondary" onclick="closeModal('statusModal')">Cancel</button>
                    <button type="button" class="btn btn-success" onclick="updateDeliveryStatus()">Save Changes</button>
                </div>
            </div>
        </div>
        
        <!-- Assign Delivery Modal -->
        <div id="assignModal" class="modal">
            <div class="modal-content">
                <div class="modal-header">
                    <h2><i class="fas fa-user-tie"></i> Assign Delivery Person</h2>
                    <span class="close" onclick="closeModal('assignModal')">&times;</span>
                </div>
                <div class="form-group">
                    <label for="txtDeliveryPerson">Delivery Person Name</label>
                    <input type="text" id="txtDeliveryPerson" class="form-control" required />
                </div>
                <div class="form-group">
                    <label for="txtContactNumber">Contact Number</label>
                    <input type="text" id="txtContactNumber" class="form-control" required />
                </div>
                <input type="hidden" id="hdnAssignDeliveryID" />
                <div style="text-align: right; margin-top: 25px;">
                    <button type="button" class="btn btn-secondary" onclick="closeModal('assignModal')">Cancel</button>
                    <button type="button" class="btn btn-primary" onclick="assignDeliveryPerson()">Assign</button>
                </div>
            </div>
        </div>
    </form>
    
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script type="text/javascript">
        // Open modals
        function openStatusModal(deliveryId, currentStatus) {
            document.getElementById('hdnDeliveryID').value = deliveryId;
            document.getElementById('currentStatusDisplay').textContent = currentStatus;
            document.getElementById('currentStatusDisplay').className = 'status-' + currentStatus.toLowerCase().replace(' ', '-');
            
            // Reset form
            document.getElementById('ddlNewStatus').value = currentStatus === 'Pending' ? 'Out for Delivery' : 'Delivered';
            document.getElementById('deliveryDateGroup').style.display = 'none';
            document.getElementById('txtDeliveryDate').value = '';
            
            // Show modal
            document.getElementById('statusModal').style.display = 'block';
        }
        
        function openAssignModal(deliveryId) {
            document.getElementById('hdnAssignDeliveryID').value = deliveryId;
            document.getElementById('txtDeliveryPerson').value = '';
            document.getElementById('txtContactNumber').value = '';
            document.getElementById('assignModal').style.display = 'block';
        }
        
        // Close modals
        function closeModal(modalId) {
            document.getElementById(modalId).style.display = 'none';
        }
        
        // Toggle delivery date field based on status selection
        function toggleDeliveryDateField() {
            var status = document.getElementById('ddlNewStatus').value;
            document.getElementById('deliveryDateGroup').style.display = status === 'Delivered' ? 'block' : 'none';
        }
        
        // Update delivery status via AJAX
        function updateDeliveryStatus() {
            var deliveryId = document.getElementById('hdnDeliveryID').value;
            var newStatus = document.getElementById('ddlNewStatus').value;
            var deliveryDate = newStatus === 'Delivered' ? document.getElementById('txtDeliveryDate').value : '';
            
            // Show loading
            var saveBtn = document.querySelector('#statusModal .btn-success');
            var originalText = saveBtn.textContent;
            saveBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Processing...';
            saveBtn.disabled = true;
            
            // AJAX call to update status
            $.ajax({
                type: "POST",
                url: "DeliveryManagement.aspx/UpdateDeliveryStatus",
                data: JSON.stringify({
                    deliveryId: deliveryId,
                    newStatus: newStatus,
                    deliveryDate: deliveryDate
                }),
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    var result = response.d;
                    if (result.success) {
                        showAlert('success', result.message);
                        closeModal('statusModal');
                        // Refresh the grid
                        __doPostBack('<%= gvDeliveries.ClientID %>', '');
                    } else {
                        showAlert('error', result.message);
                        saveBtn.innerHTML = originalText;
                        saveBtn.disabled = false;
                    }
                },
                error: function (xhr, status, error) {
                    showAlert('error', 'An error occurred: ' + error);
                    saveBtn.innerHTML = originalText;
                    saveBtn.disabled = false;
                }
            });
        }
        
        // Assign delivery person via AJAX
        function assignDeliveryPerson() {
            var deliveryId = document.getElementById('hdnAssignDeliveryID').value;
            var deliveryPerson = document.getElementById('txtDeliveryPerson').value;
            var contactNumber = document.getElementById('txtContactNumber').value;
            
            if (!deliveryPerson || !contactNumber) {
                showAlert('error', 'Please fill in all required fields');
                return;
            }
            
            // Show loading
            var assignBtn = document.querySelector('#assignModal .btn-primary');
            var originalText = assignBtn.textContent;
            assignBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Assigning...';
            assignBtn.disabled = true;
            
            // AJAX call to assign delivery person
            $.ajax({
                type: "POST",
                url: "DeliveryManagement.aspx/AssignDeliveryPerson",
                data: JSON.stringify({
                    deliveryId: deliveryId,
                    deliveryPerson: deliveryPerson,
                    contactNumber: contactNumber
                }),
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    var result = response.d;
                    if (result.success) {
                        showAlert('success', result.message);
                        closeModal('assignModal');
                        // Refresh the grid
                        __doPostBack('<%= gvDeliveries.ClientID %>', '');
                    } else {
                        showAlert('error', result.message);
                        assignBtn.innerHTML = originalText;
                        assignBtn.disabled = false;
                    }
                },
                error: function (xhr, status, error) {
                    showAlert('error', 'An error occurred: ' + error);
                    assignBtn.innerHTML = originalText;
                    assignBtn.disabled = false;
                }
            });
        }

        // Show alert message
        function showAlert(type, message) {
            var alertDiv = document.createElement('div');
            alertDiv.className = 'alert alert-' + (type === 'success' ? 'success' : 'danger');
            alertDiv.innerHTML = message;

            var container = document.querySelector('.container');
            container.insertBefore(alertDiv, container.firstChild);

            // Auto-remove after 5 seconds
            setTimeout(function () {
                alertDiv.remove();
            }, 5000);
        }

        // Close modal when clicking outside
        window.onclick = function (event) {
            if (event.target.className === 'modal') {
                event.target.style.display = 'none';
            }
        }
    </script>
</body>
</html>