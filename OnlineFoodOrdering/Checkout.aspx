<%@ Page Title="Checkout" Language="C#" MasterPageFile="~/layout.Master" AutoEventWireup="true" CodeBehind="Checkout.aspx.cs" Inherits="OnlineFoodOrdering.Checkout" %>

<asp:Content ID="Content1" ContentPlaceHolderID="titleContent" runat="server">
    Checkout - Complete Your Order
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet" />
    <style>
        :root {
            --primary: #690B22;
            --primary-light: #FFA040;
            --secondary: #E07A5F;
            --accent: #690B22;
            --dark: #2D3436;
            --light: #f8f9fa;
        }
        
        .checkout-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
            display: grid;
            grid-template-columns: 1fr;
            gap: 30px;
        }
        
        @media (min-width: 992px) {
            .checkout-container {
                grid-template-columns: 2fr 1fr;
            }
        }
        
        .checkout-header {
            text-align: center;
            margin-bottom: 30px;
            grid-column: 1 / -1;
        }
        
        .checkout-section {
            background: white;
            border-radius: 8px;
            padding: 25px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            margin-bottom: 20px;
        }
        
        .section-title {
            color: var(--primary);
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 1px solid #eee;
        }
        
        .form-group {
            margin-bottom: 15px;
        }
        
        .form-label {
            display: block;
            margin-bottom: 5px;
            font-weight: 500;
        }
        
        .form-control {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 1em;
        }
        
        .form-control:focus {
            border-color: var(--primary);
            outline: none;
            box-shadow: 0 0 0 3px rgba(105, 11, 34, 0.1);
        }
        
        .address-options {
            margin-bottom: 20px;
        }
        
        .address-option {
            display: flex;
            align-items: center;
            margin-bottom: 10px;
        }
        
        .address-option input {
            margin-right: 10px;
        }
        
        .order-summary-item {
            display: flex;
            justify-content: space-between;
            margin-bottom: 10px;
            padding-bottom: 10px;
            border-bottom: 1px solid #eee;
        }
        
        .order-summary-total {
            font-weight: bold;
            font-size: 1.2em;
            margin-top: 15px;
        }
        
        .btn-primary {
            background-color: var(--primary);
            color: white;
            border: none;
            padding: 12px 20px;
            border-radius: 4px;
            font-weight: 600;
            font-size: 1em;
            cursor: pointer;
            width: 100%;
            transition: all 0.3s;
        }
        
        .btn-primary:hover {
            background-color: var(--primary-light);
        }
        
        .cart-item {
            display: flex;
            margin-bottom: 15px;
        }
        
        .cart-item-image {
            width: 60px;
            height: 60px;
            margin-right: 15px;
        }
        
        .cart-item-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            border-radius: 4px;
        }
        
        .cart-item-details {
            flex-grow: 1;
        }
        
        .cart-item-name {
            font-weight: 500;
            margin-bottom: 5px;
        }
        
        .cart-item-price {
            color: var(--primary);
            font-weight: bold;
        }
        
        .validation-error {
            color: #d32f2f;
            font-size: 0.9em;
            margin-top: 5px;
        }
        
        /* Modal styles */
        .modal-content {
            border-radius: 8px;
            border: none;
        }
        
        .modal-header {
            background-color: var(--primary);
            color: white;
            border-radius: 8px 8px 0 0;
        }
        
        .modal-body {
            padding: 20px;
        }
        
        .payment-option {
            margin-bottom: 15px;
            padding: 15px;
            border: 1px solid #ddd;
            border-radius: 4px;
            cursor: pointer;
            transition: all 0.3s;
        }
        
        .payment-option:hover {
            border-color: var(--primary);
        }
        
        .payment-option.selected {
            border-color: var(--primary);
            background-color: rgba(105, 11, 34, 0.05);
        }
        
        .payment-icon {
            font-size: 1.5em;
            margin-right: 10px;
            color: var(--primary);
        }
        
        .card-details {
            margin-top: 20px;
            padding: 15px;
            background-color: #f9f9f9;
            border-radius: 4px;
        }
        
        .order-confirmation {
            text-align: center;
            padding: 20px;
        }
        
        .order-confirmation i {
            font-size: 4em;
            color: var(--primary);
            margin-bottom: 20px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <asp:HiddenField ID="hfOrderTotal" runat="server" />
    
    <div class="checkout-container">
        <div class="checkout-header">
            <h1>Complete Your Order</h1>
            <p>Review your information before placing your order</p>
        </div>
        
        <div class="checkout-main">
            <asp:Panel ID="pnlDeliveryInfo" runat="server" CssClass="checkout-section">
                <h2 class="section-title">Delivery Information</h2>
                
                <div class="address-options">
                    <div class="address-option">
                        <asp:RadioButton ID="rbSavedAddress" runat="server" GroupName="AddressOption" 
                            AutoPostBack="true" OnCheckedChanged="AddressOption_Changed" />
                        <asp:Label ID="lblSavedAddress" runat="server" Text="Use my saved address" AssociatedControlID="rbSavedAddress"></asp:Label>
                    </div>
                    <div class="address-option">
                        <asp:RadioButton ID="rbNewAddress" runat="server" GroupName="AddressOption" 
                            AutoPostBack="true" OnCheckedChanged="AddressOption_Changed" />
                        <asp:Label ID="lblNewAddress" runat="server" Text="Use a different address" AssociatedControlID="rbNewAddress"></asp:Label>
                    </div>
                </div>
                
                <asp:Panel ID="pnlSavedAddress" runat="server">
                    <div class="form-group">
                        <asp:Label ID="lblSavedAddressText" runat="server" CssClass="form-label"></asp:Label>
                    </div>
                </asp:Panel>
                
                <asp:Panel ID="pnlNewAddress" runat="server" Visible="false">
                    <div class="form-group">
                        <asp:Label ID="lblFullName" runat="server" Text="Full Name" CssClass="form-label"></asp:Label>
                        <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvFullName" runat="server" ControlToValidate="txtFullName" validationGroup="address"
                            ErrorMessage="Full name is required" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>
                    
                    <div class="form-group">
                        <asp:Label ID="lblAddress" runat="server" Text="Address" CssClass="form-label"></asp:Label>
                        <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvAddress" runat="server" ControlToValidate="txtAddress" validationGroup="address"
                            ErrorMessage="Address is required" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>
                    
                    <div class="form-group">
                        <asp:Label ID="lblPhone" runat="server" Text="Phone Number" CssClass="form-label"></asp:Label>
                        <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvPhone" runat="server" ControlToValidate="txtPhone" validationGroup="address"
                            ErrorMessage="Phone number is required" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>
                </asp:Panel>
            </asp:Panel>
        </div>
        
        <div class="checkout-sidebar">
            <div class="checkout-section">
                <h2 class="section-title">Order Summary</h2>
                
                <asp:Repeater ID="rptOrderItems" runat="server">
                    <ItemTemplate>
                        <div class="cart-item">
                            <div class="cart-item-image">
                                <img src='<%# Eval("ImageUrl") %>' class="product-image"
     onerror="this.onerror=null; this.src='/images/default.jpg';" />
                            </div>
                            <div class="cart-item-details">
                                <div class="cart-item-name"><%# Eval("ProductName") %></div>
                                <div class="cart-item-price">$<%# Eval("Price", "{0:n2}") %> × <%# Eval("Quantity") %></div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
                
                <div class="order-summary-item">
                    <span>Subtotal:</span>
                    <span id="lblSubtotal" runat="server">$0.00</span>
                </div>
                <div class="order-summary-item">
                    <span>Delivery Fee:</span>
                    <span id="lblDeliveryFee" runat="server">$2.99</span>
                </div>
                <div class="order-summary-item order-summary-total">
                    <span>Total:</span>
                    <span id="lblTotal" runat="server">$0.00</span>
                </div>
                
                <asp:Button ID="btnPlaceOrder" runat="server" Text="Place Order" validationGroup="placeOrder"
                    CssClass="btn-primary" OnClick="btnPlaceOrder_Click"/>
            </div>
        </div>
    </div>
    
    <!-- Payment Modal -->
    <div class="modal fade" id="paymentModal" tabindex="-1" role="dialog" aria-labelledby="paymentModalLabel" aria-hidden="true">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="paymentModalLabel">Complete Your Payment</h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body">
                    <div class="form-group">
                        <label class="form-label">Email Address for Confirmation</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="your@email.com"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ValidationGroup="payment"
                            ErrorMessage="Email is required" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail" ValidationGroup="payment"
                            ErrorMessage="Please enter a valid email address" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                            CssClass="validation-error" Display="Dynamic"></asp:RegularExpressionValidator>
                    </div>
                    
                    <h5>Select Payment Method</h5>
                    
                    <div class="payment-option" onclick="selectPaymentMethod('online')">
                        <div style="display: flex; align-items: center;">
                            <i class="fas fa-credit-card payment-icon"></i>
                            <div>
                                <h6>Online Payment</h6>
                                <p>Pay securely with your credit/debit card</p>
                            </div>
                            <div style="margin-left: auto;">
                                <asp:RadioButton ID="rbOnlinePayment" runat="server" GroupName="PaymentMethod" Checked="true" />
                            </div>
                        </div>
                        
                        <div id="onlinePaymentDetails" class="card-details">
                            <div class="form-group">
                                <label class="form-label">Card Number</label>
                                <asp:TextBox ID="txtCardNumber" runat="server" CssClass="form-control" placeholder="1234 5678 9012 3456"></asp:TextBox>
                            </div>
                            
                            <div class="form-group">
                                <label class="form-label">Name on Card</label>
                                <asp:TextBox ID="txtCardName" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>
                            
                            <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 15px;">
                                <div class="form-group">
                                    <label class="form-label">Expiry Date</label>
                                    <asp:TextBox ID="txtExpiryDate" runat="server" CssClass="form-control" placeholder="MM/YY"></asp:TextBox>
                                </div>
                                
                                <div class="form-group">
                                    <label class="form-label">CVV</label>
                                    <asp:TextBox ID="txtCVV" runat="server" CssClass="form-control" placeholder="123"></asp:TextBox>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <div class="payment-option" onclick="selectPaymentMethod('cash')">
                        <div style="display: flex; align-items: center;">
                            <i class="fas fa-money-bill-wave payment-icon"></i>
                            <div>
                                <h6>Cash on Delivery</h6>
                                <p>Pay when you receive your order</p>
                            </div>
                            <div style="margin-left: auto;">
                                <asp:RadioButton ID="rbCashOnDelivery" runat="server" GroupName="PaymentMethod" />
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Cancel</button>
                    <asp:Button ID="btnProcessPayment" runat="server" Text="Pay Now" CssClass="btn btn-primary" OnClick="btnProcessPayment_Click" ValidationGroup="payment" />
                </div>
            </div>
        </div>
    </div>
    
    <!-- Confirmation Modal -->
    <div class="modal fade" id="confirmationModal" tabindex="-1" role="dialog" aria-labelledby="confirmationModalLabel" aria-hidden="true">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-body order-confirmation">
                    <i class="fas fa-check-circle"></i>
                    <h3>Order Placed Successfully!</h3>
                    <p>Your order has been received and is being processed.</p>
                    <p>A confirmation email has been sent to <strong><asp:Literal ID="litConfirmationEmail" runat="server"></asp:Literal></strong></p>
                    <p>Order ID: <strong><asp:Literal ID="litOrderId" runat="server"></asp:Literal></strong></p>
                </div>
                <div class="modal-footer" style="justify-content: center;">
                    <asp:Button ID="btnConfirmOrder" runat="server" Text="Continue" CssClass="btn btn-primary" OnClick="btnConfirmOrder_Click" />
                </div>
            </div>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="scripts" runat="server">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function validateBeforePayment() {
            var isValid = Page_ClientValidate();
            if (!isValid) {
                return false;
            }
            return true;
        }

        function selectPaymentMethod(type) {
            if (type === 'online') {
                document.getElementById('<%= rbOnlinePayment.ClientID %>').checked = true;
                document.getElementById('onlinePaymentDetails').style.display = 'block';
                document.querySelectorAll('.payment-option')[0].classList.add('selected');
                document.querySelectorAll('.payment-option')[1].classList.remove('selected');
            } else {
                document.getElementById('<%= rbCashOnDelivery.ClientID %>').checked = true;
                document.getElementById('onlinePaymentDetails').style.display = 'none';
                document.querySelectorAll('.payment-option')[1].classList.add('selected');
                document.querySelectorAll('.payment-option')[0].classList.remove('selected');
            }
        }
        
        // Format card number input
        document.getElementById('<%= txtCardNumber.ClientID %>')?.addEventListener('input', function(e) {
            this.value = this.value.replace(/\s/g, '').replace(/(\d{4})/g, '$1 ').trim();
        });
        
        // Format expiry date input
        document.getElementById('<%= txtExpiryDate.ClientID %>')?.addEventListener('input', function (e) {
            this.value = this.value.replace(/\D/g, '').replace(/(\d{2})(\d{0,2})/, '$1/$2');
        });

        // Initialize payment method selection
        document.addEventListener('DOMContentLoaded', function () {
            selectPaymentMethod('online');
        });
    </script>
</asp:Content>