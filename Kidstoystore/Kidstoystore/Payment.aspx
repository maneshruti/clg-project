<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Payment.aspx.cs" Inherits="Kidstoystore.Payment" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
<style>

/* ===== Page Background ===== */
.payment-container {
    background: linear-gradient(135deg, #F3E8FF, #EADCF8);
    padding: 50px;
    min-height: 650px;
    font-family: "Segoe UI", sans-serif;
}

/* ===== Main Box ===== */
.payment-box {
    background: #ffffff;
    border-radius: 20px;
    box-shadow: 0 10px 30px rgba(150, 120, 200, 0.2);
    padding: 40px;
    max-width: 1000px;
    margin: auto;
    display: flex;
    justify-content: space-between;
}

/* ===== Left & Right Sections ===== */
.section {
    width: 48%;
}

/* ===== Section Title ===== */
.section h2 {
    color: #7A4EAB;
    margin-bottom: 20px;
}

/* ===== Input Fields ===== */
.input-box {
    width: 100%;
    padding: 12px;
    margin-bottom: 15px;
    border-radius: 10px;
    border: 1px solid #D8C4F3;
    background-color: #FAF5FF;
    font-size: 14px;
}

.input-box:focus {
    outline: none;
    border-color: #B57EDC;
    box-shadow: 0 0 5px #E0C3FC;
}

/* ===== Card Box Style ===== */
.card-preview {
    background: linear-gradient(135deg, #C8A2C8, #B57EDC);
    border-radius: 15px;
    padding: 20px;
    color: white;
    margin-bottom: 20px;
    height: 150px;
}

.card-preview h3 {
    margin-top: 40px;
    letter-spacing: 2px;
}

/* ===== Pay Button ===== */
.pay-btn {
    background: linear-gradient(135deg, #B57EDC, #7A4EAB);
    border: none;
    padding: 12px 30px;
    border-radius: 25px;
    color: white;
    font-size: 16px;
    cursor: pointer;
    transition: 0.3s;
}

.pay-btn:hover {
    background: linear-gradient(135deg, #7A4EAB, #B57EDC);
    transform: scale(1.05);
}

</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
  <div class="payment-container">

    <div class="payment-box">

        <!-- Card Information -->
        <div class="section">
            <h2>Card Information</h2>

            <div class="card-preview">
                <p>VISA</p>
                <h3>0000 0000 0000 0000</h3>
                <p>MM/YY &nbsp;&nbsp; CVV</p>
            </div>

            <asp:TextBox ID="txtCardNumber" runat="server" CssClass="input-box" Placeholder="Card Number"></asp:TextBox>
            <asp:TextBox ID="txtExpiry" runat="server" CssClass="input-box" Placeholder="MM/YY"></asp:TextBox>
            <asp:TextBox ID="txtCVV" runat="server" CssClass="input-box" Placeholder="CVV"></asp:TextBox>
        </div>

        <!-- Personal Information -->
        <div class="section">
            <h2>Personal Information</h2>

            <asp:TextBox ID="txtFirstName" runat="server" CssClass="input-box" Placeholder="First Name"></asp:TextBox>
            <asp:TextBox ID="txtLastName" runat="server" CssClass="input-box" Placeholder="Last Name"></asp:TextBox>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="input-box" Placeholder="Email"></asp:TextBox>
            <asp:TextBox ID="txtPhone" runat="server" CssClass="input-box" Placeholder="Phone Number"></asp:TextBox>

            <br />

           <asp:Button ID="btnPay" runat="server"
                        Text="Pay Now"
                        CssClass="pay-btn"
                        OnClick="btnPay_Click" />
        </div>

    </div>

</div>
</asp:Content>
