<%@ Page Title="User Registration & Staff Management" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="Insert.aspx.cs" Inherits="Database_Connectivity.insert" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminHead" runat="server">
<style>
.reg-card { background:white; border-radius:20px; padding:34px; border:1px solid #F3D9E2; box-shadow:0 15px 40px rgba(183,110,121,.1); }
.reg-title { text-align:center; padding-bottom:20px; border-bottom:1px solid #F3D9E2; margin-bottom:26px; }
.reg-title h3 { font-size:1.5rem; font-family:'Playfair Display',serif; color:#3E2723; margin:0; }
.reg-title p  { color:#786C68; font-size:.88rem; margin:6px 0 0; }
.sd-form-row { margin-bottom:20px; }
.sd-form-label { font-weight:600; color:#3E2723; font-size:.87rem; margin-bottom:7px; display:flex; align-items:center; gap:7px; }
.sd-form-label i { color:#E91E63; }
.sd-form-input, .sd-form-select {
    width:100%; padding:11px 15px;
    border:1.5px solid #F3D9E2; border-radius:10px;
    font-size:.9rem; color:#2D2424; background:#FFFDF9;
    transition:all .3s ease; font-family:'Poppins',sans-serif; box-sizing:border-box;
}
.sd-form-input:focus, .sd-form-select:focus { border-color:#E91E63; background:white; outline:none; box-shadow:0 0 0 4px rgba(233,30,99,.1); }
.btn-save {
    padding:13px 40px; border:none; border-radius:12px;
    background:linear-gradient(135deg,#E91E63,#C2185B);
    color:white; font-size:.95rem; font-weight:700;
    cursor:pointer; box-shadow:0 8px 22px rgba(233,30,99,.3);
    transition:all .3s ease; display:inline-flex; align-items:center; gap:8px;
}
.btn-save:hover { opacity:.95; transform:translateY(-2px); box-shadow:0 12px 28px rgba(233,30,99,.42); }
.radio-gender label { font-weight:500; color:#3E2723; cursor:pointer; }
.login-link-panel { text-align:center; padding:16px; color:#786C68; font-size:.87rem; background:#FFFDF9; border-radius:10px; border:1px solid #F3D9E2; margin-top:14px; }
.login-link-panel a { color:#E91E63; font-weight:600; }
.result-badge { display:block; padding:11px 16px; border-radius:10px; font-weight:600; font-size:.88rem; margin-bottom:16px; }

/* Staff Grid */
.staff-section { margin-top:40px; padding-top:30px; border-top:2px dashed #F8BBD0; }
.staff-section h4 { font-family:'Playfair Display',serif; color:#3E2723; display:flex; align-items:center; gap:10px; margin-bottom:18px; }
.staff-grid-wrap { overflow-x:auto; border-radius:14px; border:1px solid #F3D9E2; }
.staff-grid { width:100%; border-collapse:collapse; font-size:.83rem; }
.staff-grid th { background:linear-gradient(135deg,#FFF0F5,#FCE4EC); color:#3E2723; padding:12px; font-weight:700; text-align:center; border-bottom:2px solid #F8BBD0; white-space:nowrap; text-transform:uppercase; font-size:.78rem; letter-spacing:.4px; }
.staff-grid td { padding:11px 10px; border-bottom:1px solid #F7EFE8; text-align:center; vertical-align:middle; color:#2D2424; }
.staff-grid tr:nth-child(even) td { background:#FFFDF9; }
.staff-grid tr:hover td { background:#FFF0F5; }
.staff-grid img { object-fit:cover; border-radius:8px; border:1px solid #E8B4B8; }
.staff-grid a {
    display:inline-flex; align-items:center; gap:4px;
    padding:5px 11px; border-radius:7px; font-size:.78rem; font-weight:600;
    text-decoration:none; transition:all .2s ease; margin:1px;
}
.staff-grid a[id*="LinkButton1"] { background:linear-gradient(135deg,#B76E79,#8D6E63); color:white !important; }
.staff-grid a[id*="LinkButton2"] { background:linear-gradient(135deg,#E53935,#C62828); color:white !important; }
.staff-grid a:hover { opacity:.9; transform:translateY(-1px); }
.two-col { display:grid; grid-template-columns:1fr 1fr; gap:18px; }
@media(max-width:600px){ .two-col{grid-template-columns:1fr;} }
</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminContent" runat="server">

<!-- Breadcrumb -->
<div class="d-flex flex-wrap justify-content-between align-items-center mb-4">
    <div>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb sd-breadcrumb mb-1">
                <li class="breadcrumb-item"><a href="Admin_Dashboard.aspx">Dashboard</a></li>
                <li class="breadcrumb-item active text-danger">Staff &amp; User Management</li>
            </ol>
        </nav>
        <h2 class="font-serif text-dark mb-0">Staff &amp; Employee Records</h2>
    </div>
</div>

<div style="max-width:900px; margin:0 auto;">
    <div class="reg-card">

        <!-- Title -->
        <div class="reg-title">
            <div class="d-inline-flex align-items-center justify-content-center rounded-circle mb-3"
                 style="width:56px;height:56px;background:#FCE4EC;">
                <i class="bi bi-person-badge text-danger fs-3"></i>
            </div>
            <h3>User / Staff Registration</h3>
            <p>Register a new bakery staff member or customer account</p>
        </div>

        <!-- Result Label -->
        <asp:Label ID="lblResult" runat="server"
            CssClass="result-badge sd-alert sd-alert-info"
            Visible="false"></asp:Label>

        <!-- Form Grid -->
        <div class="two-col">
            <div class="sd-form-row">
                <label class="sd-form-label"><i class="bi bi-person-fill"></i> Username *</label>
                <asp:TextBox ID="txtusername" runat="server" CssClass="sd-form-input" placeholder="Enter username"></asp:TextBox>
            </div>
            <div class="sd-form-row">
                <label class="sd-form-label"><i class="bi bi-envelope-fill"></i> Email *</label>
                <asp:TextBox ID="txtemail" runat="server" TextMode="Email" CssClass="sd-form-input" placeholder="employee@sweetdelights.com"></asp:TextBox>
            </div>
        </div>

        <div class="sd-form-row">
            <label class="sd-form-label"><i class="bi bi-gender-ambiguous"></i> Gender</label>
            <asp:RadioButtonList ID="rdogen" runat="server" RepeatDirection="Horizontal" CssClass="radio-gender d-flex gap-4">
                <asp:ListItem>Male</asp:ListItem>
                <asp:ListItem>Female</asp:ListItem>
            </asp:RadioButtonList>
        </div>

        <div class="sd-form-row">
            <label class="sd-form-label"><i class="bi bi-lock-fill"></i> Password *</label>
            <asp:TextBox ID="txtpassword" runat="server" TextMode="Password" CssClass="sd-form-input" placeholder="••••••••"></asp:TextBox>
        </div>

        <div class="two-col">
            <div class="sd-form-row">
                <label class="sd-form-label"><i class="bi bi-geo-alt-fill"></i> City</label>
                <asp:DropDownList ID="drpcity" runat="server" CssClass="sd-form-select">
                    <asp:ListItem>--- Select City ---</asp:ListItem>
                    <asp:ListItem>Rajkot</asp:ListItem>
                    <asp:ListItem>Bhuj</asp:ListItem>
                    <asp:ListItem>Botad</asp:ListItem>
                    <asp:ListItem>Ahmedabad</asp:ListItem>
                    <asp:ListItem>Surat</asp:ListItem>
                    <asp:ListItem>Vadodara</asp:ListItem>
                </asp:DropDownList>
            </div>
            <div class="sd-form-row">
                <label class="sd-form-label"><i class="bi bi-phone-fill"></i> Mobile</label>
                <asp:TextBox ID="txtmbl" runat="server" CssClass="sd-form-input" placeholder="10-digit mobile number"></asp:TextBox>
            </div>
        </div>

        <div class="sd-form-row">
            <label class="sd-form-label"><i class="bi bi-geo-fill"></i> Address</label>
            <asp:TextBox ID="txtaddress" runat="server" TextMode="MultiLine" Rows="3"
                CssClass="sd-form-input" placeholder="Full residential address..."></asp:TextBox>
        </div>

        <div class="sd-form-row">
            <label class="sd-form-label"><i class="bi bi-image-fill"></i> Profile Photo</label>
            <asp:FileUpload ID="imgupload" runat="server" CssClass="sd-form-input" />
            <small class="text-muted mt-1 d-block">JPG/PNG · Max 1MB</small>
        </div>

        <div class="text-center mt-3">
            <asp:Button ID="Save_btn" runat="server" Text="Save Staff Record"
                CssClass="btn-save" OnClick="Save_btn_Click" />
        </div>

        <asp:Panel ID="pnlLoginLink" runat="server" CssClass="login-link-panel">
            Already have an account?
            <asp:HyperLink ID="hlLogin" runat="server" NavigateUrl="~/Login.aspx">Login here</asp:HyperLink>
        </asp:Panel>

        <!-- Staff Grid -->
        <asp:Panel ID="pnlAdminGrid" runat="server" CssClass="staff-section">
            <h4>
                <i class="bi bi-people-fill text-danger"></i>
                <asp:Label ID="lblWelcome" runat="server" Text="All Staff Records"></asp:Label>
            </h4>
            <div class="staff-grid-wrap">
                <asp:GridView ID="GridView1" runat="server"
                    AutoGenerateColumns="False"
                    CssClass="staff-grid"
                    GridLines="None"
                    OnRowCommand="GridView1_RowCommand">
                    <Columns>
                        <asp:TemplateField HeaderText="ID">
                            <ItemTemplate><asp:Label ID="Label9" runat="server" Text='<%# Eval("Id") %>'></asp:Label></ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Name">
                            <ItemTemplate><asp:Label ID="Label10" runat="server" CssClass="fw-bold" Text='<%# Eval("Name") %>'></asp:Label></ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Gender">
                            <ItemTemplate><asp:Label ID="Label11" runat="server" Text='<%# Eval("Gender") %>'></asp:Label></ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Email">
                            <ItemTemplate><asp:Label ID="Label12" runat="server" Text='<%# Eval("Email") %>'></asp:Label></ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="City">
                            <ItemTemplate>
                                <span class="badge" style="background:#FFF0F5;color:#E91E63;border:1px solid #F8BBD0;font-size:.75rem;">
                                    <asp:Label ID="Label13" runat="server" Text='<%# Eval("City") %>'></asp:Label>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Address">
                            <ItemTemplate><asp:Label ID="Label14" runat="server" Text='<%# Eval("Address") %>'></asp:Label></ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Mobile">
                            <ItemTemplate><asp:Label ID="Label15" runat="server" Text='<%# Eval("Mobile") %>'></asp:Label></ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Photo">
                            <ItemTemplate>
                                <asp:Image ID="Image1" runat="server" Height="46" Width="46" ImageUrl='<%# Eval("Image") %>' />
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Edit">
                            <ItemTemplate>
                                <asp:LinkButton ID="LinkButton1" runat="server"
                                    CommandArgument='<%# Eval("Id") %>' CommandName="cmd_edt">
                                    <i class="bi bi-pencil-square"></i> Edit
                                </asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Delete">
                            <ItemTemplate>
                                <asp:LinkButton ID="LinkButton2" runat="server"
                                    CommandArgument='<%# Eval("Id") %>' CommandName="cmd_dlt"
                                    OnClientClick="return confirm('Delete this staff record?');">
                                    <i class="bi bi-trash3"></i> Delete
                                </asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </asp:Panel>

    </div>
</div>

</asp:Content>
