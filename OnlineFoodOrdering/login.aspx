<%@ Page Title="" Language="C#" MasterPageFile="~/layout.Master" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="OnlineFoodOrdering.login" %>
<asp:Content ID="Content1" ContentPlaceHolderID="titleContent" runat="server">
    Login | FoodExpress
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
    <link href="./css/login.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="login-container">
        <div class="login-header">
            <i class="fas fa-utensils"></i>
            <h2>Welcome Back!</h2>
        </div>
        
        <asp:Label ID="lblMessage" runat="server" CssClass="error-message" Visible="false"></asp:Label>
        
        <div class="form-group">
             <asp:TextBox ID="txtEmail" runat="server" CssClass="form-input" 
                placeholder="Phone or Email" autocomplete="email"></asp:TextBox>
            <i class="fas fa-user input-icon"></i>
            <!-- Required validator for email -->
            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" 
                ControlToValidate="txtEmail" ErrorMessage="Email is required"
                CssClass="validation-error" Display="Dynamic" SetFocusOnError="true">
            </asp:RequiredFieldValidator>
        </div>
        
        <div class="form-group">
            <asp:TextBox ID="txtPassword" runat="server" CssClass="form-input" 
                TextMode="Password" placeholder="Password" autocomplete="current-password"></asp:TextBox>
            <i class="fas fa-lock input-icon"></i>
            <!-- Required validator for password -->
            <asp:RequiredFieldValidator ID="rfvPassword" runat="server" 
                ControlToValidate="txtPassword" ErrorMessage="Password is required"
                CssClass="validation-error" Display="Dynamic" SetFocusOnError="true">
            </asp:RequiredFieldValidator>
        </div>
        
        <asp:Button ID="btnLogin" runat="server" Text="Sign In" CssClass="login-btn" OnClick="btnLogin_Click" />
        
        <div class="login-footer">
            <a href="Signup.aspx" class="footer-link">Create Account</a>
            <span>•</span>
            <a href="ForgotPassword.aspx" class="footer-link">Forgot Password?</a>
        </div>
    </div>
</asp:Content>