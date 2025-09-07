<%@ Page Title="Your Cart" Language="C#" MasterPageFile="~/layout.Master" AutoEventWireup="true" CodeBehind="Cart.aspx.cs" Inherits="OnlineFoodOrdering.Cart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="titleContent" runat="server">
    Your Shopping Cart
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
    <style>
        :root {
            --primary: #690B22;
            --primary-light: #FFA040;
            --secondary: #E07A5F;
            --accent: #690B22;
            --dark: #2D3436;
            --light: #f8f9fa;
        }
        
        .cart-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }
        
        .cart-header {
            text-align: center;
            margin-bottom: 30px;
        }
        
        .cart-items {
            margin-bottom: 30px;
        }
        
        .cart-item {
            display: flex;
            border: 1px solid #e0e0e0;
            border-radius: 8px;
            padding: 15px;
            margin-bottom: 15px;
            background: white;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }
        
        .item-image {
            width: 120px;
            height: 120px;
            margin-right: 20px;
        }
        
        .item-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            border-radius: 5px;
        }
        
        .item-details {
            flex-grow: 1;
        }
        
        .item-name {
            font-weight: 600;
            font-size: 1.2em;
            margin-bottom: 5px;
            color: var(--dark);
        }
        
        .item-price {
            color: var(--primary);
            font-weight: bold;
            margin-bottom: 10px;
        }
        
        .quantity-controls {
            display: flex;
            align-items: center;
            margin-bottom: 10px;
        }
        
        .quantity-btn {
            width: 30px;
            height: 30px;
            border: 1px solid #ddd;
            background: #f8f9fa;
            cursor: pointer;
            font-size: 1.1em;
        }
        
        .quantity-input {
            width: 50px;
            height: 30px;
            text-align: center;
            margin: 0 5px;
            border: 1px solid #ddd;
        }
        
        .remove-btn {
            color: #d32f2f;
            background: none;
            border: none;
            cursor: pointer;
            font-size: 0.9em;
        }
        
        .cart-summary {
            background: white;
            border: 1px solid #e0e0e0;
            border-radius: 8px;
            padding: 20px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }
        
        .summary-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 10px;
        }
        
        .summary-total {
            font-weight: bold;
            font-size: 1.2em;
            border-top: 1px solid #e0e0e0;
            padding-top: 10px;
            margin-top: 10px;
        }
        
        .checkout-btn {
            width: 100%;
            padding: 12px;
            background-color: var(--primary);
            color: white;
            border: none;
            border-radius: 5px;
            font-weight: 600;
            font-size: 1em;
            cursor: pointer;
            margin-top: 20px;
            transition: all 0.3s;
        }
        
        .checkout-btn:hover {
            background-color: var(--primary-light);
        }
        
        .empty-cart {
            text-align: center;
            padding: 50px;
        }
        
        .empty-cart-icon {
            font-size: 5em;
            color: #e0e0e0;
            margin-bottom: 20px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    
    <div class="cart-container">
        <div class="cart-header">
            <h1>Your Shopping Cart</h1>
            <p>Review your items before checkout</p>
        </div>
        
        <asp:UpdatePanel ID="UpdatePanel1" runat="server" UpdateMode="Conditional">
            <ContentTemplate>
                <asp:Panel ID="pnlCartItems" runat="server" CssClass="cart-items">
                    <asp:Repeater ID="rptCartItems" runat="server" OnItemCommand="rptCartItems_ItemCommand">
                        <ItemTemplate>
                            <div class="cart-item">
                                <div class="item-image">
                                    <img src='<%# Eval("ImageUrl") != null && Eval("ImageUrl").ToString() != "" ? Eval("ImageUrl") : "/images/default.png" %>' 
                                         onerror="this.onerror=null; this.src='/images/default.jpg';" />
                                </div>
                                <div class="item-details">
                                    <div class="item-name"><%# Eval("ProductName") %></div>
                                    <div class="item-price">$<%# Eval("Price", "{0:n2}") %></div>
                                    
                                    <div class="quantity-controls">
                                        <asp:Button ID="btnDecrease" runat="server" 
                                            CommandName="Decrease" 
                                            CommandArgument='<%# Eval("ProductID") %>'
                                            Text="-" 
                                            CssClass="quantity-btn" />
                                        
                                        <asp:TextBox ID="txtQuantity" runat="server" 
                                            Text='<%# Eval("Quantity") %>' 
                                            CssClass="quantity-input" 
                                            Enabled="false" />
                                        
                                        <asp:Button ID="btnIncrease" runat="server" 
                                            CommandName="Increase" 
                                            CommandArgument='<%# Eval("ProductID") %>'
                                            Text="+" 
                                            CssClass="quantity-btn" />
                                    </div>
                                    
                                    <asp:Button ID="btnRemove" runat="server" 
                                        CommandName="Remove" 
                                        CommandArgument='<%# Eval("ProductID") %>'
                                        Text="Remove" 
                                        CssClass="remove-btn" />
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </asp:Panel>
                
                <asp:Panel ID="pnlEmptyCart" runat="server" CssClass="empty-cart" Visible="false">
                    <div class="empty-cart-icon">
                        <i class="fas fa-shopping-cart"></i>
                    </div>
                    <h3>Your cart is empty</h3>
                    <p>Looks like you haven't added any items to your cart yet.</p>
                    <asp:HyperLink ID="lnkContinueShopping" runat="server" 
                        NavigateUrl="~/Menu.aspx" 
                        CssClass="btn btn-primary">
                        Continue Shopping
                    </asp:HyperLink>
                </asp:Panel>
                
                <asp:Panel ID="pnlCartSummary" runat="server" CssClass="cart-summary" Visible="false">
                    <div class="summary-row">
                        <span>Subtotal:</span>
                        <span id="lblSubtotal" runat="server">$0.00</span>
                    </div>
                    <div class="summary-row">
                        <span>Delivery Fee:</span>
                        <span id="lblDeliveryFee" runat="server">$2.99</span>
                    </div>
                    <div class="summary-row summary-total">
                        <span>Total:</span>
                        <span id="lblTotal" runat="server">$0.00</span>
                    </div>
                    
                    <asp:Button ID="btnCheckout" runat="server" 
                        Text="Proceed to Checkout" 
                        CssClass="checkout-btn" 
                        OnClick="btnCheckout_Click" />
                </asp:Panel>
            </ContentTemplate>
        </asp:UpdatePanel>
    </div>
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="scripts" runat="server">
    <script src="https://kit.fontawesome.com/a076d05399.js" crossorigin="anonymous"></script>
    <script>
        function updateCartItemQuantity(productId, newQuantity) {
            // You can add client-side quantity validation here if needed
            __doPostBack('UpdateQuantity', productId + '|' + newQuantity);
        }
    </script>
</asp:Content>