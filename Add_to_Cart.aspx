<%@ Page Title="Shopping Cart" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Add_to_Cart.aspx.cs" Inherits="Database_Connectivity.Add_To_Cart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
<style>
.cart-layout { display:grid; grid-template-columns:1fr 340px; gap:28px; align-items:start; }
@media(max-width:991px){ .cart-layout{grid-template-columns:1fr;} }

/* Cart Items Panel */
.cart-panel {
    background:white; border-radius:20px; padding:32px;
    border:1px solid #F3D9E2; box-shadow:0 15px 40px rgba(183,110,121,.1);
}
.cart-panel-title { font-size:1.4rem; font-family:'Playfair Display',serif; color:#3E2723; font-weight:700; display:flex; align-items:center; gap:10px; padding-bottom:18px; border-bottom:1px solid #F8BBD0; margin-bottom:22px; }
.msg-banner { display:block; padding:12px 18px; border-radius:10px; font-weight:600; font-size:.9rem; margin-bottom:20px; background:#FFF0F5; color:#D81B60; border:1px solid #F8BBD0; }

/* Cart Table */
.cart-table-wrap { width:100%; overflow-x:auto; border-radius:14px; border:1px solid #F3D9E2; }
.cart-table { width:100%; min-width:700px; border-collapse:collapse; }
.cart-table th {
    background:linear-gradient(135deg,#FFF0F5,#FCE4EC);
    color:#3E2723; padding:14px 14px; text-align:center;
    font-size:.86rem; font-weight:700; border-bottom:2px solid #F8BBD0;
    text-transform:uppercase; letter-spacing:.4px;
}
.cart-table td { padding:14px 12px; text-align:center; border-bottom:1px solid #F7EFE8; font-size:.93rem; vertical-align:middle; color:#2D2424; }
.cart-table tr:hover td { background:#FFF9FA; }
.prod-img { width:80px !important; height:80px !important; object-fit:cover; border-radius:12px; border:1px solid #E8B4B8; box-shadow:0 3px 8px rgba(183,110,121,.15); }
.prod-name-cell { font-weight:600; color:#3E2723; font-size:.93rem; }
.price-cell { font-weight:700; color:#D81B60; font-family:'Playfair Display',serif; }
.qty-badge { display:inline-block; padding:5px 16px; background:#FFF0F5; border:1px solid #F8BBD0; border-radius:20px; font-weight:700; color:#3E2723; font-size:.9rem; }
.qty-dropdown { padding:7px 12px; border:1.5px solid #E8B4B8; border-radius:8px; background:#FFFDF9; color:#2D2424; font-weight:600; outline:none; font-family:'Poppins',sans-serif; }
.qty-dropdown:focus { border-color:#E91E63; box-shadow:0 0 0 3px rgba(233,30,99,.12); }

/* GridView buttons */
.cart-table input[type=submit],
.cart-table input[type=button],
.cart-table button,
.cart-table a[id*="btnRemove"],
.cart-table a[href*="Edit"],
.cart-table a[href*="Update"],
.cart-table a[href*="Cancel"] {
    padding:7px 14px; border:none; border-radius:8px;
    background:linear-gradient(135deg,#B76E79,#8D6E63);
    color:white !important; cursor:pointer; font-weight:600;
    font-size:.82rem; text-decoration:none;
    display:inline-block; box-shadow:0 3px 8px rgba(183,110,121,.2);
    transition:all .25s ease;
}
.cart-table input[value="Remove"],
.cart-table a[id*="btnRemove"] {
    background:linear-gradient(135deg,#E53935,#C62828) !important;
    box-shadow:0 3px 8px rgba(229,57,53,.25) !important;
}
.cart-table input[type=submit]:hover,
.cart-table a[href*="Edit"]:hover,
.cart-table a[href*="Update"]:hover { opacity:.9; transform:translateY(-1px); }

/* Order Summary */
.order-summary-panel {
    background:white; border-radius:20px; padding:28px;
    border:1px solid #F3D9E2; box-shadow:0 15px 40px rgba(183,110,121,.1);
    position:sticky; top:100px;
}
.summary-title { font-size:1.15rem; font-family:'Playfair Display',serif; color:#3E2723; font-weight:700; padding-bottom:16px; border-bottom:1px solid #F8BBD0; margin-bottom:18px; }
.summary-row { display:flex; justify-content:space-between; align-items:center; margin-bottom:12px; color:#786C68; font-size:.9rem; }
.summary-row strong { color:#3E2723; }
.summary-total { display:flex; justify-content:space-between; align-items:center; padding-top:14px; margin-top:14px; border-top:2px dashed #F8BBD0; font-size:1.2rem; font-weight:800; color:#3E2723; font-family:'Playfair Display',serif; }
.total-label-text { font-size:1.3rem; font-family:'Playfair Display',serif; font-weight:800; color:#3E2723; }
.btn-checkout {
    display:block; width:100%; padding:15px;
    border:none; border-radius:14px;
    background:linear-gradient(135deg,#E91E63,#C2185B);
    color:white; font-size:1rem; font-weight:700;
    cursor:pointer; box-shadow:0 8px 22px rgba(233,30,99,.3);
    transition:all .3s ease; text-align:center; margin-top:18px;
}
.btn-checkout:hover { opacity:.95; transform:translateY(-2px); box-shadow:0 12px 28px rgba(233,30,99,.42); }
.promo-box { background:#FFFDF9; border:1px solid #F3D9E2; border-radius:12px; padding:14px; margin-top:16px; }
.promo-box label { font-size:.8rem; font-weight:600; color:#786C68; margin-bottom:6px; display:block; }
.promo-input { width:100%; padding:9px 12px; border:1.5px solid #E8B4B8; border-radius:8px; font-size:.85rem; background:#fff; outline:none; font-family:'Poppins',sans-serif; }
.promo-input:focus { border-color:#E91E63; }
.secure-badges { display:flex; align-items:center; justify-content:center; gap:14px; margin-top:14px; }
.secure-badges span { font-size:.75rem; color:#9E8E88; display:flex; align-items:center; gap:4px; }
.secure-badges i { color:#2E7D32; }
</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

<!-- Page Hero -->
<div class="sd-page-hero">
    <div class="container">
        <span class="sd-section-subtitle">Your Sweet Selection</span>
        <h1 class="font-serif">Shopping Cart &amp; Checkout</h1>
    </div>
</div>

<div class="container py-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <a href="Show_Products.aspx" class="text-danger fw-semibold text-decoration-none d-flex align-items-center gap-2">
            <i class="bi bi-arrow-left"></i> Continue Shopping
        </a>
        <span class="text-muted small"><i class="bi bi-lock-fill text-success me-1"></i> Secure SSL Checkout</span>
    </div>

    <div class="cart-layout">

        <!-- Left: Cart Items -->
        <div>
            <div class="cart-panel">
                <div class="cart-panel-title">
                    <i class="bi bi-cart3 text-danger"></i> My Cart Items
                </div>

                <asp:Label ID="Label5" runat="server" CssClass="msg-banner"></asp:Label>

                <div class="cart-table-wrap">
                    <asp:GridView ID="GridView1" runat="server"
                        CssClass="cart-table"
                        AutoGenerateColumns="False"
                        DataKeyNames="Prod_Id"
                        GridLines="None"
                        OnRowCommand="GridView1_RowCommand"
                        OnRowEditing="GridView1_RowEditing"
                        OnRowUpdating="GridView1_RowUpdating">
                        <Columns>
                            <asp:TemplateField HeaderText="ID">
                                <ItemTemplate>
                                    <asp:Label ID="Label6" runat="server" Text='<%# Eval("Prod_Id") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Image">
                                <ItemTemplate>
                                    <asp:Image ID="Image1" runat="server" CssClass="prod-img" ImageUrl='<%# Eval("Prod_Img") %>' />
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Product">
                                <ItemTemplate>
                                    <asp:Label ID="Label2" runat="server" CssClass="prod-name-cell" Text='<%# Eval("Prod_Model") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Price">
                                <ItemTemplate>
                                    <span class="price-cell">
                                        <i class="fa-solid fa-indian-rupee-sign me-1"></i>
                                        <asp:Label ID="Label3" runat="server"
                                            Text='<%# Eval("Prod_Price") == DBNull.Value ? "0.00" : Convert.ToDecimal(Eval("Prod_Price")).ToString("N2") %>'>
                                        </asp:Label>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Qty">
                                <ItemTemplate>
                                    <asp:Label ID="Label4" runat="server" CssClass="qty-badge" Text='<%# Eval("Quentity") %>'></asp:Label>
                                </ItemTemplate>
                                <EditItemTemplate>
                                    <asp:DropDownList ID="DropDownList1" runat="server" CssClass="qty-dropdown">
                                        <asp:ListItem Value="1">1</asp:ListItem>
                                        <asp:ListItem Value="2">2</asp:ListItem>
                                        <asp:ListItem Value="3">3</asp:ListItem>
                                        <asp:ListItem Value="4">4</asp:ListItem>
                                        <asp:ListItem Value="5">5</asp:ListItem>
                                        <asp:ListItem Value="6">6</asp:ListItem>
                                    </asp:DropDownList>
                                </EditItemTemplate>
                            </asp:TemplateField>
                            <asp:CommandField HeaderText="Update Qty" ShowEditButton="True" />
                            <asp:TemplateField HeaderText="Remove">
                                <ItemTemplate>
                                    <asp:Button ID="btnRemove" runat="server" Text="Remove"
                                        CommandName="cmd_remove" CommandArgument='<%# Eval("Cart_Id") %>' />
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                        <EmptyDataTemplate>
                            <div class="text-center py-5">
                                <i class="bi bi-cart-x" style="font-size:4rem; color:#F3D9E2;"></i>
                                <h4 class="font-serif text-muted mt-3">Your Cart is Empty</h4>
                                <p class="text-muted">Add some delicious cakes to get started!</p>
                                <a href="Show_Products.aspx" class="btn btn-sd-primary mt-2">
                                    <i class="bi bi-bag-plus"></i> Browse Cakes
                                </a>
                            </div>
                        </EmptyDataTemplate>
                    </asp:GridView>
                </div>
            </div>
        </div>

        <!-- Right: Order Summary -->
        <div>
            <div class="order-summary-panel">
                <div class="summary-title"><i class="bi bi-receipt text-danger me-2"></i>Order Summary</div>

                <asp:Label ID="grand_total" runat="server" CssClass="total-label-text d-block mb-3"></asp:Label>

                <div class="summary-row">
                    <span>Subtotal</span>
                    <strong>Calculated on checkout</strong>
                </div>
                <div class="summary-row">
                    <span>Delivery</span>
                    <strong class="text-success">FREE on orders ₹499+</strong>
                </div>
                <div class="summary-row">
                    <span>Discount</span>
                    <strong class="text-danger">Use code: SWEET15</strong>
                </div>

                <!-- Promo Code -->
                <div class="promo-box">
                    <label><i class="bi bi-tag-fill text-danger me-1"></i> Promo Code</label>
                    <div class="d-flex gap-2">
                        <input type="text" id="txtCouponCode" class="promo-input" placeholder="SWEET15" />
                        <button type="button" id="btnApplyCoupon" class="btn btn-sd-primary btn-sm">Apply</button>
                    </div>
                </div>

                <!-- Checkout -->
                <asp:Button ID="btnCheckout" runat="server" Text="Proceed to Checkout →"
                    CssClass="btn-checkout" OnClick="btnCheckout_Click" />

                <!-- Trust Badges -->
                <div class="secure-badges">
                    <span><i class="bi bi-shield-check-fill"></i> Secure</span>
                    <span><i class="bi bi-lock-fill"></i> Encrypted</span>
                    <span><i class="bi bi-award-fill"></i> Trusted</span>
                </div>
            </div>
        </div>

    </div>
</div>

</asp:Content>
