<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Products.aspx.cs" Inherits="Kidstoystore.Products" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
<style>

/* ===== Page Background ===== */
body {
    background: linear-gradient(135deg, #f8f2ff, #ffffff);
    font-family: 'Segoe UI', sans-serif;
}

/* ===== Page Title ===== */
.page-title {
    text-align: center;
    font-size: 30px;
    font-weight: 700;
    color: #9f7aea;   /* soft mauve */
    margin: 40px 0;
}

/* ===== Product Container ===== */
.product-container {
    width: 90%;
    margin: auto;
}

/* ===== Product Card ===== */
.product-card {
    background: #ffffff;
    border-radius: 20px;
    box-shadow: 0 10px 25px rgba(170, 140, 220, 0.2);
    padding: 20px;
    text-align: center;
    transition: 0.3s ease;
    border: 1px solid #f0e6ff;
}

.product-card:hover {
    transform: translateY(-8px);
    box-shadow: 0 15px 35px rgba(170, 140, 220, 0.3);
}

/* ===== Image ===== */
.product-img {
    width: 100%;
    height: 200px;
    object-fit: cover;
    border-radius: 15px;
    background-color: #f3e8ff;
}

/* ===== Product Name ===== */
.product-name {
    font-weight: 600;
    color: #7c3aed;  /* mauve purple */
    margin-top: 15px;
    font-size: 17px;
}

/* ===== Price ===== */
.product-price {
    color: #c084fc;  /* light purple */
    font-weight: bold;
    font-size: 16px;
    margin: 8px 0;
}

/* ===== Add to Cart Button ===== */
.cart-btn {
    background: linear-gradient(135deg, #c084fc, #9f7aea);
    color: white;
    border: none;
    padding: 10px 18px;
    border-radius: 25px;
    font-weight: 600;
    transition: 0.3s ease;
}

.cart-btn:hover {
    background: linear-gradient(135deg, #b794f4, #805ad5);
    transform: scale(1.05);
}

</style>

<div class="page-title">Our Toys Collection</div>

<div class="product-container">

    <asp:Repeater ID="rptProducts" runat="server" OnItemCommand="rptProducts_ItemCommand">
        <ItemTemplate>
            <div style="width:23%; float:left; margin:1%;">
                <div class="product-card">

                    <asp:Image ID="imgProduct" runat="server"
                        ImageUrl='<%# Eval("ImageURL") %>'
                        CssClass="product-img" />

                    <div class="product-name">
                        <%# Eval("ProductName") %>
                    </div>

                    <div class="product-price">
                        ₹ <%# Eval("Price") %>
                    </div>

                    <asp:Button ID="btnCart" runat="server"
                        Text="Add to Cart"
                        CssClass="cart-btn"
                        CommandName="AddToCart"
                        CommandArgument='<%# Eval("ProductID") %>' />

                </div>
            </div>
        </ItemTemplate>
    </asp:Repeater>

    <div style="clear:both;"></div>

</div>

</asp:Content>