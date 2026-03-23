<%@ Page Title="Log In" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Kidstoystore.Account.Login" %>

<asp:Content ID="HeaderContent" runat="server" ContentPlaceHolderID="HeadContent">
<style>
    body {
        margin: 0;
        font-family: 'Segoe UI', sans-serif;
        background: linear-gradient(135deg, #EDE7F6, #D1C4E9);
    }

    .login-wrapper {
        display: flex;
        justify-content: center;
        align-items: center;
        height: 85vh;
    }

    .login-card {
        background: #ffffff;
        width: 420px;
        padding: 45px;
        border-radius: 20px;
        box-shadow: 0px 15px 40px rgba(123, 97, 255, 0.25);
    }

    .login-card h2 {
        text-align: center;
        color: #6A4BA3;
        font-size: 30px;
        margin-bottom: 30px;
    }

    .form-group {
        margin-bottom: 25px;
    }

    .form-control {
        width: 100%;
        border: none;
        border-bottom: 2px solid #B39DDB;
        padding: 8px 5px;
        font-size: 15px;
        outline: none;
        background: transparent;
    }

    .form-control:focus {
        border-bottom: 2px solid #6A4BA3;
    }

    .options {
        display: flex;
        justify-content: space-between;
        font-size: 14px;
        margin-top: 10px;
    }

    .btn-login {
        width: 100%;
        padding: 12px;
        margin-top: 25px;
        background-color: #6A4BA3;
        color: white;
        border: none;
        border-radius: 25px;
        font-size: 16px;
        cursor: pointer;
    }

    .register-link {
        text-align: center;
        margin-top: 20px;
    }
</style>
</asp:Content>

<asp:Content ID="BodyContent" runat="server" ContentPlaceHolderID="MainContent">

<div class="login-wrapper">
    <div class="login-card">

        <h2>LOGIN</h2>

        <asp:Login ID="LoginUser" runat="server" 
            OnAuthenticate="LoginUser_Authenticate"
            RenderOuterTable="false">

            <LayoutTemplate>

                <!-- Username -->
                <div class="form-group">
                    <asp:TextBox ID="UserName" runat="server"
                        CssClass="form-control"
                        placeholder="Email or Username"></asp:TextBox>
                </div>

                <!-- Password -->
                <div class="form-group">
                    <asp:TextBox ID="Password" runat="server"
                        CssClass="form-control"
                        TextMode="Password"
                        placeholder="Password"></asp:TextBox>
                </div>

                <!-- Remember -->
                <div class="options">
                    <asp:CheckBox ID="RememberMe" runat="server" />
                    Remember me
                </div>

                <!-- Button -->
                <asp:Button ID="LoginButton" runat="server"
                    CommandName="Login"
                    Text="Login"
                    CssClass="btn-login" />

            </LayoutTemplate>

        </asp:Login>

        <!-- Register -->
        <div class="register-link">
            Don’t have an account?
            <asp:HyperLink ID="RegisterHyperLink" runat="server"
                NavigateUrl="~/Account/Register.aspx">
                Register
            </asp:HyperLink>
        </div>

    </div>
</div>

</asp:Content>