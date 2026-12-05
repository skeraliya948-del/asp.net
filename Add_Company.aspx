<%@ Page Title="Add Company" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="Add_Company.aspx.cs" Inherits="Database_Connectivity.Add_Company" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminHead" runat="server">
<style>
.form-section { background:white; border-radius:20px; padding:36px; border:1px solid #F3D9E2; box-shadow:0 15px 40px rgba(183,110,121,.1); }
.sd-form-row { margin-bottom:22px; }
.sd-form-label { font-weight:600; color:#3E2723; font-size:.88rem; margin-bottom:7px; display:flex; align-items:center; gap:7px; }
.sd-form-label i { color:#E91E63; }
.sd-form-input {
    width:100%; padding:12px 16px;
    border:1.5px solid #F3D9E2; border-radius:12px;
    font-size:.93rem; color:#2D2424; background:#FFFDF9;
    transition:all .3s ease; font-family:'Poppins',sans-serif; box-sizing:border-box;
}
.sd-form-input:focus { border-color:#E91E63; background:white; outline:none; box-shadow:0 0 0 4px rgba(233,30,99,.1); }
.sd-form-input.textarea { resize:vertical; min-height:110px; }
.btn-submit-form {
    width:100%; padding:14px; border:none; border-radius:12px;
    background:linear-gradient(135deg,#E91E63,#C2185B);
    color:white; font-size:1rem; font-weight:700;
    cursor:pointer; box-shadow:0 8px 22px rgba(233,30,99,.3);
    transition:all .3s ease; display:flex; align-items:center; justify-content:center; gap:10px;
}
.btn-submit-form:hover { opacity:.95; transform:translateY(-2px); box-shadow:0 12px 28px rgba(233,30,99,.42); }
.msg-banner { display:block; padding:12px 18px; border-radius:10px; font-weight:600; font-size:.9rem; margin-bottom:20px; }
.file-input-wrap { position:relative; }
.file-input-wrap input[type=file] { width:100%; padding:10px 14px; border:1.5px dashed #E8B4B8; border-radius:12px; background:#FFF0F5; cursor:pointer; }
.products-link-btn {
    display:inline-flex; align-items:center; gap:7px;
    padding:10px 20px; border-radius:10px;
    background:linear-gradient(135deg,#B76E79,#8D6E63);
    color:white !important; font-weight:600; font-size:.88rem;
    box-shadow:0 4px 12px rgba(183,110,121,.25); transition:all .3s ease;
}
.products-link-btn:hover { transform:translateY(-2px); box-shadow:0 6px 18px rgba(183,110,121,.35); color:white !important; }
</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminContent" runat="server">

<!-- Breadcrumb -->
<div class="d-flex flex-wrap justify-content-between align-items-center mb-4">
    <div>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb sd-breadcrumb mb-1">
                <li class="breadcrumb-item"><a href="Admin_Dashboard.aspx">Dashboard</a></li>
                <li class="breadcrumb-item"><a href="Show_Company.aspx">Companies</a></li>
                <li class="breadcrumb-item active text-danger">Add Company</li>
            </ol>
        </nav>
        <h2 class="font-serif text-dark mb-0">Onboard New Bakery Company</h2>
    </div>
    <a href="Show_Company.aspx" class="btn btn-sd-secondary mt-2 mt-md-0">
        <i class="bi bi-list-ul"></i> View All Companies
    </a>
</div>

<div style="max-width:720px; margin:0 auto;">
    <div class="form-section">

        <!-- Title -->
        <div class="text-center mb-4 pb-3" style="border-bottom:1px solid #F3D9E2;">
            <div class="d-inline-flex align-items-center justify-content-center rounded-circle mb-3"
                 style="width:60px;height:60px;background:#FCE4EC;">
                <i class="bi bi-building-add text-danger fs-3"></i>
            </div>
            <h3 class="font-serif mb-1">Add New Company</h3>
            <p class="text-muted small mb-0">Register a new bakery partner or confectionery brand</p>
        </div>

        <!-- Status Message -->
        <asp:Label ID="lblresult" runat="server" CssClass="msg-banner sd-alert sd-alert-info"></asp:Label>

        <!-- Link to Products -->
        <div class="text-center mb-4">
            <asp:LinkButton ID="LinkButton1" runat="server" CssClass="products-link-btn" OnClick="LinkButton1_Click1">
                <i class="bi bi-cake2"></i> Go to Add Products
            </asp:LinkButton>
        </div>

        <!-- Company Name -->
        <div class="sd-form-row">
            <label class="sd-form-label"><i class="bi bi-shop"></i> Company Name *</label>
            <asp:TextBox ID="txtnm" runat="server" CssClass="sd-form-input" placeholder="e.g. La Patisserie Française"></asp:TextBox>
        </div>

        <!-- Owner Name -->
        <div class="sd-form-row">
            <label class="sd-form-label"><i class="bi bi-person-fill"></i> Owner / Contact Name *</label>
            <asp:TextBox ID="txtonm" runat="server" CssClass="sd-form-input" placeholder="e.g. Chef Marie Dupont"></asp:TextBox>
        </div>

        <!-- Email -->
        <div class="sd-form-row">
            <label class="sd-form-label"><i class="bi bi-envelope-fill"></i> Email Address *</label>
            <asp:TextBox ID="txteml" runat="server" TextMode="Email" CssClass="sd-form-input" placeholder="partner@sweetdelights.com"></asp:TextBox>
        </div>

        <!-- Address -->
        <div class="sd-form-row">
            <label class="sd-form-label"><i class="bi bi-geo-alt-fill"></i> Business Address</label>
            <asp:TextBox ID="txtadd" runat="server" TextMode="MultiLine" Rows="3"
                CssClass="sd-form-input textarea" placeholder="Enter full business address..."></asp:TextBox>
        </div>

        <!-- Image Upload -->
        <div class="sd-form-row">
            <label class="sd-form-label"><i class="bi bi-image-fill"></i> Company / Brand Cover Image</label>
            <div class="file-input-wrap">
                <asp:FileUpload ID="imgUpload" runat="server" CssClass="sd-form-input" />
            </div>
            <small class="text-muted mt-1 d-block">Recommended: 800×500px JPG/PNG. Max 2MB.</small>
        </div>

        <!-- Submit -->
        <asp:Button ID="add_comp_btn" runat="server" Text="Add Company" CssClass="btn-submit-form"
            OnClick="add_comp_btn_Click" />

    </div>
</div>

</asp:Content>
