<%@ Page Title="Admin Dashboard" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="Admin_Dashboard.aspx.cs" Inherits="Database_Connectivity.admin_dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminHead" runat="server">
<style>
/* ---- Stat Cards ---- */
.stat-grid { display:grid; grid-template-columns:repeat(4,1fr); gap:20px; margin-bottom:28px; }
@media(max-width:1100px){ .stat-grid{grid-template-columns:repeat(2,1fr);} }
@media(max-width:580px){ .stat-grid{grid-template-columns:1fr;} }

.stat-card {
    border-radius:18px; padding:24px 22px;
    color:white; position:relative; overflow:hidden;
    box-shadow:0 12px 30px rgba(0,0,0,.13);
    transition:all .3s ease;
}
.stat-card:hover { transform:translateY(-4px); box-shadow:0 18px 40px rgba(0,0,0,.18); }
.stat-card::after { content:''; position:absolute; width:110px; height:110px; border-radius:50%; background:rgba(255,255,255,.08); bottom:-25px; right:-25px; }
.stat-card-1 { background:linear-gradient(135deg,#E91E63,#C2185B); }
.stat-card-2 { background:linear-gradient(135deg,#5D4037,#3E2723); }
.stat-card-3 { background:linear-gradient(135deg,#2E7D32,#1B5E20); }
.stat-card-4 { background:linear-gradient(135deg,#B76E79,#8D6E63); }
.stat-label  { font-size:.82rem; font-weight:600; opacity:.85; letter-spacing:.4px; text-transform:uppercase; }
.stat-number { font-size:2.4rem; font-weight:800; font-family:'Playfair Display',serif; line-height:1.1; margin:10px 0 4px; }
.stat-change { font-size:.78rem; opacity:.8; display:flex; align-items:center; gap:5px; }
.stat-icon-bg { position:absolute; top:16px; right:16px; font-size:2.2rem; opacity:.18; }

/* ---- Welcome Banner ---- */
.welcome-banner {
    background:linear-gradient(135deg,#E91E63 0%,#C2185B 50%,#3E2723 100%);
    border-radius:20px; padding:30px 36px; color:white;
    display:flex; align-items:center; justify-content:space-between; gap:20px; flex-wrap:wrap;
    box-shadow:0 12px 30px rgba(233,30,99,.25); margin-bottom:28px;
    position:relative; overflow:hidden;
}
.welcome-banner::before { content:''; position:absolute; width:300px; height:300px; border-radius:50%; background:rgba(255,255,255,.06); top:-80px; right:-80px; }
.welcome-banner::after  { content:''; position:absolute; width:200px; height:200px; border-radius:50%; background:rgba(255,255,255,.04); bottom:-60px; left:30%; }
.welcome-banner h2 { font-size:1.6rem; color:white; margin-bottom:6px; position:relative; z-index:1; }
.welcome-banner p  { color:rgba(255,255,255,.85); font-size:.88rem; margin:0; position:relative; z-index:1; }

/* ---- Page Header ---- */
.dash-header { display:flex; align-items:center; justify-content:space-between; gap:16px; flex-wrap:wrap; margin-bottom:26px; }
.dash-header h1 { font-size:1.75rem; color:#3E2723; margin:0; }
.dash-header p  { color:#786C68; font-size:.88rem; margin:0; }
.date-pill { background:white; border:1px solid #F3D9E2; padding:9px 16px; border-radius:12px; font-size:.82rem; color:#5D4037; font-weight:600; box-shadow:0 3px 10px rgba(183,110,121,.07); display:inline-flex; align-items:center; gap:7px; }

/* ---- Panels ---- */
.dash-panel { background:white; border-radius:18px; padding:26px; border:1px solid #F3D9E2; box-shadow:0 10px 25px rgba(183,110,121,.08); height:100%; }
.dash-panel-title { font-size:1.1rem; font-family:'Playfair Display',serif; color:#3E2723; font-weight:700; margin-bottom:4px; }
.dash-panel-sub   { color:#786C68; font-size:.8rem; margin-bottom:20px; }

/* ---- Revenue Chart (bar) ---- */
.chart-row { display:flex; align-items:center; gap:12px; margin-bottom:16px; }
.chart-month { width:72px; color:#5D4037; font-size:.8rem; font-weight:600; flex-shrink:0; }
.chart-track { flex:1; background:#F7EFE8; height:12px; border-radius:20px; overflow:hidden; }
.chart-fill  { height:100%; border-radius:20px; background:linear-gradient(90deg,#E91E63,#B76E79); }
.chart-amount{ width:88px; text-align:right; font-size:.8rem; font-weight:600; color:#3E2723; }

/* ---- Status Chart ---- */
.status-row  { margin-bottom:16px; }
.status-head { display:flex; justify-content:space-between; font-size:.82rem; font-weight:600; color:#5D4037; margin-bottom:7px; }
.status-track{ background:#F7EFE8; height:10px; border-radius:20px; overflow:hidden; }
.status-fill { height:100%; border-radius:20px; }

/* ---- Recent Orders Table ---- */
.order-table { width:100%; border-collapse:collapse; font-size:.85rem; }
.order-table th { background:#FFF0F5; color:#3E2723; padding:11px 12px; font-weight:700; border-bottom:2px solid #F8BBD0; white-space:nowrap; text-align:left; }
.order-table td { padding:11px 12px; border-bottom:1px solid #F7EFE8; color:#2D2424; vertical-align:middle; }
.order-table tr:hover td { background:#FFF9FA; }
.order-table a { color:#E91E63; font-weight:600; text-decoration:none; }

/* ---- Quick Links ---- */
.quick-link {
    display:flex; align-items:center; gap:12px;
    padding:13px 16px; border-radius:12px;
    border:1px solid #F3D9E2; color:#3E2723; text-decoration:none;
    font-size:.88rem; font-weight:600; background:#FFFDF9;
    transition:all .3s ease; margin-bottom:10px;
}
.quick-link:hover { background:#FFF0F5; border-color:#E91E63; color:#E91E63; transform:translateX(4px); }
.quick-link i { color:#E91E63; font-size:1.1rem; width:22px; }

/* ---- Mini Metric Tiles ---- */
.mini-grid { display:grid; grid-template-columns:1fr 1fr; gap:14px; margin-top:16px; }
.mini-tile  { background:#FFFDF9; border:1px solid #F3D9E2; border-radius:12px; padding:16px; }
.mini-tile p { color:#786C68; font-size:.75rem; font-weight:600; margin-bottom:6px; text-transform:uppercase; letter-spacing:.4px; }
.mini-tile strong { font-size:1.6rem; font-family:'Playfair Display',serif; color:#3E2723; }
</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminContent" runat="server">

<!-- Page Header -->
<asp:Panel ID="pnlHeader" runat="server" CssClass="dash-header">
    <div>
        <h1 class="font-serif">Dashboard Overview</h1>
        <p>Welcome to your SweetDelights bakery management portal.</p>
    </div>
    <div class="date-pill">
        <i class="fa-regular fa-calendar text-danger"></i>
        <asp:Label ID="lblDate" runat="server" Text="Active Session"></asp:Label>
    </div>
</asp:Panel>

<!-- Welcome Banner -->
<asp:Panel ID="pnlWelcome" runat="server" CssClass="welcome-banner">
    <div>
        <h2 class="font-serif">Welcome Back, Admin! 👋</h2>
        <p>Track bakery performance, manage orders, monitor inventory, and review revenue insights.</p>
    </div>
    <div class="d-flex gap-2 flex-wrap" style="position:relative;z-index:1;">
        <a href="admin_order.aspx" class="btn btn-light btn-sm fw-bold text-danger">
            <i class="bi bi-receipt-cutoff me-1"></i> View Orders
        </a>
        <a href="Add_Products.aspx" class="btn btn-outline-light btn-sm fw-bold">
            <i class="bi bi-plus-circle me-1"></i> Add Product
        </a>
    </div>
</asp:Panel>

<!-- 4 Stat Cards -->
<div class="stat-grid">
    <asp:Panel ID="pnlRevenue" runat="server" CssClass="stat-card stat-card-1">
        <i class="fa-solid fa-indian-rupee-sign stat-icon-bg"></i>
        <div class="stat-label">Total Revenue</div>
        <div class="d-flex align-items-baseline gap-1">
            <i class="fa-solid fa-indian-rupee-sign" style="font-size:1.3rem;opacity:.85;"></i>
            <asp:Label ID="lblRevenue" runat="server" Text="0" CssClass="stat-number"></asp:Label>
        </div>
        <div class="stat-change"><i class="bi bi-arrow-up-short"></i> From completed orders</div>
    </asp:Panel>

    <asp:Panel ID="pnlOrders" runat="server" CssClass="stat-card stat-card-2">
        <i class="fa-solid fa-cart-shopping stat-icon-bg"></i>
        <div class="stat-label">Total Orders</div>
        <asp:Label ID="lblOrders" runat="server" Text="0" CssClass="stat-number"></asp:Label>
        <div class="stat-change"><i class="bi bi-bag-check"></i> Customer bakery orders</div>
    </asp:Panel>

    <asp:Panel ID="pnlUsers" runat="server" CssClass="stat-card stat-card-3">
        <i class="fa-solid fa-users stat-icon-bg"></i>
        <div class="stat-label">Users / Staff</div>
        <asp:Label ID="lblUsers" runat="server" Text="0" CssClass="stat-number"></asp:Label>
        <div class="stat-change"><i class="bi bi-person-check"></i> Registered &amp; active</div>
    </asp:Panel>

    <asp:Panel ID="pnlProducts" runat="server" CssClass="stat-card stat-card-4">
        <i class="fa-solid fa-box-open stat-icon-bg"></i>
        <div class="stat-label">Total Products</div>
        <asp:Label ID="lblProducts" runat="server" Text="0" CssClass="stat-number"></asp:Label>
        <div class="stat-change"><i class="bi bi-cake2"></i> Active desserts catalog</div>
    </asp:Panel>
</div>

<!-- Charts Row -->
<div class="row g-4 mb-4" id="reports">
    <div class="col-lg-7">
        <asp:Panel ID="pnlRevenueChart" runat="server" CssClass="dash-panel">
            <div class="dash-panel-title">Revenue Analytics</div>
            <div class="dash-panel-sub">Monthly sales performance overview</div>

            <asp:Repeater ID="rptRevenue" runat="server">
                <ItemTemplate>
                    <div class="chart-row">
                        <div class="chart-month"><%# Eval("Month") %></div>
                        <div class="chart-track"><div class="chart-fill" style='<%# "width:" + Eval("Percentage") + "%;" %>'></div></div>
                        <div class="chart-amount"><i class="fa-solid fa-indian-rupee-sign me-1"></i><%# Eval("Revenue","{0:N0}") %></div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>

            <!-- Static preview fallback -->
            <div class="chart-row">
                <div class="chart-month">Jan–Feb</div>
                <div class="chart-track"><div class="chart-fill" style="width:45%;"></div></div>
                <div class="chart-amount"><i class="fa-solid fa-indian-rupee-sign me-1"></i>42,500</div>
            </div>
            <div class="chart-row">
                <div class="chart-month">Mar–Apr</div>
                <div class="chart-track"><div class="chart-fill" style="width:68%;"></div></div>
                <div class="chart-amount"><i class="fa-solid fa-indian-rupee-sign me-1"></i>68,200</div>
            </div>
            <div class="chart-row">
                <div class="chart-month">May–Jun</div>
                <div class="chart-track"><div class="chart-fill" style="width:85%;"></div></div>
                <div class="chart-amount"><i class="fa-solid fa-indian-rupee-sign me-1"></i>94,800</div>
            </div>
            <div class="chart-row">
                <div class="chart-month">Jul–Aug</div>
                <div class="chart-track"><div class="chart-fill" style="width:72%;"></div></div>
                <div class="chart-amount"><i class="fa-solid fa-indian-rupee-sign me-1"></i>78,100</div>
            </div>
            <div class="chart-row">
                <div class="chart-month">Sep–Oct</div>
                <div class="chart-track"><div class="chart-fill" style="width:92%;"></div></div>
                <div class="chart-amount"><i class="fa-solid fa-indian-rupee-sign me-1"></i>1,08,400</div>
            </div>
        </asp:Panel>
    </div>

    <div class="col-lg-5">
        <asp:Panel ID="pnlOrderChart" runat="server" CssClass="dash-panel">
            <div class="dash-panel-title">Order Status Overview</div>
            <div class="dash-panel-sub">Distribution of customer orders</div>

            <asp:Repeater ID="rptStatus" runat="server">
                <ItemTemplate>
                    <div class="status-row">
                        <div class="status-head"><span><%# Eval("Status") %></span><span><%# Eval("Count") %></span></div>
                        <div class="status-track"><div class="status-fill" style='<%# "width:" + Eval("Percentage") + "%;" + "background:linear-gradient(90deg,#E91E63,#B76E79);" %>'></div></div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>

            <!-- Static fallback -->
            <div class="status-row">
                <div class="status-head"><span>✅ Delivered</span><span>78%</span></div>
                <div class="status-track"><div class="status-fill" style="width:78%;background:linear-gradient(90deg,#2E7D32,#43A047);"></div></div>
            </div>
            <div class="status-row">
                <div class="status-head"><span>⏳ Processing</span><span>15%</span></div>
                <div class="status-track"><div class="status-fill" style="width:15%;background:linear-gradient(90deg,#E91E63,#F06292);"></div></div>
            </div>
            <div class="status-row">
                <div class="status-head"><span>🕐 Pending</span><span>7%</span></div>
                <div class="status-track"><div class="status-fill" style="width:7%;background:linear-gradient(90deg,#D4AF37,#8D6E63);"></div></div>
            </div>

            <!-- Summary Tiles -->
            <div class="mini-grid mt-4">
                <asp:Panel ID="pnlPending" runat="server" CssClass="mini-tile">
                    <p>Pending Orders</p>
                    <strong><asp:Label ID="lblPending" runat="server" Text="0"></asp:Label></strong>
                </asp:Panel>
                <asp:Panel ID="pnlItems" runat="server" CssClass="mini-tile">
                    <p>Catalog Items</p>
                    <strong><asp:Label ID="lblItemsSold" runat="server" Text="0"></asp:Label></strong>
                </asp:Panel>
            </div>
        </asp:Panel>
    </div>
</div>

<!-- Recent Orders + Quick Actions -->
<div class="row g-4" id="recent">
    <div class="col-lg-8">
        <asp:Panel ID="pnlRecentOrders" runat="server" CssClass="dash-panel">
            <div class="d-flex align-items-center justify-content-between mb-1">
                <div class="dash-panel-title">Recent Orders</div>
                <a href="admin_order.aspx" class="btn btn-sd-primary btn-sm"><i class="bi bi-arrow-right"></i> View All</a>
            </div>
            <div class="dash-panel-sub">Latest customer purchases</div>

            <!-- Live GridView – shown when backend has data -->
            <div style="overflow-x:auto;">
                <asp:GridView ID="GridView1" runat="server"
                    AutoGenerateColumns="False"
                    CssClass="order-table"
                    GridLines="None">
                    <Columns>
                        <asp:HyperLinkField HeaderText="Order No" DataTextField="Order_No"
                            DataNavigateUrlFields="Order_No"
                            DataNavigateUrlFormatString="admin_order.aspx?orderno={0}" />
                        <asp:BoundField DataField="Name"       HeaderText="Customer" />
                        <asp:TemplateField HeaderText="Amount">
                            <ItemTemplate>
                                <span class="fw-bold"><i class="fa-solid fa-indian-rupee-sign text-danger me-1"></i><%# Eval("Amount","{0:N2}") %></span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Payment">
                            <ItemTemplate>
                                <span class="badge-status <%# Eval("Pay_Status").ToString().ToLower()=="paid"?"badge-status-paid":"badge-status-pending" %>">
                                    <%# Eval("Pay_Status") %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <span class="badge-status <%# Eval("Order_Status").ToString().ToLower()=="delivered"?"badge-status-delivered":Eval("Order_Status").ToString().ToLower()=="cancelled"?"badge-status-cancelled":"badge-status-baking" %>">
                                    <%# Eval("Order_Status") %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <EmptyDataTemplate>
                        <!-- Empty state shown when database has no orders yet -->
                        <div class="text-center py-4" style="border-top:1px solid #F3D9E2;">
                            <i class="bi bi-receipt" style="font-size:2.8rem;color:#F3D9E2;"></i>
                            <p class="text-muted mt-2 mb-3" style="font-size:.88rem;">No orders placed yet. Orders will appear here once customers start buying.</p>
                            <a href="admin_order.aspx" class="btn btn-sd-outline btn-sm">
                                <i class="bi bi-list-check"></i> Go to Orders Page
                            </a>
                        </div>
                    </EmptyDataTemplate>
                </asp:GridView>
            </div>

            <!-- Static preview rows — visible always as sample data reference -->
            <div class="mt-3 pt-3" style="border-top:2px dashed #F3D9E2;">
                <p class="text-muted mb-2" style="font-size:.75rem; font-weight:600; text-transform:uppercase; letter-spacing:.5px;">
                    <i class="bi bi-info-circle text-danger me-1"></i> Sample Preview (replace with live data)
                </p>
                <div style="overflow-x:auto;">
                    <table class="order-table">
                        <thead>
                            <tr>
                                <th>Order No</th>
                                <th>Customer</th>
                                <th>Amount</th>
                                <th>Payment</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td><a href="admin_order.aspx" class="text-danger fw-bold">#SD-1001</a></td>
                                <td>Priya Sharma</td>
                                <td><span class="fw-bold"><i class="fa-solid fa-indian-rupee-sign text-danger me-1"></i>349.00</span></td>
                                <td><span class="badge-status badge-status-paid"><i class="bi bi-check-circle-fill"></i> Paid</span></td>
                                <td><span class="badge-status badge-status-delivered"><i class="bi bi-truck"></i> Delivered</span></td>
                            </tr>
                            <tr>
                                <td><a href="admin_order.aspx" class="text-danger fw-bold">#SD-1002</a></td>
                                <td>Rahul Mehta</td>
                                <td><span class="fw-bold"><i class="fa-solid fa-indian-rupee-sign text-danger me-1"></i>720.00</span></td>
                                <td><span class="badge-status badge-status-paid"><i class="bi bi-check-circle-fill"></i> Paid</span></td>
                                <td><span class="badge-status badge-status-shipping"><i class="bi bi-box-seam"></i> Shipped</span></td>
                            </tr>
                            <tr>
                                <td><a href="admin_order.aspx" class="text-danger fw-bold">#SD-1003</a></td>
                                <td>Anjali Patel</td>
                                <td><span class="fw-bold"><i class="fa-solid fa-indian-rupee-sign text-danger me-1"></i>420.00</span></td>
                                <td><span class="badge-status badge-status-pending"><i class="bi bi-clock"></i> Pending</span></td>
                                <td><span class="badge-status badge-status-baking"><i class="fa-solid fa-fire"></i> Baking</span></td>
                            </tr>
                            <tr>
                                <td><a href="admin_order.aspx" class="text-danger fw-bold">#SD-1004</a></td>
                                <td>Kiran Desai</td>
                                <td><span class="fw-bold"><i class="fa-solid fa-indian-rupee-sign text-danger me-1"></i>580.00</span></td>
                                <td><span class="badge-status badge-status-paid"><i class="bi bi-check-circle-fill"></i> Paid</span></td>
                                <td><span class="badge-status badge-status-delivered"><i class="bi bi-truck"></i> Delivered</span></td>
                            </tr>
                            <tr>
                                <td><a href="admin_order.aspx" class="text-danger fw-bold">#SD-1005</a></td>
                                <td>Nisha Joshi</td>
                                <td><span class="fw-bold"><i class="fa-solid fa-indian-rupee-sign text-danger me-1"></i>265.00</span></td>
                                <td><span class="badge-status badge-status-pending"><i class="bi bi-clock"></i> Pending</span></td>
                                <td><span class="badge-status badge-status-pending"><i class="bi bi-hourglass-split"></i> Pending</span></td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </asp:Panel>
    </div>

    <div class="col-lg-4">
        <asp:Panel ID="pnlQuickActions" runat="server" CssClass="dash-panel">
            <div class="dash-panel-title">Quick Actions</div>
            <div class="dash-panel-sub">Manage your store</div>

            <asp:HyperLink ID="hlManageOrders" runat="server" NavigateUrl="~/admin_order.aspx" CssClass="quick-link">
                <i class="fa-solid fa-cart-shopping"></i> Manage Orders
            </asp:HyperLink>
            <asp:HyperLink ID="hlSalesReport" runat="server" NavigateUrl="#reports" CssClass="quick-link">
                <i class="fa-solid fa-chart-column"></i> View Sales Reports
            </asp:HyperLink>
            <asp:HyperLink ID="hlRecentOrders" runat="server" NavigateUrl="#recent" CssClass="quick-link">
                <i class="fa-solid fa-clock-rotate-left"></i> Recent Orders
            </asp:HyperLink>
            <a href="Add_Company.aspx" class="quick-link">
                <i class="bi bi-building-add"></i> Add New Company
            </a>
            <a href="Add_Products.aspx" class="quick-link">
                <i class="bi bi-plus-circle"></i> Add New Product
            </a>
            <a href="Insert.aspx" class="quick-link">
                <i class="bi bi-person-badge"></i> Manage Staff
            </a>
        </asp:Panel>
    </div>
</div>

</asp:Content>
