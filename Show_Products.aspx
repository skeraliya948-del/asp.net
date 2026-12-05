<%@ Page Title="Our Cakes & Desserts" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Show_Products.aspx.cs" Inherits="Database_Connectivity.Show_Products" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
<style>
.product-grid { display:grid; grid-template-columns:repeat(auto-fill,minmax(265px,1fr)); gap:28px; }
.product-card {
    background:white; border-radius:20px; border:1px solid #F3D9E2;
    box-shadow:0 10px 30px rgba(183,110,121,.1);
    overflow:hidden; transition:all .35s ease;
    display:flex; flex-direction:column;
}
.product-card:hover { transform:translateY(-8px); border-color:#E91E63; box-shadow:0 18px 40px rgba(233,30,99,.18); }
.prod-img-wrap { position:relative; overflow:hidden; padding-top:75%; background:#FFF0F5; }
.prod-img-wrap img { position:absolute;top:0;left:0;width:100%;height:100%;object-fit:cover;transition:transform .5s ease; }
.product-card:hover .prod-img-wrap img { transform:scale(1.07); }
.prod-body { padding:18px 20px; display:flex; flex-direction:column; flex-grow:1; }
.prod-name { font-size:1.05rem; font-family:'Playfair Display',serif; font-weight:700; color:#3E2723; margin-bottom:6px; min-height:44px; line-height:1.4; }
.prod-price { font-size:1.25rem; font-weight:800; color:#D81B60; margin-bottom:14px; font-family:'Playfair Display',serif; }
.btn-row { display:flex; gap:8px; margin-top:auto; }
.btn-row .btn {
    flex:1; text-align:center; padding:9px 6px; border-radius:10px;
    font-size:.82rem; font-weight:600; border:none; cursor:pointer;
    text-decoration:none; display:inline-flex; align-items:center; justify-content:center; gap:5px; transition:all .25s ease;
}
.btn-view { background:#FFF0F5; color:#3E2723 !important; border:1px solid #F8BBD0; }
.btn-view:hover { background:#FDE8EF; color:#E91E63 !important; }
.btn-add { background:linear-gradient(135deg,#E91E63,#C2185B); color:white !important; box-shadow:0 4px 10px rgba(233,30,99,.25); }
.btn-add:hover { opacity:.92; transform:translateY(-1px); box-shadow:0 6px 16px rgba(233,30,99,.35); color:white !important; }
.welcome-pill { display:inline-flex; align-items:center; gap:6px; background:white; color:#D81B60; padding:6px 14px; border-radius:20px; border:1px solid #F8BBD0; font-weight:600; font-size:.88rem; }
.empty-msg { display:block; text-align:center; color:#786C68; font-size:1rem; padding:60px 20px; background:white; border-radius:16px; border:1px solid #F3D9E2; }
</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

<!-- Page Hero -->
<div class="sd-page-hero">
    <div class="container">
        <span class="sd-section-subtitle">Freshly Baked Daily</span>
        <h1 class="font-serif">Artisanal Cakes &amp; Desserts Collection</h1>
        <p class="lead text-muted mx-auto" style="max-width:640px;">
            Handcrafted with pure Belgian chocolate, fresh seasonal fruits, and love. Order online for same-day delivery.
        </p>
    </div>
</div>

<div class="container py-5">

    <!-- Action Bar -->
    <div class="d-flex flex-wrap justify-content-between align-items-center mb-4 p-3 rounded-3"
         style="background:linear-gradient(135deg,#FFF0F5,#FCE4EC); border:1px solid #F8BBD0;">
        <div class="d-flex align-items-center gap-3 flex-wrap">
            <h4 class="font-serif mb-0 text-dark"><i class="bi bi-cake2 text-danger me-2"></i>Desserts &amp; Confectioneries</h4>
            <asp:Label ID="Label3" runat="server" CssClass="welcome-pill"></asp:Label>
        </div>
        <a href="Show_Company.aspx" class="btn btn-sd-choco btn-sm mt-2 mt-md-0">
            <i class="bi bi-arrow-left"></i> Back to Companies
        </a>
    </div>

    <!-- Products DataList -->
    <div style="padding-bottom:40px;">
        <asp:DataList ID="DataList1" runat="server" RepeatLayout="Flow"
            CssClass="product-grid" OnItemCommand="DataList1_ItemCommand">
            <ItemTemplate>
                <div class="product-card">
                    <div class="prod-img-wrap">
                        <asp:Image ID="Image1" runat="server"
                            ImageUrl='<%# Eval("Prod_Img") %>'
                            AlternateText='<%# Eval("Prod_Model") %>' />
                    </div>
                    <div class="prod-body">
                        <div class="prod-name">
                            <asp:Label ID="Label1" runat="server" Text='<%# Eval("Prod_Model") %>'></asp:Label>
                        </div>
                        <div class="sd-rating mb-2">
                            <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-half"></i>
                            <span style="color:#786C68; font-size:.78rem; margin-left:4px;">(verified)</span>
                        </div>
                        <div class="prod-price">
                            <i class="fa-solid fa-indian-rupee-sign me-1"></i><asp:Label ID="Label2" runat="server"
                                Text='<%# Eval("Prod_Price") == DBNull.Value ? "0.00" : Convert.ToDecimal(Eval("Prod_Price")).ToString("N2") %>'>
                            </asp:Label>
                        </div>
                        <div class="btn-row">
                            <asp:LinkButton ID="btnView" runat="server" CssClass="btn btn-view"
                                CommandName="cmd_view" CommandArgument='<%# Eval("Prod_Id") %>'>
                                <i class="bi bi-eye"></i> View
                            </asp:LinkButton>
                            <asp:LinkButton ID="btnCart" runat="server" CssClass="btn btn-add"
                                CommandName="cmd_cart" CommandArgument='<%# Eval("Prod_Id") %>'>
                                <i class="bi bi-cart-plus"></i> Add to Cart
                            </asp:LinkButton>
                        </div>
                    </div>
                </div>
            </ItemTemplate>
        </asp:DataList>

        <asp:Label ID="lblEmpty" runat="server" CssClass="empty-msg"
            Text="&lt;i class='bi bi-search' style='font-size:3rem; color:#F3D9E2;'&gt;&lt;/i&gt;&lt;br/&gt;&lt;br/&gt;No products found. Please select a company first."
            Visible="false"></asp:Label>
    </div>
</div>

</asp:Content>
