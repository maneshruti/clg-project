<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="Kidstoystore.Home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">

<style>
    .banner {
        background-color: #F3E8FF; /* Light Purple */
        margin: 30px;
        padding: 50px;
        border-radius: 15px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        box-shadow: 0px 6px 15px rgba(138, 95, 191, 0.15);
    }

    .banner-text h1 {
        color: #8A5FBF;
        font-size: 36px;
    }

    .btn-shop {
        background-color: #B784DB;
        color: white;
        padding: 12px 25px;
        border: none;
        border-radius: 25px;
        cursor: pointer;
    }

    .btn-shop:hover {
        background-color: #8A5FBF;
    }

    .section-title {
        text-align: center;
        font-size: 28px;
        color: #8A5FBF;
        margin-top: 40px;
    }

    .products {
        display: flex;
        justify-content: space-around;
        margin: 40px;
    }

    .product-card {
        background-color: white;
        width: 220px;
        padding: 20px;
        border-radius: 15px;
        text-align: center;
        box-shadow: 0px 4px 12px #E0D3F5;
    }

    .product-card h3 {
        color: #B784DB;
    }

    .price {
        color: #8A5FBF;
        font-weight: bold;
    }
</style>

</asp:Content>


<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">

<!-- Banner -->
<div class="banner">
    <div class="banner-text">
        <h1>Big Discount Toys</h1>
        <p>Make play time special with our amazing toys!</p>
        <asp:Button ID="btnShop" runat="server" Text="Shop Now"
            CssClass="btn-shop" OnClick="btnShop_Click" />
    </div>

    <div>
        <img src="Images/toy1.png" width="200" />
    </div>
</div>

<!-- Products -->
<div class="section-title">Most Popular Toys</div>

<div class="products">

    <div class="product-card">
        <img src="Images/toy2.png" width="120" />
        <h3>Building Blocks</h3>
        <div class="price">₹499</div>
    </div>

    <div class="product-card">
        <img src="Images/toy3.png" width="120" />
        <h3>Teddy Bear</h3>
        <div class="price">₹699</div>
    </div>

    <div class="product-card">
        <img src="Images/toy4.png" width="120" />
        <h3>Remote Car</h3>
        <div class="price">₹899</div>
    </div>

    <div class="product-card">
        <img src="Images/toy5.png" width="120" />
        <h3>Soft Toy</h3>
        <div class="price">₹399</div>
    </div>

</div>

</asp:Content>