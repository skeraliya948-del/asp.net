<%@ Page Title="Order Confirmation" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="My_Orders.aspx.cs" Inherits="Database_Connectivity.My_Orders" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
<style>
.checkout-layout { display:grid; grid-template-columns:1fr 350px; gap:28px; align-items:start; }
@media(max-width:991px){ .checkout-layout{grid-template-columns:1fr;} }

.checkout-card {
    background:white; border-radius:18px; padding:28px;
    border:1px solid #F3D9E2; box-shadow:0 10px 28px rgba(183,110,121,.1);
    margin-bottom:20px;
}
.section-head {
    display:flex; align-items:center; gap:10px;
    font-size:1rem; font-family:'Playfair Display',serif;
    font-weight:700; color:#3E2723;
    margin-bottom:18px; padding-bottom:12px;
    border-bottom:1px solid #F8BBD0;
}
.section-head i { color:#E91E63; font-size:1.1rem; }
.form-label-sd { font-size:.82rem; font-weight:600; color:#3E2723; margin-bottom:5px; display:block; }
.form-input-sd {
    width:100%; padding:11px 14px;
    border:1.5px solid #F3D9E2; border-radius:10px;
    font-size:.88rem; background:#FFFDF9; color:#2D2424;
    outline:none; transition:all .25s ease;
    font-family:'Poppins',sans-serif; box-sizing:border-box;
}
.form-input-sd:focus { border-color:#E91E63; background:white; box-shadow:0 0 0 3px rgba(233,30,99,.1); }
.form-input-sd[readonly] { background:#F7EFE8; color:#5D4037; font-weight:600; }
.back-link { display:inline-flex; align-items:center; gap:7px; color:#E91E63; font-weight:600; text-decoration:none; margin-bottom:22px; transition:all .2s ease; }
.back-link:hover { color:#C2185B; transform:translateX(-3px); }

/* Items Grid */
.items-table-wrap { overflow-x:auto; border-radius:12px; border:1px solid #F3D9E2; margin-top:14px; }
.items-table { width:100%; border-collapse:collapse; font-size:.85rem; }
.items-table th { background:#FFF0F5; color:#3E2723; padding:12px; font-weight:700; border-bottom:2px solid #F8BBD0; }
.items-table td { padding:11px 12px; border-bottom:1px solid #F7EFE8; vertical-align:middle; }
.items-table img { border-radius:10px; border:1px solid #E8B4B8; object-fit:cover; }

/* Summary Panel */
.summary-card {
    background:linear-gradient(135deg,#FFFDF9,#FFF0F5);
    border:1px solid #F8BBD0; border-radius:18px; padding:26px;
    box-shadow:0 10px 25px rgba(183,110,121,.1);
    position:sticky; top:100px;
}
.sum-row { display:flex; justify-content:space-between; align-items:center; margin-bottom:12px; color:#5D4037; font-size:.88rem; }
.sum-row strong { color:#3E2723; }
.sum-total {
    display:flex; justify-content:space-between; align-items:center;
    padding-top:14px; margin-top:14px; border-top:2px dashed #F8BBD0;
    font-size:1.1rem; font-weight:800; color:#3E2723; font-family:'Playfair Display',serif;
}
.btn-place {
    display:block; width:100%; padding:15px;
    border:none; border-radius:12px;
    background:linear-gradient(135deg,#E91E63,#C2185B);
    color:white; font-size:.95rem; font-weight:700;
    cursor:pointer; box-shadow:0 8px 22px rgba(233,30,99,.3);
    transition:all .3s ease; text-align:center; margin-top:18px;
}
.btn-place:hover { opacity:.95; transform:translateY(-2px); box-shadow:0 12px 28px rgba(233,30,99,.42); }
.radio-pay .form-check-label { font-weight:600; color:#3E2723; cursor:pointer; }
.payment-option {
    border:1.5px solid #F3D9E2; border-radius:10px; padding:12px 16px;
    margin-bottom:10px; cursor:pointer; transition:all .25s ease;
    display:flex; align-items:center; gap:12px;
}
.payment-option:hover { border-color:#E91E63; background:#FFF0F5; }
.payment-option.selected { border-color:#E91E63; background:#FFF0F5; }
.error-banner { display:block; padding:11px 16px; border-radius:10px; font-weight:600; font-size:.88rem; margin-bottom:18px; background:#FFEBEE; color:#C62828; border:1px solid #FFCDD2; }
</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

<!-- Page Hero -->
<div class="sd-page-hero">
    <div class="container">
        <span class="sd-section-subtitle">Checkout Finalization</span>
        <h1 class="font-serif">Order Confirmation &amp; Dispatch</h1>
    </div>
</div>

<div class="container py-5">
    <a href="Add_to_Cart.aspx" class="back-link"><i class="bi bi-arrow-left"></i> Back to Cart</a>

    <asp:Label ID="lblMessage" runat="server" CssClass="error-banner" Visible="false"></asp:Label>

    <div class="checkout-layout">

        <!-- Left Column -->
        <div>
            <!-- Customer Details -->
            <div class="checkout-card">
                <div class="section-head"><i class="bi bi-file-earmark-person-fill"></i> Customer &amp; Order Details</div>
                <div class="row g-3">
                    <div class="col-sm-6">
                        <label class="form-label-sd">Order No</label>
                        <asp:TextBox ID="txtordno" runat="server" ReadOnly="true" CssClass="form-input-sd"></asp:TextBox>
                    </div>
                    <div class="col-sm-6">
                        <label class="form-label-sd">Order Date</label>
                        <asp:TextBox ID="txtorddate" runat="server" ReadOnly="true" CssClass="form-input-sd"></asp:TextBox>
                    </div>
                    <div class="col-12">
                        <label class="form-label-sd">Customer Name</label>
                        <asp:TextBox ID="txtcustname" runat="server" ReadOnly="true" CssClass="form-input-sd"></asp:TextBox>
                    </div>
                    <div class="col-sm-6">
                        <label class="form-label-sd">Email</label>
                        <asp:TextBox ID="txtemail" runat="server" ReadOnly="true" CssClass="form-input-sd"></asp:TextBox>
                    </div>
                    <div class="col-sm-6">
                        <label class="form-label-sd">Mobile</label>
                        <asp:TextBox ID="txtmobile" runat="server" ReadOnly="true" CssClass="form-input-sd"></asp:TextBox>
                    </div>
                </div>
            </div>

            <!-- Delivery Address -->
            <div class="checkout-card">
                <div class="section-head"><i class="bi bi-geo-alt-fill"></i> Delivery &amp; Shipping Address</div>
                <label class="form-label-sd">Full Delivery Address *</label>
                <asp:TextBox ID="txtaddress" runat="server" TextMode="MultiLine" Rows="3"
                    CssClass="form-input-sd" placeholder="House/Flat no, Street, Landmark, City, Pincode..."></asp:TextBox>
            </div>

            <!-- Order Items -->
            <div class="checkout-card">
                <div class="section-head"><i class="bi bi-bag-check-fill"></i> Items in This Order</div>
                <div class="items-table-wrap">
                    <asp:GridView ID="GridView1" runat="server"
                        AutoGenerateColumns="False"
                        CssClass="items-table"
                        GridLines="None"
                        EmptyDataText="Your cart is empty. Add items before checkout.">
                        <Columns>
                            <asp:TemplateField HeaderText="Image">
                                <ItemTemplate>
                                    <asp:Image ID="Image1" runat="server" ImageUrl='<%# Eval("Prod_Img") %>' Width="65px" Height="65px" />
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:BoundField DataField="Prod_Name"  HeaderText="Product" />
                            <asp:BoundField DataField="Quentity"   HeaderText="Qty" />
                            <asp:TemplateField HeaderText="Price">
                                <ItemTemplate><i class="fa-solid fa-indian-rupee-sign text-muted me-1"></i><%# Eval("Prod_Price","{0:0.00}") %></ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Total">
                                <ItemTemplate><strong class="text-danger"><i class="fa-solid fa-indian-rupee-sign me-1"></i><%# Eval("Total","{0:0.00}") %></strong></ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </div>

        <!-- Right: Summary & Payment -->
        <div>
            <div class="summary-card">
                <div class="section-head"><i class="bi bi-receipt-cutoff"></i> Payment &amp; Summary</div>

                <div class="sum-row"><span>Subtotal</span>
                    <span><i class="fa-solid fa-indian-rupee-sign text-muted me-1"></i>
                        <asp:TextBox ID="txtsubtotal" runat="server" ReadOnly="true" CssClass="form-input-sd d-inline" style="width:100px;text-align:right;padding:5px 8px;"></asp:TextBox>
                    </span>
                </div>
                <div class="sum-row"><span>Delivery Fee</span>
                    <span><i class="fa-solid fa-indian-rupee-sign text-muted me-1"></i>
                        <asp:TextBox ID="txtdelcharge" runat="server" ReadOnly="true" CssClass="form-input-sd d-inline" style="width:100px;text-align:right;padding:5px 8px;"></asp:TextBox>
                    </span>
                </div>
                <div class="sum-total">
                    <span>Grand Total</span>
                    <span class="text-danger"><i class="fa-solid fa-indian-rupee-sign me-1"></i>
                        <asp:TextBox ID="txtgrandtotal" runat="server" ReadOnly="true" CssClass="form-input-sd d-inline fw-bold" style="width:110px;text-align:right;padding:5px 8px;font-size:1.1rem;color:#D81B60;"></asp:TextBox>
                    </span>
                </div>

                <hr style="border-color:#F8BBD0; margin:16px 0;" />

                <!-- Payment Method -->
                <div class="mb-3">
                    <label class="form-label-sd mb-3"><i class="bi bi-credit-card-fill text-danger me-1"></i> Payment Method</label>
                    <asp:RadioButtonList ID="rblpay" runat="server"
                        RepeatDirection="Vertical"
                        AutoPostBack="true"
                        CssClass="radio-pay"
                        OnSelectedIndexChanged="rblpay_SelectedIndexChanged">
                        <asp:ListItem Value="Cash" Selected="True">💵 Cash on Delivery</asp:ListItem>
                        <asp:ListItem Value="Banking">🏦 Net Banking / UPI</asp:ListItem>
                    </asp:RadioButtonList>
                </div>

                <div class="row g-2 mb-3">
                    <div class="col-6">
                        <label class="form-label-sd">Pay Status</label>
                        <asp:TextBox ID="txtpaystatus" runat="server" ReadOnly="true" CssClass="form-input-sd text-center" style="font-size:.8rem;padding:7px;"></asp:TextBox>
                    </div>
                    <div class="col-6">
                        <label class="form-label-sd">Order Status</label>
                        <asp:TextBox ID="txtorderstatus" runat="server" ReadOnly="true" CssClass="form-input-sd text-center" style="font-size:.8rem;padding:7px;"></asp:TextBox>
                    </div>
                </div>

                <asp:Button ID="btn_place" runat="server"
                    Text="✅ Confirm & Place Order"
                    CssClass="btn-place"
                    OnClick="btn_place_Click" />

                <div class="d-flex justify-content-center gap-3 mt-3">
                    <small class="text-muted d-flex align-items-center gap-1"><i class="bi bi-lock-fill text-success"></i> Secure Checkout</small>
                    <small class="text-muted d-flex align-items-center gap-1"><i class="bi bi-shield-check text-success"></i> Encrypted</small>
                </div>
            </div>
        </div>

    </div>
</div>

</asp:Content>
