<%@ Page Title="Contact Us" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="SweetDelights.Contact" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
<style>
.info-card {
    background:white; border-radius:16px; padding:24px;
    border:1px solid #F3D9E2; box-shadow:0 6px 18px rgba(183,110,121,.07); height:100%;
    transition:all .3s ease;
}
.info-card:hover { transform:translateY(-4px); box-shadow:0 12px 28px rgba(183,110,121,.14); }
.info-icon {
    width:52px; height:52px; border-radius:14px;
    background:#FCE4EC; color:#E91E63;
    display:flex; align-items:center; justify-content:center;
    font-size:1.4rem; margin-bottom:14px;
}
.sd-form-row { margin-bottom:18px; }
.sd-form-label { font-weight:600; color:#3E2723; font-size:.87rem; margin-bottom:6px; display:block; }
.sd-form-input {
    width:100%; padding:11px 15px;
    border:1.5px solid #F3D9E2; border-radius:10px;
    font-size:.9rem; color:#2D2424; background:#FFFDF9;
    transition:all .3s ease; font-family:'Poppins',sans-serif; box-sizing:border-box;
}
.sd-form-input:focus { border-color:#E91E63; background:white; outline:none; box-shadow:0 0 0 4px rgba(233,30,99,.1); }
.sd-form-input.textarea { resize:vertical; min-height:110px; }
.btn-submit-contact {
    width:100%; padding:14px; border:none; border-radius:12px;
    background:linear-gradient(135deg,#E91E63,#C2185B);
    color:white; font-size:.95rem; font-weight:700;
    cursor:pointer; box-shadow:0 8px 22px rgba(233,30,99,.3);
    transition:all .3s ease; display:flex; align-items:center; justify-content:center; gap:8px; margin-top:4px;
}
.btn-submit-contact:hover { opacity:.95; transform:translateY(-2px); box-shadow:0 12px 28px rgba(233,30,99,.42); }
.map-card { border-radius:16px; overflow:hidden; box-shadow:0 8px 22px rgba(183,110,121,.1); }
.map-card img { width:100%; height:220px; object-fit:cover; }
</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

<!-- Page Hero -->
<div class="sd-page-hero">
    <div class="container">
        <span class="sd-section-subtitle">We'd Love To Hear From You</span>
        <h1 class="font-serif">Get in Touch with SweetDelights</h1>
        <p class="lead text-muted mx-auto" style="max-width:620px;">
            Have questions about custom cakes, event catering, dietary restrictions, or delivery times? Our sweet concierge is here to help!
        </p>
    </div>
</div>

<div class="container py-5">

    <!-- Contact Info Cards -->
    <div class="row g-4 mb-5">
        <div class="col-lg-3 col-sm-6">
            <div class="info-card">
                <div class="info-icon"><i class="bi bi-geo-alt-fill"></i></div>
                <h5 class="fw-bold mb-2">Our Boutique</h5>
                <p class="text-muted small mb-0">142 Sugarloaf Avenue, Suite 400<br/>Sweet Valley, CA 90210</p>
            </div>
        </div>
        <div class="col-lg-3 col-sm-6">
            <div class="info-card">
                <div class="info-icon"><i class="bi bi-telephone-inbound-fill"></i></div>
                <h5 class="fw-bold mb-2">Call Bakery</h5>
                <p class="text-muted small mb-0">+1 (800) 555-CAKE<br/>+1 (555) 789-2253</p>
            </div>
        </div>
        <div class="col-lg-3 col-sm-6">
            <div class="info-card">
                <div class="info-icon"><i class="bi bi-envelope-heart-fill"></i></div>
                <h5 class="fw-bold mb-2">Email Us</h5>
                <p class="text-muted small mb-0">orders@sweetdelights.com<br/>concierge@sweetdelights.com</p>
            </div>
        </div>
        <div class="col-lg-3 col-sm-6">
            <div class="info-card">
                <div class="info-icon"><i class="bi bi-clock-fill"></i></div>
                <h5 class="fw-bold mb-2">Oven Hours</h5>
                <p class="text-muted small mb-0">Monday – Sunday<br/>8:00 AM – 10:00 PM</p>
            </div>
        </div>
    </div>

    <!-- Form + Map/FAQ -->
    <div class="row g-5">
        <!-- Contact Form -->
        <div class="col-lg-7">
            <div class="sd-form-card">
                <div class="mb-4">
                    <span class="sd-section-subtitle text-start" style="font-size:1.8rem;">Send a Message</span>
                    <h3 class="font-serif">How Can We Sweeten Your Day?</h3>
                    <p class="text-muted small">Fill out the form and our pastry consultant will reply within 2 hours.</p>
                </div>

                <asp:Label ID="lblSuccessMessage" runat="server"
                    CssClass="sd-alert sd-alert-success d-flex align-items-center gap-2 mb-4"
                    Visible="false">
                    <i class="bi bi-check-circle-fill"></i> Thank you! Your message has been received. Our team will contact you shortly.
                </asp:Label>

                <div class="row g-3">
                    <div class="col-md-6">
                        <div class="sd-form-row">
                            <label class="sd-form-label">Your Full Name *</label>
                            <asp:TextBox ID="txtFullName" runat="server" CssClass="sd-form-input" placeholder="e.g. Eleanor Vance"></asp:TextBox>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="sd-form-row">
                            <label class="sd-form-label">Email Address *</label>
                            <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" CssClass="sd-form-input" placeholder="name@example.com"></asp:TextBox>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="sd-form-row">
                            <label class="sd-form-label">Phone Number</label>
                            <asp:TextBox ID="txtPhone" runat="server" CssClass="sd-form-input" placeholder="+1 (555) 000-0000"></asp:TextBox>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="sd-form-row">
                            <label class="sd-form-label">Inquiry Reason</label>
                            <asp:DropDownList ID="ddlSubject" runat="server" CssClass="sd-form-input">
                                <asp:ListItem Text="General Cake Inquiry"            Value="General" />
                                <asp:ListItem Text="Custom Celebration Cake"         Value="CustomCake" />
                                <asp:ListItem Text="Wedding Cake Tasting"            Value="Wedding" />
                                <asp:ListItem Text="Bulk Corporate Gifting"          Value="Corporate" />
                                <asp:ListItem Text="Delivery or Order Question"      Value="Delivery" />
                            </asp:DropDownList>
                        </div>
                    </div>
                    <div class="col-12">
                        <div class="sd-form-row">
                            <label class="sd-form-label">Event Date (Optional)</label>
                            <asp:TextBox ID="txtEventDate" runat="server" TextMode="Date" CssClass="sd-form-input"></asp:TextBox>
                        </div>
                    </div>
                    <div class="col-12">
                        <div class="sd-form-row">
                            <label class="sd-form-label">Message / Cake Details *</label>
                            <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" Rows="4"
                                CssClass="sd-form-input textarea"
                                placeholder="Tell us about flavours, servings, design ideas, or dietary needs..."></asp:TextBox>
                        </div>
                    </div>
                    <div class="col-12">
                        <asp:Button ID="btnSubmitContact" runat="server"
                            Text="Send Message  →"
                            CssClass="btn-submit-contact"
                            OnClick="btnSubmitContact_Click" />
                    </div>
                </div>
            </div>
        </div>

        <!-- Map + FAQ -->
        <div class="col-lg-5">
            <div class="map-card mb-4">
                <img src="https://images.unsplash.com/photo-1555396273-367ea4eb4db5?auto=format&fit=crop&w=700&q=80" alt="Bakery Storefront" />
                <div class="p-4 bg-white">
                    <h5 class="fw-bold text-dark mb-2"><i class="bi bi-geo-alt text-danger me-1"></i> SweetDelights Flagship</h5>
                    <p class="text-muted small mb-3">Drop in for freshly brewed artisan coffee and daily sample tastings.</p>
                    <a href="https://maps.google.com" target="_blank" class="btn btn-sd-outline btn-sm">
                        <i class="bi bi-map"></i> Open in Maps
                    </a>
                </div>
            </div>

            <!-- FAQ -->
            <div class="accordion" id="faqAccordion" style="border-radius:16px; overflow:hidden; border:1px solid #F3D9E2; box-shadow:0 6px 16px rgba(183,110,121,.07);">
                <div class="p-3 pb-0 bg-white">
                    <h5 class="fw-bold mb-3 px-2 pt-2 font-serif">Frequently Asked Questions</h5>
                </div>
                <div class="accordion-item border-0 bg-white">
                    <h2 class="accordion-header">
                        <button class="accordion-button collapsed bg-white text-dark fw-semibold" type="button" data-bs-toggle="collapse" data-bs-target="#faq1">
                            How far in advance should I order?
                        </button>
                    </h2>
                    <div id="faq1" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                        <div class="accordion-body text-muted small">
                            Regular cakes: same-day delivery within 2–4 hours. Multi-tier custom or wedding cakes: at least 48–72 hours in advance.
                        </div>
                    </div>
                </div>
                <div class="accordion-item border-0 bg-white">
                    <h2 class="accordion-header">
                        <button class="accordion-button collapsed bg-white text-dark fw-semibold" type="button" data-bs-toggle="collapse" data-bs-target="#faq2">
                            Do you provide 100% Eggless options?
                        </button>
                    </h2>
                    <div id="faq2" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                        <div class="accordion-body text-muted small">
                            Yes! Over 80% of our menu is available eggless, prepared with dedicated baking pans and utensils.
                        </div>
                    </div>
                </div>
                <div class="accordion-item border-0 bg-white">
                    <h2 class="accordion-header">
                        <button class="accordion-button collapsed bg-white text-dark fw-semibold" type="button" data-bs-toggle="collapse" data-bs-target="#faq3">
                            How is the cake packed during delivery?
                        </button>
                    </h2>
                    <div id="faq3" class="accordion-collapse collapse" data-bs-parent="#faqAccordion">
                        <div class="accordion-body text-muted small">
                            All cakes travel in refrigerated thermal boxes with dry-ice insulation so your frosting stays immaculate in any weather.
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

</asp:Content>
