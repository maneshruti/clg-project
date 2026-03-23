<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Trackingorder.aspx.cs" Inherits="Kidstoystore.Trackingorder" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
<style>

/* ===== Page Background ===== */
body {
    background: linear-gradient(135deg, #f3e8ff, #ffffff);
    font-family: 'Segoe UI', sans-serif;
}

/* ===== Main Card ===== */
.tracking-container {
    width: 85%;
    margin: 40px auto;
    background: #ffffff;
    padding: 40px;
    border-radius: 20px;
    box-shadow: 0 8px 25px rgba(155, 89, 182, 0.2);
}

/* ===== Title ===== */
.tracking-title {
    text-align: center;
    color: #7b2cbf;
    font-size: 32px;
    font-weight: bold;
    margin-bottom: 20px;
}

/* ===== Order Info ===== */
.order-info {
    display: flex;
    justify-content: space-between;
    margin-bottom: 40px;
    font-size: 18px;
}

.order-info span {
    color: #9d4edd;
    font-weight: 600;
}

/* ===== Progress Bar ===== */
.progress-container {
    position: relative;
    margin: 50px 0;
}

.progress-bar {
    height: 6px;
    background: #e0c3fc;
    border-radius: 5px;
}

.progress {
    width: 75%; /* Change width according to status */
    height: 6px;
    background: linear-gradient(to right, #c77dff, #7b2cbf);
    border-radius: 5px;
}

/* ===== Steps ===== */
.steps {
    display: flex;
    justify-content: space-between;
    margin-top: -15px;
}

.step {
    text-align: center;
    width: 25%;
}

.circle {
    width: 40px;
    height: 40px;
    background: #e0c3fc;
    border-radius: 50%;
    margin: auto;
    line-height: 40px;
    color: white;
    font-weight: bold;
}

.active {
    background: #7b2cbf;
}

.step-title {
    margin-top: 10px;
    font-size: 14px;
    color: #5a189a;
}

</style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

<div class="tracking-container">

    <div class="tracking-title">
        Order Tracking
    </div>

    <div class="order-info">
        <div>Order ID: <span>#KT12345</span></div>
        <div>Expected Arrival: <span>05/03/2026</span></div>
        <div>Tracking ID: <span>987654321</span></div>
    </div>

    <div class="progress-container">
        <div class="progress-bar">
            <div class="progress" id="progressBar" runat="server">
            </div>
        </div>
             <div class="circle" id="step1" runat="server">✓Order Confirmend</div>
             <div class="circle" id="step2" runat="server">✓Order Shipped</div>
             <div class="circle" id="step3" runat="server">✓Out of Delivery</div>
             <div class="circle" id="step4" runat="server">Order Delivered</div>
        
             </div>
    </div>

</div>

</asp:Content>

