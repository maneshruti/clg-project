<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Address.aspx.cs" Inherits="Kidstoystore.Address" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>

/* Page Background */
body {
    background: linear-gradient(135deg, #f3e8ff, #ffffff);
    font-family: 'Segoe UI', sans-serif;
}

/* Main Card */
.address-box {
    background: #ffffff;
    width: 70%;
    margin: 50px auto;
    padding: 40px;
    border-radius: 20px;
    box-shadow: 0 10px 30px rgba(150, 120, 200, 0.2);
}

/* Heading */
.address-title {
    font-size: 28px;
    font-weight: 600;
    color: #5e3ea1;
    margin-bottom: 30px;
}

/* Labels */
.form-label {
    font-weight: 500;
    color: #6b5b95;
    margin-bottom: 5px;
    display: block;
}

/* Inputs */
.form-control {
    width: 100%;
    padding: 10px 15px;
    border-radius: 10px;
    border: 1px solid #ddd;
    background-color: #faf7ff;
    margin-bottom: 20px;
    transition: 0.3s;
}

.form-control:focus {
    border-color: #b57edc;
    outline: none;
    box-shadow: 0 0 5px #d8b4f8;
}

/* Row */
.row {
    display: flex;
    gap: 20px;
}

.col {
    flex: 1;
}

/* Payment Button */
.payment-btn {
    width: 100%;
    padding: 12px;
    background: linear-gradient(135deg, #7b5cd6, #b57edc);
    color: white;
    border: none;
    border-radius: 12px;
    font-size: 16px;
    font-weight: 600;
    transition: 0.3s;
}

.payment-btn:hover {
    background: linear-gradient(135deg, #6a4cc4, #a066d3);
}

</style>

<div class="address-box">

    <div class="address-title">Address Form</div>

    <label class="form-label">First Name</label>
    <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control"></asp:TextBox>

    <label class="form-label">Last Name</label>
    <asp:TextBox ID="txtLastName" runat="server" CssClass="form-control"></asp:TextBox>

    <label class="form-label">Address</label>
    <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control"></asp:TextBox>

    <div class="row">
        <div class="col">
            <label class="form-label">City</label>
            <asp:TextBox ID="txtCity" runat="server" CssClass="form-control"></asp:TextBox>
        </div>

        <div class="col">
            <label class="form-label">State</label>
            <asp:DropDownList ID="ddlState" runat="server" CssClass="form-control">
                <asp:ListItem Text="Select State" Value="" />
                <asp:ListItem> Maharashtra </asp:ListItem>
                <asp:ListItem> Gujarat </asp:ListItem>
                <asp:ListItem> Karnataka </asp:ListItem>
                <asp:ListItem> Delhi </asp:ListItem>
            </asp:DropDownList>
        </div>

        <div class="col">
            <label class="form-label">ZIP Code</label>
            <asp:TextBox ID="txtZip" runat="server" CssClass="form-control"></asp:TextBox>
        </div>
    </div>

    <asp:Button ID="btnPayment" runat="server" Text="Proceed to Payment" 
    CssClass="payment-btn" OnClick="btnPayment_Click" />

</div>

</asp:Content>
