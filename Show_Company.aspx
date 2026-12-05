<%@ Page Title="Bakery Brands & Companies" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Show_Company.aspx.cs" Inherits="Database_Connectivity.Show_Company" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
<style>
.company-grid { display:grid; grid-template-columns:repeat(auto-fill,minmax(270px,1fr)); gap:28px; }
.company-box {
    background:white; border-radius:20px; border:1px solid #F3D9E2;
    box-shadow:0 10px 30px rgba(183,110,121,.1);
    overflow:hidden; transition:all .35s ease;
    display:flex; flex-direction:column;
}
.company-box:hover { transform:translateY(-8px); border-color:#E91E63; box-shadow:0 18px 40px rgba(233,30,99,.18); }
.img-frame { position:relative; overflow:hidden; padding-top:65%; background:#FFF0F5; }
.img-frame img { position:absolute;top:0;left:0;width:100%;height:100%;object-fit:cover;transition:transform .5s ease; }
.company-box:hover .img-frame img { transform:scale(1.06); }
.company-body { padding:20px; flex-grow:1; display:flex; flex-direction:column; }
.company-name-btn {
    font-size:1.1rem; font-family:'Playfair Display',serif; font-weight:700;
    color:#3E2723; background:none; border:none; padding:0;
    cursor:pointer; text-align:left; transition:color .2s ease;
}
.company-name-btn:hover { color:#E91E63; }
.company-explore { font-size:.82rem; font-weight:600; color:#E91E63; display:flex; align-items:center; gap:4px; margin-top:8px; }
.welcome-pill {
    display:inline-flex; align-items:center; gap:6px;
    background:white; color:#D81B60; padding:6px 14px;
    border-radius:20px; border:1px solid #F8BBD0;
    font-weight:600; font-size:.88rem;
}
</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

<!-- Page Hero -->
<div class="sd-page-hero">
    <div class="container">
        <span class="sd-section-subtitle">Our Artisan Network</span>
        <h1 class="font-serif">Featured Bakery Brands &amp; Partners</h1>
        <p class="lead text-muted mx-auto" style="max-width:650px;">
            Discover elite patisseries, master chocolatiers, and heritage bakeries featured exclusively on SweetDelights.
        </p>
    </div>
</div>

<div class="container py-5">

    <!-- Action Bar -->
    <div class="d-flex flex-wrap justify-content-between align-items-center mb-4 p-3 rounded-3"
         style="background:linear-gradient(135deg,#FFF0F5,#FCE4EC); border:1px solid #F8BBD0;">
        <div class="d-flex align-items-center gap-3 flex-wrap">
            <h4 class="font-serif mb-0 text-dark"><i class="bi bi-shop text-danger me-2"></i>Artisan Bakeries</h4>
            <asp:Label ID="Label1" runat="server" CssClass="welcome-pill"></asp:Label>
        </div>
        <div class="d-flex gap-2 flex-wrap mt-2 mt-md-0">
            <asp:HyperLink ID="ShowCompany" runat="server" NavigateUrl="Show_Products.aspx"
                CssClass="btn btn-sd-choco btn-sm">
                <i class="bi bi-cake2"></i> Show Products
            </asp:HyperLink>
            <asp:HyperLink ID="ShowCart" runat="server" NavigateUrl="Add_to_Cart.aspx"
                CssClass="btn btn-sd-primary btn-sm">
                <i class="bi bi-cart3"></i> View Cart
            </asp:HyperLink>
        </div>
    </div>

    <!-- Companies DataList -->
    <asp:DataList ID="DataList1" runat="server" RepeatLayout="Flow"
        CssClass="company-grid" OnItemCommand="DataList1_ItemCommand">
        <ItemTemplate>
            <div class="company-box">
                <div class="img-frame">
                    <asp:Image ID="Image1" runat="server"
                        ImageUrl='<%# Eval("Comp_Cover_Img") %>'
                        AlternateText='<%# Eval("Comp_Name") %>' />
                </div>
                <div class="company-body">
                    <asp:LinkButton ID="LinkButton1" runat="server"
                        CssClass="company-name-btn"
                        Text='<%# Eval("Comp_Name") %>'
                        CommandArgument='<%# Eval("Comp_Id") %>'
                        CommandName="cmd_cid">
                    </asp:LinkButton>
                    <p class="text-muted small mt-2 mb-0" style="flex-grow:1;">Premium artisan bakery brand featured exclusively on SweetDelights.</p>
                    <div class="mt-3 pt-3 border-top border-pink d-flex align-items-center justify-content-between">
                        <div class="company-explore">
                            <i class="bi bi-grid"></i> View Products
                        </div>
                        <span class="badge" style="background:#FFF0F5; color:#E91E63; border:1px solid #F8BBD0; font-size:.72rem;">
                            <i class="bi bi-award-fill me-1"></i> Verified
                        </span>
                    </div>
                </div>
            </div>
        </ItemTemplate>
    </asp:DataList>

    <!-- Empty State -->
    <div id="emptyCompanyState" class="text-center py-5" style="display:none;">
        <i class="bi bi-shop" style="font-size:4rem; color:#F3D9E2;"></i>
        <h4 class="font-serif text-muted mt-3">No Companies Found</h4>
        <p class="text-muted">No bakery partners have been added yet.</p>
        <a href="Add_Company.aspx" class="btn btn-sd-primary"><i class="bi bi-building-add"></i> Add First Company</a>
    </div>
</div>

</asp:Content>
