<%@ Page Title="Product Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ViewDetails.aspx.cs" Inherits="Database_Connectivity.ViewDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
<style>
.details-wrapper { max-width:960px; margin:0 auto; }
.back-nav { display:inline-flex; align-items:center; gap:7px; color:#E91E63; font-weight:600; text-decoration:none; margin-bottom:24px; transition:all .2s ease; }
.back-nav:hover { color:#C2185B; transform:translateX(-3px); }
.details-card {
    background:white; border-radius:24px; padding:40px;
    box-shadow:0 15px 40px rgba(183,110,121,.14);
    border:1px solid #F3D9E2;
}
.image-frame {
    width:100%; height:400px; border-radius:18px; overflow:hidden;
    background:#FFF0F5; display:flex; align-items:center; justify-content:center;
    border:1px solid #F3D9E2; box-shadow:0 6px 20px rgba(183,110,121,.12);
}
.image-frame img { width:100%; height:100%; object-fit:cover; transition:transform .4s ease; }
.details-card:hover .image-frame img { transform:scale(1.04); }
.price-tag {
    display:inline-flex; align-items:center; gap:6px;
    font-size:2rem; font-weight:800; color:#D81B60;
    background:#FFF0F5; padding:10px 24px;
    border-radius:14px; border:1px solid #F8BBD0;
    font-family:'Playfair Display',serif;
}
.info-box {
    background:#FFFDF9; border-radius:14px; padding:18px 20px;
    border:1px solid #F3D9E2; margin-bottom:16px;
}
.info-box-title {
    font-size:.8rem; font-weight:700; text-transform:uppercase;
    letter-spacing:.5px; color:#8D6E63; margin-bottom:10px;
    display:flex; align-items:center; gap:7px;
}
.info-box-title i { color:#E91E63; }
.info-box p { font-size:.93rem; line-height:1.75; color:#3E2723; margin:0; }
.detail-label { font-size:.78rem; font-weight:700; text-transform:uppercase; letter-spacing:.5px; color:#9E8E88; margin-bottom:4px; }
.action-row { display:flex; gap:12px; flex-wrap:wrap; margin-top:24px; padding-top:20px; border-top:1px solid #F3D9E2; }
.btn-action-cart {
    display:inline-flex; align-items:center; gap:8px;
    padding:13px 28px; border-radius:12px;
    background:linear-gradient(135deg,#E91E63,#C2185B);
    color:white !important; font-size:.93rem; font-weight:600;
    box-shadow:0 4px 14px rgba(233,30,99,.3); transition:all .25s ease;
}
.btn-action-cart:hover { opacity:.92; transform:translateY(-2px); box-shadow:0 8px 20px rgba(233,30,99,.4); color:white !important; }
.btn-action-browse {
    display:inline-flex; align-items:center; gap:8px;
    padding:13px 24px; border-radius:12px;
    background:#FFFDF9; border:1.5px solid #E8B4B8;
    color:#3E2723 !important; font-size:.93rem; font-weight:600; transition:all .25s ease;
}
.btn-action-browse:hover { background:#FFF0F5; color:#E91E63 !important; border-color:#E91E63; }
.feature-pill {
    display:inline-flex; align-items:center; gap:5px;
    padding:5px 12px; border-radius:20px; font-size:.78rem; font-weight:600;
}
@media(max-width:768px){ .details-card{padding:22px 16px;} .image-frame{height:260px;} }
</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

<!-- Page Hero -->
<div class="sd-page-hero">
    <div class="container">
        <span class="sd-section-subtitle">Artisan Showcase</span>
        <h1 class="font-serif">Product Details</h1>
    </div>
</div>

<div class="container py-5">
    <div class="details-wrapper">
        <a href="Show_Products.aspx" class="back-nav">
            <i class="bi bi-arrow-left"></i> Back to Cake Collection
        </a>

        <div class="details-card">
            <asp:DataList ID="DataList1" runat="server" Width="100%" RepeatLayout="Flow">
                <ItemTemplate>
                    <div class="row g-5 align-items-start">

                        <!-- Image Column -->
                        <div class="col-md-5">
                            <div class="image-frame">
                                <asp:Image ID="Image1" runat="server"
                                    ImageUrl='<%# Eval("Prod_Img") %>'
                                    AlternateText="Product Image" />
                            </div>
                            <!-- Feature Pills -->
                            <div class="d-flex flex-wrap gap-2 mt-3">
                                <span class="feature-pill" style="background:#E8F5E9; color:#2E7D32; border:1px solid #A5D6A7;">
                                    <i class="bi bi-circle-fill" style="font-size:.45rem;"></i> Fresh Baked Daily
                                </span>
                                <span class="feature-pill" style="background:#FFF0F5; color:#E91E63; border:1px solid #F8BBD0;">
                                    <i class="bi bi-award-fill"></i> Premium Quality
                                </span>
                                <span class="feature-pill" style="background:#E3F2FD; color:#1565C0; border:1px solid #90CAF9;">
                                    <i class="bi bi-truck"></i> Same Day Delivery
                                </span>
                            </div>
                        </div>

                        <!-- Info Column -->
                        <div class="col-md-7">
                            <div class="detail-label">SweetDelights Collection</div>
                            <h2 class="font-serif mb-3" style="font-size:1.9rem; color:#3E2723;">
                                <i class="bi bi-cake2 text-danger me-2"></i>Product Details
                            </h2>

                            <!-- Price -->
                            <div class="price-tag mb-4">
                                <i class="fa-solid fa-indian-rupee-sign"></i>
                                <asp:Label ID="Label1" runat="server"
                                    Text='<%# Eval("Prod_Price") == DBNull.Value ? "0.00" : Convert.ToDecimal(Eval("Prod_Price")).ToString("N2") %>'>
                                </asp:Label>
                            </div>

                            <!-- Rating -->
                            <div class="d-flex align-items-center gap-2 mb-4">
                                <div class="sd-rating">
                                    <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i>
                                </div>
                                <span class="text-muted small">5.0 · Verified Reviews</span>
                            </div>

                            <!-- Specifications -->
                            <div class="info-box">
                                <div class="info-box-title">
                                    <i class="bi bi-sliders"></i> Specifications &amp; Weight
                                </div>
                                <p>
                                    <asp:Label ID="Label2" runat="server" Text='<%# Eval("Prod_Config") %>'></asp:Label>
                                </p>
                            </div>

                            <!-- Description -->
                            <div class="info-box">
                                <div class="info-box-title">
                                    <i class="bi bi-file-earmark-text"></i> Culinary Description
                                </div>
                                <p>
                                    <asp:Label ID="Label3" runat="server" Text='<%# Eval("Prod_Desc") %>'></asp:Label>
                                </p>
                            </div>

                            <!-- Delivery Info -->
                            <div class="info-box" style="background:#E8F5E9; border-color:#A5D6A7;">
                                <div class="info-box-title" style="color:#2E7D32;"><i class="bi bi-truck"></i> Delivery Information</div>
                                <p class="text-muted small">Same-day delivery available for orders placed before 2 PM.
                                Refrigerated packaging ensures freshness. Free delivery on orders above ₹499.</p>
                            </div>

                            <!-- Action Buttons -->
                            <div class="action-row">
                                <a href="Add_to_Cart.aspx" class="btn-action-cart">
                                    <i class="bi bi-cart3"></i> View My Cart
                                </a>
                                <a href="Show_Products.aspx" class="btn-action-browse">
                                    <i class="bi bi-grid"></i> Browse More Cakes
                                </a>
                            </div>
                        </div>

                    </div>
                </ItemTemplate>
            </asp:DataList>
        </div>
    </div>
</div>

</asp:Content>
