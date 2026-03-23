<%@ Page Title="Register" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    CodeBehind="Register.aspx.cs" Inherits="Kidstoystore.Account.Register" %>

<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">

<style>
    body {
        background: linear-gradient(135deg, #F3E8FF, #EADCF8);
    }

    .register-wrapper {
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 70px 0;
    }

    .register-card {
        background: #ffffff;
        width: 420px;
        padding: 40px;
        border-radius: 20px;
        box-shadow: 0px 10px 30px rgba(138, 95, 191, 0.25);
    }

    .register-card h2 {
        text-align: center;
        color: #8A5FBF;
        font-size: 32px;
        margin-bottom: 30px;
    }

    .form-group {
        margin-bottom: 20px;
    }

    .form-group label {
        font-weight: 600;
        color: #6A4BA3;
        display: block;
        margin-bottom: 5px;
    }

    .form-control {
        width: 100%;
        padding: 10px;
        border: none;
        border-bottom: 2px solid #B784DB;
        outline: none;
        font-size: 14px;
    }

    .form-control:focus {
        border-bottom: 2px solid #8A5FBF;
    }

    .terms {
        margin-top: 10px;
        font-size: 14px;
        color: #555;
    }

    .btn-register {
        width: 100%;
        padding: 12px;
        margin-top: 20px;
        background-color: #8A5FBF;
        color: white;
        border: none;
        border-radius: 30px;
        font-size: 16px;
        cursor: pointer;
        transition: 0.3s;
    }

    .btn-register:hover {
        background-color: #B784DB;
    }

    .login-link {
        text-align: center;
        margin-top: 20px;
        font-size: 14px;
    }

    .login-link a {
        color: #8A5FBF;
        font-weight: bold;
        text-decoration: none;
    }

    .error {
        color: red;
        font-size: 13px;
    }
</style>

</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

<div class="register-wrapper">
    <div class="register-card">

        <h2>REGISTERATION</h2>

        <div class="form-group">
            <label>Username</label>
            <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvUser" runat="server"
                ControlToValidate="txtUsername"
                CssClass="error"
                ErrorMessage="Username is required" />
        </div>

        <div class="form-group">
            <label>Email</label>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                ControlToValidate="txtEmail"
                CssClass="error"
                ErrorMessage="Email is required" />
        </div>

        <div class="form-group">
            <label>Password</label>
            <asp:TextBox ID="txtPassword" runat="server"
                TextMode="Password"
                CssClass="form-control"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvPassword" runat="server"
                ControlToValidate="txtPassword"
                CssClass="error"
                ErrorMessage="Password is required" />
        </div>

        <div class="form-group">
            <label>Confirm Password</label>
            <asp:TextBox ID="txtConfirmPassword" runat="server"
                TextMode="Password"
                CssClass="form-control"></asp:TextBox>

            <asp:CompareValidator ID="cvPassword" runat="server"
                ControlToCompare="txtPassword"
                ControlToValidate="txtConfirmPassword"
                CssClass="error"
                ErrorMessage="Passwords do not match" />
        </div>

        <div class="terms">
            <asp:CheckBox ID="chkTerms" runat="server" />
            I accept all terms & conditions
        </div>

        <asp:Button ID="btnRegister" runat="server"
            Text="Register Now"
            CssClass="btn-register"
            OnClick="btnRegister_Click" />

        <div class="login-link">
            Already have an account?
            <a href="Login.aspx">Login</a>
        </div>

    </div>
</div>

</asp:Content>                              