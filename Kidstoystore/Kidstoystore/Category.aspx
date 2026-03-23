<%@ Page Title="Category" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="Category.aspx.cs" Inherits="Kidstoystore.Category" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">

<style>

body{
font-family:Segoe UI;
background:#f3e8ff;
}

/* Category Container */
.category-container{
display:flex;
flex-wrap:wrap;
gap:25px;
padding:30px;
justify-content:center;
}

/* Category Card */
.category-card{
width:200px;
background:white;
border-radius:12px;
box-shadow:0 5px 10px rgba(0,0,0,0.1);
text-align:center;
padding:15px;
transition:0.3s;
}

/* Hover Effect */
.category-card:hover{
transform:translateY(-5px);
box-shadow:0 8px 15px rgba(0,0,0,0.2);
}

/* Category Image */
.category-card img{
width:100%;
height:150px;
border-radius:10px;
}

/* Category Name */
.category-name{
font-size:18px;
font-weight:600;
margin-top:10px;
color:#6a1b9a;
}

</style>

</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

<div class="category-container">

<asp:Repeater ID="RepeaterCategory" runat="server">

<ItemTemplate>

<div class="category-card">

<img src='<%# Eval("CategoryImage") %>' />

<div class="category-name">
<%# Eval("CategoryName") %>
</div>

</div>

</ItemTemplate>

</asp:Repeater>

</div>

</asp:Content>