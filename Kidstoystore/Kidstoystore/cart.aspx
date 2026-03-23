<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="cart.aspx.cs" Inherits="Kidstoystore.Account.cart" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">

<style>

/* Page Background */
.cart-container {
    background: linear-gradient(135deg, #F3E8FF, #EADCF8);
    padding: 40px;
    min-height: 600px;
    font-family: "Segoe UI", sans-serif;
}

/* Main Box */
.cart-box {
    background-color: #ffffff;
    border-radius: 15px;
    padding: 30px;
    box-shadow: 0 5px 20px rgba(128, 0, 128, 0.1);
    display: flex;
    gap: 30px;
}

.cart-items {
    flex: 2;
}

.cart-item {
    display: flex;
    align-items: center;
    padding: 20px;
    border-bottom: 1px solid #eee;
}

.cart-item img {
    width: 90px;
    height: 110px;
    border-radius: 10px;
    margin-right: 20px;
}

.item-details {
    flex: 1;
}

.item-details h4 {
    margin: 0;
    color: #6A0DAD;
}

.item-details p {
    margin: 5px 0;
    color: #777;
}

.item-price {
    font-weight: bold;
    color: #8E44AD;
}

.qty-btn {
    background-color: #EADCF8;
    border: none;
    padding: 5px 10px;
    border-radius: 5px;
    margin: 0 5px;
    cursor: pointer;
}

.order-summary {
    flex: 1;
    background-color: #F8F0FF;
    padding: 20px;
    border-radius: 15px;
}

.summary-row {
    display: flex;
    justify-content: space-between;
    margin: 10px 0;
}

.total {
    font-weight: bold;
    font-size: 18px;
    color: #6A0DAD;
}

.checkout-btn {
    width: 100%;
    padding: 12px;
    background-color: #8E44AD;
    color: white;
    border: none;
    border-radius: 8px;
    margin-top: 15px;
    font-weight: bold;
    cursor: pointer;
}

.checkout-btn:hover {
    background-color: #6A0DAD;
}

</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
<div class="cart-container">
<div class="cart-box">

<h2 style="color:#6A0DAD;">My Cart</h2>

<!-- PRODUCT 1 -->
<div class="cart-item">
    <img src="Images/toy1.jpg" />
    <div class="item-details">
        <h4>Teddy Bear</h4>
        <span class="item-price">₹500</span>
    </div>
    <div>
        <asp:Button ID="btnMinus1" runat="server" Text="-" CssClass="qty-btn" OnClick="btnMinus1_Click" />
        <asp:Label ID="lblQty1" runat="server"></asp:Label>
        <asp:Button ID="btnPlus1" runat="server" Text="+" CssClass="qty-btn" OnClick="btnPlus1_Click" />
        <asp:Button ID="btnRemove1" runat="server" Text="Remove" CssClass="qty-btn" OnClick="btnRemove1_Click" />
    </div>
</div>

<!-- PRODUCT 2 -->
<div class="cart-item">
    <img src="Images/toy2.jpg" />
    <div class="item-details">
        <h4>Remote Car</h4>
        <span class="item-price">₹1200</span>
    </div>
    <div>
        <asp:Button ID="btnMinus2" runat="server" Text="-" CssClass="qty-btn" OnClick="btnMinus2_Click" />
        <asp:Label ID="lblQty2" runat="server"></asp:Label>
        <asp:Button ID="btnPlus2" runat="server" Text="+" CssClass="qty-btn" OnClick="btnPlus2_Click" />
        <asp:Button ID="btnRemove2" runat="server" Text="Remove" CssClass="qty-btn" OnClick="btnRemove2_Click" />
    </div>
</div>

<hr />

<div class="summary-row">
    <span>Subtotal</span>
    <span>₹<asp:Label ID="lblSubtotal" runat="server"></asp:Label></span>
</div>

<div class="summary-row">
    <span>Delivery</span>
    <span>₹50</span>
</div>

<div class="summary-row total">
    <span>Total</span>
    <span>₹<asp:Label ID="lblTotal" runat="server"></asp:Label></span>
</div>

<asp:Button ID="btnCheckout" runat="server"
Text="Checkout"
CssClass="checkout-btn"
OnClick="btnCheckout_Click" />

</div>
</div>

</asp:Content>