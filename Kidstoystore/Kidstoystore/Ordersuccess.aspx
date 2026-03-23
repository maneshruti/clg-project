<%@ Page Title="OrderSuccess" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Ordersuccess.aspx.cs" Inherits="Kidstoystore.Ordersuccess" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
<style>

/* ===== Page Background ===== */
.success-container {
    background: linear-gradient(135deg, #F3E8FF, #EADCF8);
    min-height: 650px;
    display: flex;
    justify-content: center;
    align-items: center;
    font-family: "Segoe UI", sans-serif;
}

/* ===== Card Box ===== */
.success-card {
    background: #ffffff;
    width: 600px;
    padding: 50px 40px;
    border-radius: 20px;
    text-align: center;
    box-shadow: 0 15px 35px rgba(150, 120, 200, 0.25);
}

/* ===== Success Circle ===== */
.success-icon {
    width: 90px;
    height: 90px;
    background: linear-gradient(135deg, #B57EDC, #7A4EAB);
    border-radius: 50%;
    margin: 0 auto 25px auto;
    display: flex;
    justify-content: center;
    align-items: center;
    font-size: 40px;
    color: white;
}

/* ===== Heading ===== */
.success-card h2 {
    color: #7A4EAB;
    margin-bottom: 10px;
}

/* ===== Text ===== */
.success-card p {
    color: #777;
    margin-bottom: 30px;
}

/* ===== Buttons */
.btn-light {
    background: #FAF5FF;
    border: 1px solid #D8C4F3;
    padding: 10px 25px;
    border-radius: 25px;
    margin-right: 10px;
    cursor: pointer;
    color: #7A4EAB;
}

.btn-light:hover {
    background: #EADCF8;
}

.btn-primary-purple {
    background: linear-gradient(135deg, #B57EDC, #7A4EAB);
    border: none;
    padding: 10px 30px;
    border-radius: 25px;
    color: white;
    cursor: pointer;
}

.btn-primary-purple:hover {
    transform: scale(1.05);
}

</style>
</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

<div class="success-container">
    <div class="success-card">

        <div class="success-icon">✓</div>

        <h2>Thank You for Ordering!</h2>

        <p>
            Your order has been placed successfully.
            We will contact you soon with delivery details.
        </p>

        <asp:Button ID="btnViewOrder" runat="server"
            Text="View Order"
            CssClass="btn-light"
            OnClick="btnViewOrder_Click" />

        <asp:Button ID="btnContinue" runat="server"
            Text="Continue Shopping"
            CssClass="btn-primary-purple"
            OnClick="btnContinue_Click" />

    </div>
</div>

</asp:Content>