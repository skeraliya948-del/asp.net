<%@ Page Title="Manage Orders" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="admin_order.aspx.cs" Inherits="Database_Connectivity.admin_order" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminHead" runat="server">
<style>
.order-panel {
    background:white; border-radius:20px; padding:32px;
    border:1px solid #F3D9E2; box-shadow:0 15px 40px rgba(183,110,121,.1);
}
.order-panel-top {
    display:flex; justify-content:space-between; align-items:center;
    flex-wrap:wrap; gap:14px; margin-bottom:22px;
    padding-bottom:18px; border-bottom:1px solid #F8BBD0;
}
.order-panel-top h3 { font-size:1.3rem; font-family:'Playfair Display',serif; color:#3E2723; margin:0; }
.msg-label { display:block; padding:11px 16px; border-radius:10px; font-weight:600; font-size:.88rem; margin-bottom:18px; background:#FFF0F5; color:#D81B60; border:1px solid #F8BBD0; }
.orders-wrap { width:100%; overflow-x:auto; border-radius:14px; border:1px solid #F3D9E2; }
.orders-table { width:100%; min-width:1050px; border-collapse:collapse; font-size:.85rem; }
.orders-table th {
    background:linear-gradient(135deg,#FFF0F5,#FCE4EC);
    color:#3E2723; padding:13px 12px; text-align:left;
    font-weight:700; border-bottom:2px solid #F8BBD0;
    white-space:nowrap; font-size:.82rem; text-transform:uppercase; letter-spacing:.4px;
}
.orders-table td { padding:12px 12px; border-bottom:1px solid #F7EFE8; vertical-align:middle; color:#2D2424; }
.orders-table tr:nth-child(even) td { background:#FFFDF9; }
.orders-table tr:hover td { background:#FFF0F5; transition:background .2s; }

/* Inline edit dropdown */
.status-dropdown {
    padding:6px 10px; border:1.5px solid #E8B4B8; border-radius:8px;
    background:white; font-size:.82rem; font-weight:600; outline:none;
    color:#3E2723; font-family:'Poppins',sans-serif;
}
.status-dropdown:focus { border-color:#E91E63; box-shadow:0 0 0 3px rgba(233,30,99,.1); }

/* GridView command buttons */
.orders-table a {
    display:inline-flex; align-items:center; gap:5px;
    padding:5px 12px; border-radius:7px;
    font-size:.78rem; font-weight:600; text-decoration:none; margin:1px;
    transition:all .2s ease;
}
.orders-table a[href*="Edit"]   { background:linear-gradient(135deg,#B76E79,#8D6E63); color:white !important; }
.orders-table a[href*="Update"] { background:linear-gradient(135deg,#2E7D32,#1B5E20); color:white !important; }
.orders-table a[href*="Cancel"] { background:#ECEFF1; color:#37474F !important; }
.orders-table a[href*="Edit"]:hover, .orders-table a[href*="Update"]:hover { opacity:.9; transform:translateY(-1px); }

/* Stats strip */
.orders-stats { display:grid; grid-template-columns:repeat(4,1fr); gap:16px; margin-bottom:24px; }
@media(max-width:900px){ .orders-stats{grid-template-columns:repeat(2,1fr);} }
@media(max-width:500px){ .orders-stats{grid-template-columns:1fr;} }
.orders-stat-tile {
    background:white; border-radius:14px; padding:18px 20px;
    border:1px solid #F3D9E2; box-shadow:0 6px 16px rgba(183,110,121,.07);
    display:flex; align-items:center; gap:14px;
}
.stat-tile-icon { width:46px; height:46px; border-radius:12px; display:flex; align-items:center; justify-content:center; font-size:1.3rem; flex-shrink:0; }
.stat-tile-label { font-size:.75rem; color:#786C68; font-weight:600; text-transform:uppercase; letter-spacing:.4px; }
.stat-tile-value { font-size:1.5rem; font-weight:800; color:#3E2723; font-family:'Playfair Display',serif; }
</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminContent" runat="server">

<!-- Breadcrumb -->
<div class="d-flex flex-wrap justify-content-between align-items-center mb-4">
    <div>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb sd-breadcrumb mb-1">
                <li class="breadcrumb-item"><a href="Admin_Dashboard.aspx">Dashboard</a></li>
                <li class="breadcrumb-item active text-danger">Manage Orders</li>
            </ol>
        </nav>
        <h2 class="font-serif text-dark mb-0">Customer Orders Fulfilment</h2>
    </div>
    <div class="d-flex gap-2 mt-2 mt-md-0">
        <asp:HyperLink ID="lnkadmindsb" runat="server" NavigateUrl="Admin_Dashboard.aspx"
            CssClass="btn btn-sd-secondary btn-sm">
            <i class="bi bi-speedometer2"></i> Dashboard
        </asp:HyperLink>
        <asp:HyperLink ID="lnkAllOrders" runat="server" NavigateUrl="admin_order.aspx"
            CssClass="btn btn-sd-primary btn-sm">
            <i class="bi bi-list-check"></i> All Orders
        </asp:HyperLink>
    </div>
</div>

<!-- Stats Strip -->
<div class="orders-stats">
    <div class="orders-stat-tile">
        <div class="stat-tile-icon" style="background:#FCE4EC; color:#C2185B;"><i class="bi bi-receipt-cutoff"></i></div>
        <div><div class="stat-tile-label">Total Orders</div><div class="stat-tile-value">—</div></div>
    </div>
    <div class="orders-stat-tile">
        <div class="stat-tile-icon" style="background:#FFF8E1; color:#F57F17;"><i class="bi bi-hourglass-split"></i></div>
        <div><div class="stat-tile-label">Pending</div><div class="stat-tile-value">—</div></div>
    </div>
    <div class="orders-stat-tile">
        <div class="stat-tile-icon" style="background:#E8F5E9; color:#2E7D32;"><i class="bi bi-check-circle-fill"></i></div>
        <div><div class="stat-tile-label">Delivered</div><div class="stat-tile-value">—</div></div>
    </div>
    <div class="orders-stat-tile">
        <div class="stat-tile-icon" style="background:#E3F2FD; color:#1565C0;"><i class="fa-solid fa-indian-rupee-sign"></i></div>
        <div><div class="stat-tile-label">Total Revenue</div><div class="stat-tile-value">—</div></div>
    </div>
</div>

<!-- Orders Panel -->
<div class="order-panel">
    <div class="order-panel-top">
        <h3><i class="bi bi-receipt-cutoff text-danger me-2"></i>All Customer Orders</h3>
        <span class="badge text-bg-danger px-3 py-2 rounded-pill">Live Orders View</span>
    </div>

    <asp:Label ID="lblMessage" runat="server" CssClass="msg-label"></asp:Label>

    <div class="orders-wrap">
        <asp:GridView ID="GridView1" runat="server"
            AutoGenerateColumns="False"
            DataKeyNames="Order_No"
            CssClass="orders-table"
            GridLines="None"
            EmptyDataText="No orders found in database."
            OnRowEditing="GridView1_RowEditing"
            OnRowUpdating="GridView1_RowUpdating"
            OnRowCancelingEdit="GridView1_RowCancelingEdit">
            <Columns>
                <asp:BoundField DataField="Order_Detail_Id" HeaderText="Detail ID"  ReadOnly="True" />
                <asp:BoundField DataField="Order_No"        HeaderText="Order No"   ReadOnly="True" />
                <asp:BoundField DataField="Name"            HeaderText="Customer"   ReadOnly="True" />
                <asp:BoundField DataField="Prod_Name"       HeaderText="Product"    ReadOnly="True" />
                <asp:BoundField DataField="Quentity"        HeaderText="Qty"        ReadOnly="True" />
                <asp:TemplateField HeaderText="Amount">
                    <ItemTemplate>
                        <span class="fw-bold"><i class="fa-solid fa-indian-rupee-sign text-danger me-1"></i><%# Eval("Amount","{0:0.00}") %></span>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:BoundField DataField="Order_Date"      HeaderText="Date"
                    DataFormatString="{0:dd/MM/yy HH:mm}" ReadOnly="True" />
                <asp:BoundField DataField="Ship_Address"    HeaderText="Delivery Address" ReadOnly="True" />
                <asp:BoundField DataField="Pay_Method"      HeaderText="Payment"    ReadOnly="True" />

                <asp:TemplateField HeaderText="Pay Status">
                    <ItemTemplate>
                        <span class="badge-status <%# Eval("Pay_Status").ToString().ToLower()=="paid"?"badge-status-paid":Eval("Pay_Status").ToString().ToLower()=="failed"?"badge-status-cancelled":"badge-status-pending" %>">
                            <%# Eval("Pay_Status") %>
                        </span>
                    </ItemTemplate>
                    <EditItemTemplate>
                        <asp:DropDownList ID="ddlPayStatus" runat="server" CssClass="status-dropdown"
                            SelectedValue='<%# Bind("Pay_Status") %>'>
                            <asp:ListItem Value="Pending">Pending</asp:ListItem>
                            <asp:ListItem Value="Paid">Paid</asp:ListItem>
                            <asp:ListItem Value="Failed">Failed</asp:ListItem>
                            <asp:ListItem Value="Refunded">Refunded</asp:ListItem>
                        </asp:DropDownList>
                    </EditItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Order Status">
                    <ItemTemplate>
                        <span class="badge-status <%# Eval("Order_Status").ToString().ToLower()=="delivered"?"badge-status-delivered":Eval("Order_Status").ToString().ToLower()=="cancelled"?"badge-status-cancelled":Eval("Order_Status").ToString().ToLower()=="shipped"?"badge-status-shipping":"badge-status-baking" %>">
                            <%# Eval("Order_Status") %>
                        </span>
                    </ItemTemplate>
                    <EditItemTemplate>
                        <asp:DropDownList ID="ddlOrderStatus" runat="server" CssClass="status-dropdown"
                            SelectedValue='<%# Bind("Order_Status") %>'>
                            <asp:ListItem Value="Pending">Pending</asp:ListItem>
                            <asp:ListItem Value="Processing">Processing</asp:ListItem>
                            <asp:ListItem Value="Shipped">Shipped</asp:ListItem>
                            <asp:ListItem Value="Delivered">Delivered</asp:ListItem>
                            <asp:ListItem Value="Cancelled">Cancelled</asp:ListItem>
                        </asp:DropDownList>
                    </EditItemTemplate>
                </asp:TemplateField>

                <asp:CommandField HeaderText="Action"
                    ShowEditButton="True"
                    EditText="✏️ Edit"
                    UpdateText="✅ Update"
                    CancelText="✖ Cancel" />
            </Columns>
        </asp:GridView>
    </div>
</div>

</asp:Content>
