<%@ Page Title="" Language="C#" MasterPageFile="~/layout.Master" AutoEventWireup="true" CodeBehind="Signup.aspx.cs" Inherits="OnlineFoodOedering.Signup" %>
<asp:Content ID="Content1" ContentPlaceHolderID="titleContent" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
        <title>Sign Up | FoodExpress</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet" />
    <link href="./css/signup.css" rel="stylesheet" />
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" runat="server" class="signup-body">
    <div class="signup-container">
            <div class="signup-header">
                <i class="fas fa-user-plus"></i>
                <h2>Create Your Account</h2>
            </div>
            
            <asp:Label ID="lblMessage" runat="server" CssClass="error-message" Visible="false"></asp:Label>
            
            <div class="form-group">
                <asp:TextBox ID="txtFullName" runat="server" CssClass="form-input" placeholder="Full Name" required="required"></asp:TextBox>
                <i class="fas fa-user input-icon"></i>
            </div>
            
            <div class="form-group">
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-input" placeholder="Email" TextMode="Email" required="required"></asp:TextBox>
                <i class="fas fa-envelope input-icon"></i>
            </div>
            
            <div class="form-group">
                <asp:TextBox ID="txtPassword" runat="server" CssClass="form-input" placeholder="Password" TextMode="Password" required="required"></asp:TextBox>
                <i class="fas fa-lock input-icon"></i>
            </div>
            
            <div class="form-group">
                <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-input" placeholder="Confirm Password" TextMode="Password" required="required"></asp:TextBox>
                <i class="fas fa-lock input-icon"></i>
            </div>
            
            <div class="form-group">
                <asp:TextBox ID="txtPhoneNumber" runat="server" CssClass="form-input" placeholder="Phone Number (Optional)"></asp:TextBox>
                <i class="fas fa-phone input-icon"></i>
            </div>
            
            <div class="form-group">
                <asp:TextBox ID="txtAddress" runat="server" CssClass="form-input" placeholder="Address (Optional)" TextMode="MultiLine" Rows="3"></asp:TextBox>
                <i class="fas fa-map-marker-alt input-icon"></i>
            </div>
            
            <asp:Button ID="btnSignup" runat="server" Text="Sign Up" CssClass="signup-btn" OnClick="btnSignup_Click" />
            
            <div class="login-link">
                Already have an account? <a href="Login.aspx">Log in</a>
            </div>
        </div>

</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="scripts" runat="server">
    <script src="./js/signup.js"></script>
</asp:Content>
