<%@ Page Title="Add Product" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="Add_Products.aspx.cs" Inherits="Database_Connectivity.Add_Product" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminHead" runat="server">
<style>
.form-section { background:white; border-radius:20px; padding:36px; border:1px solid #F3D9E2; box-shadow:0 15px 40px rgba(183,110,121,.1); }
.sd-form-row { margin-bottom:22px; }
.sd-form-label { font-weight:600; color:#3E2723; font-size:.88rem; margin-bottom:7px; display:flex; align-items:center; gap:7px; }
.sd-form-label i { color:#E91E63; }
.sd-form-input, .sd-form-select {
    width:100%; padding:12px 16px;
    border:1.5px solid #F3D9E2; border-radius:12px;
    font-size:.93rem; color:#2D2424; background:#FFFDF9;
    transition:all .3s ease; font-family:'Poppins',sans-serif; box-sizing:border-box;
}
.sd-form-input:focus, .sd-form-select:focus { border-color:#E91E63; background:white; outline:none; box-shadow:0 0 0 4px rgba(233,30,99,.1); }
.sd-form-input.textarea { resize:vertical; min-height:100px; }
.btn-submit-form {
    width:100%; padding:14px; border:none; border-radius:12px;
    background:linear-gradient(135deg,#E91E63,#C2185B);
    color:white; font-size:1rem; font-weight:700;
    cursor:pointer; box-shadow:0 8px 22px rgba(233,30,99,.3);
    transition:all .3s ease; display:flex; align-items:center; justify-content:center; gap:10px;
}
.btn-submit-form:hover { opacity:.95; transform:translateY(-2px); box-shadow:0 12px 28px rgba(233,30,99,.42); }
.msg-banner { display:block; padding:12px 18px; border-radius:10px; font-weight:600; font-size:.9rem; margin-bottom:20px; }
.two-col { display:grid; grid-template-columns:1fr 1fr; gap:20px; }
@media(max-width:600px){ .two-col{grid-template-columns:1fr;} }
.form-hint { font-size:.78rem; color:#9E8E88; margin-top:4px; display:block; }
.preview-box {
    border:2px dashed #E8B4B8; border-radius:14px;
    background:#FFF0F5; padding:28px 20px;
    text-align:center; transition:all .3s ease;
}
.preview-box:hover { border-color:#E91E63; background:#FDE8EF; }
</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminContent" runat="server">

<!-- Breadcrumb -->
<div class="d-flex flex-wrap justify-content-between align-items-center mb-4">
    <div>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb sd-breadcrumb mb-1">
                <li class="breadcrumb-item"><a href="Admin_Dashboard.aspx">Dashboard</a></li>
                <li class="breadcrumb-item"><a href="Show_Products.aspx">Products</a></li>
                <li class="breadcrumb-item active text-danger">Add Product</li>
            </ol>
        </nav>
        <h2 class="font-serif text-dark mb-0">Add New Cake or Dessert Product</h2>
    </div>
    <a href="Show_Products.aspx" class="btn btn-sd-secondary mt-2 mt-md-0">
        <i class="bi bi-grid"></i> View All Products
    </a>
</div>

<div style="max-width:820px; margin:0 auto;">
    <div class="form-section">

        <!-- Title -->
        <div class="d-flex align-items-center justify-content-between mb-4 pb-3" style="border-bottom:1px solid #F3D9E2;">
            <div class="d-flex align-items-center gap-3">
                <div class="d-flex align-items-center justify-content-center rounded-circle"
                     style="width:52px;height:52px;background:#FCE4EC;">
                    <i class="bi bi-cake2 text-danger fs-4"></i>
                </div>
                <div>
                    <h4 class="font-serif mb-0">Add Product</h4>
                    <small class="text-muted">Fill in the details below to list a new dessert</small>
                </div>
            </div>
            <asp:HyperLink ID="ShowCompany" runat="server" NavigateUrl="~/Show_Company.aspx"
                CssClass="btn btn-sd-secondary btn-sm">
                <i class="bi bi-shop"></i> View Companies
            </asp:HyperLink>
        </div>

        <!-- Status Message -->
        <asp:Label ID="lblWelcome" runat="server" CssClass="msg-banner sd-alert sd-alert-info"></asp:Label>

        <!-- Company Selector -->
        <div class="sd-form-row">
            <label class="sd-form-label"><i class="bi bi-building-fill"></i> Select Company / Brand *</label>
            <asp:DropDownList ID="drpcompid" runat="server" AutoPostBack="True" CssClass="sd-form-select">
                <asp:ListItem>--- Select Company ---</asp:ListItem>
            </asp:DropDownList>
        </div>

        <!-- Product Name / Model -->
        <div class="sd-form-row">
            <label class="sd-form-label"><i class="bi bi-tag-fill"></i> Product Name / Model *</label>
            <asp:TextBox ID="txtmodel" runat="server" CssClass="sd-form-input"
                placeholder="e.g. Belgian Dark Chocolate Truffle Cake"></asp:TextBox>
        </div>

        <!-- Description -->
        <div class="sd-form-row">
            <label class="sd-form-label"><i class="bi bi-file-text-fill"></i> Product Description *</label>
            <asp:TextBox ID="txtdesc" runat="server" TextMode="MultiLine" Rows="4"
                CssClass="sd-form-input textarea"
                placeholder="Describe the flavours, ingredients, occasion suitability..."></asp:TextBox>
        </div>

        <!-- Weight & Price (two columns) -->
        <div class="two-col">
            <div class="sd-form-row">
                <label class="sd-form-label"><i class="bi bi-speedometer2"></i> Weight / Size</label>
                <asp:TextBox ID="txtweight" runat="server" CssClass="sd-form-input"
                    placeholder="e.g. 500g, 1kg, 2 lbs"></asp:TextBox>
            </div>
            <div class="sd-form-row">
                <label class="sd-form-label"><i class="fa-solid fa-indian-rupee-sign"></i> Price (₹) *</label>
                <asp:TextBox ID="txtprice" runat="server" CssClass="sd-form-input"
                    placeholder="e.g. 349.00"></asp:TextBox>
            </div>
        </div>

        <!-- Configuration / Specifications -->
        <div class="sd-form-row">
            <label class="sd-form-label"><i class="bi bi-sliders"></i> Configuration / Specifications</label>
            <asp:TextBox ID="txtconfig" runat="server" TextMode="MultiLine" Rows="3"
                CssClass="sd-form-input textarea"
                placeholder="e.g. Allergens: Dairy, Gluten | Serves: 8–10 | Storage: Refrigerate below 8°C"></asp:TextBox>
        </div>

        <!-- Image Upload -->
        <div class="sd-form-row">
            <label class="sd-form-label"><i class="bi bi-image-fill"></i> Product Image</label>
            <div class="preview-box">
                <i class="bi bi-cloud-arrow-up text-danger fs-1 mb-2 d-block"></i>
                <asp:FileUpload ID="imgUpload" runat="server" CssClass="sd-form-input" />
                <span class="form-hint mt-2">JPG / PNG / WEBP · Max 2MB · Recommended 800×600px</span>
            </div>
        </div>

        <!-- Submit -->
        <asp:Button ID="btnAdd" runat="server" Text="Add Product to Catalogue" CssClass="btn-submit-form"
            OnClick="btnAdd_Click" />

    </div>
</div>

</asp:Content>
