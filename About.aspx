<%@ Page Title="Our Story" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="SweetDelights.About" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
<style>
.chef-card {
    background:white; border-radius:18px; overflow:hidden;
    border:1px solid #F3D9E2; box-shadow:0 8px 24px rgba(183,110,121,.08);
    transition:all .3s ease; text-align:center;
}
.chef-card:hover { transform:translateY(-8px); box-shadow:0 16px 36px rgba(183,110,121,.18); border-color:#E91E63; }
.chef-card img { width:100%; height:280px; object-fit:cover; }
.milestone-card {
    background:white; border-radius:16px; padding:28px;
    border:1px solid #F3D9E2; box-shadow:0 6px 18px rgba(183,110,121,.07);
    text-align:center; transition:all .3s ease;
}
.milestone-card:hover { transform:translateY(-5px); box-shadow:0 12px 28px rgba(183,110,121,.14); }
.milestone-num { font-size:2.4rem; font-weight:800; color:#E91E63; font-family:'Playfair Display',serif; }
.timeline-line { border-left:3px solid #F3D9E2; padding-left:24px; position:relative; }
.timeline-dot {
    width:14px; height:14px; border-radius:50%;
    background:#E91E63; position:absolute; left:-8px; top:4px;
}
.value-card {
    display:flex; align-items:flex-start; gap:16px;
    background:white; border-radius:14px; padding:22px;
    border:1px solid #F3D9E2; box-shadow:0 5px 14px rgba(183,110,121,.07);
    transition:all .3s ease;
}
.value-card:hover { transform:translateX(5px); border-color:#E91E63; }
.value-icon { width:48px; height:48px; border-radius:12px; background:#FCE4EC; color:#E91E63; display:flex; align-items:center; justify-content:center; font-size:1.3rem; flex-shrink:0; }
</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

<!-- Page Hero -->
<div class="sd-page-hero">
    <div class="container">
        <span class="sd-section-subtitle">Since 2018</span>
        <h1 class="font-serif">The SweetDelights Story</h1>
        <p class="lead text-muted mx-auto" style="max-width:650px;">
            Where old-world European patisserie techniques meet heartwarming celebration designs.
        </p>
    </div>
</div>

<!-- Our Story -->
<section class="py-5">
    <div class="container">
        <div class="row align-items-center g-5">
            <div class="col-lg-6">
                <img src="https://images.unsplash.com/photo-1556910103-1c02745aae4d?auto=format&fit=crop&w=800&q=80"
                     alt="Baking in Kitchen"
                     class="img-fluid rounded-4 shadow-lg border border-3 border-white" />
            </div>
            <div class="col-lg-6">
                <span class="badge px-3 py-2 rounded-pill mb-3" style="background:#FFF0F5;color:#E91E63;border:1px solid #F8BBD0;">OUR PHILOSOPHY</span>
                <h2 class="font-serif mb-3">Pure Butter, Real Berries &amp; Infinite Passion</h2>
                <p class="text-muted mb-3">
                    SweetDelights began with a small kitchen mixer and an unwavering belief: that desserts shouldn't just look breathtaking on an Instagram feed — they must melt on your tongue with rich, unforgettable flavour.
                </p>
                <p class="text-muted mb-4">
                    We refuse to use artificial cake mixes or chemical shortening. Every sponge is whipped from scratch at dawn using unbleached wheat flour, cultured European butter, real bourbon vanilla pods from Madagascar, and single-origin Belgian chocolate.
                </p>
                <div class="row g-3 pt-3 border-top border-pink">
                    <div class="col-sm-6">
                        <div class="d-flex align-items-center gap-3">
                            <i class="bi bi-award-fill text-danger fs-2"></i>
                            <div>
                                <h6 class="mb-0 fw-bold">Bakery of the Year</h6>
                                <small class="text-muted">Valley Culinary Guild 2024</small>
                            </div>
                        </div>
                    </div>
                    <div class="col-sm-6">
                        <div class="d-flex align-items-center gap-3">
                            <i class="bi bi-shield-check text-success fs-2"></i>
                            <div>
                                <h6 class="mb-0 fw-bold">100% Certified</h6>
                                <small class="text-muted">Hygiene &amp; Safety Gold Star</small>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Milestones -->
<section class="py-5" style="background:#FFF6F8; border-top:1px solid #F3D9E2; border-bottom:1px solid #F3D9E2;">
    <div class="container">
        <div class="sd-section-header">
            <span class="sd-section-subtitle">By The Numbers</span>
            <h2 class="sd-section-title">Our Milestones</h2>
        </div>
        <div class="row g-4">
            <div class="col-6 col-lg-3">
                <div class="milestone-card">
                    <div class="milestone-num">50K+</div>
                    <h6 class="fw-bold mb-1">Cakes Delivered</h6>
                    <small class="text-muted">Since 2018</small>
                </div>
            </div>
            <div class="col-6 col-lg-3">
                <div class="milestone-card">
                    <div class="milestone-num">45+</div>
                    <h6 class="fw-bold mb-1">Cake Varieties</h6>
                    <small class="text-muted">In our catalogue</small>
                </div>
            </div>
            <div class="col-6 col-lg-3">
                <div class="milestone-card">
                    <div class="milestone-num">4.9★</div>
                    <h6 class="fw-bold mb-1">Average Rating</h6>
                    <small class="text-muted">Across 12,000+ reviews</small>
                </div>
            </div>
            <div class="col-6 col-lg-3">
                <div class="milestone-card">
                    <div class="milestone-num">12+</div>
                    <h6 class="fw-bold mb-1">Artisan Partners</h6>
                    <small class="text-muted">Featured bakery brands</small>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Master Chefs -->
<section class="py-5">
    <div class="container">
        <div class="sd-section-header">
            <span class="sd-section-subtitle">Crafted with Skill</span>
            <h2 class="sd-section-title">Meet Our Master Pastry Chefs</h2>
            <div class="sd-section-divider"><span></span><i class="fa-solid fa-cake-candles"></i><span></span></div>
        </div>
        <div class="row g-4">
            <div class="col-lg-4 col-md-6">
                <div class="chef-card">
                    <img src="https://images.unsplash.com/photo-1577219491135-ce391730fb2c?auto=format&fit=crop&w=500&q=80" alt="Chef Monique" />
                    <div class="p-4">
                        <h4 class="fw-bold mb-1">Chef Monique Laurent</h4>
                        <span class="text-danger fw-semibold d-block mb-3">Head Chocolatier &amp; Founder</span>
                        <p class="text-muted small">Trained at Le Cordon Bleu in Paris with 15+ years of chocolate tempering and wedding cake artistry.</p>
                        <div class="d-flex justify-content-center gap-2 mt-3">
                            <a href="#" class="sd-social-btn" style="background:#5D4037;"><i class="bi bi-instagram"></i></a>
                            <a href="#" class="sd-social-btn" style="background:#5D4037;"><i class="bi bi-linkedin"></i></a>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-lg-4 col-md-6">
                <div class="chef-card">
                    <img src="https://images.unsplash.com/photo-1583394838336-acd977736f90?auto=format&fit=crop&w=500&q=80" alt="Chef Alex" />
                    <div class="p-4">
                        <h4 class="fw-bold mb-1">Chef Alex Vance</h4>
                        <span class="text-danger fw-semibold d-block mb-3">Master Sculptor &amp; Sugar Artist</span>
                        <p class="text-muted small">Pioneer of gravity-defying fondant structures and exquisite hand-piped sugar flowers for celebration cakes.</p>
                        <div class="d-flex justify-content-center gap-2 mt-3">
                            <a href="#" class="sd-social-btn" style="background:#5D4037;"><i class="bi bi-instagram"></i></a>
                            <a href="#" class="sd-social-btn" style="background:#5D4037;"><i class="bi bi-linkedin"></i></a>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-lg-4 col-md-6">
                <div class="chef-card">
                    <img src="https://images.unsplash.com/photo-1581299894007-aaa50297cf16?auto=format&fit=crop&w=500&q=80" alt="Chef Elena" />
                    <div class="p-4">
                        <h4 class="fw-bold mb-1">Chef Elena Rostova</h4>
                        <span class="text-danger fw-semibold d-block mb-3">Eggless &amp; Vegan Patisserie</span>
                        <p class="text-muted small">Passionate about plant-based and eggless recipes that rival traditional European classics in tenderness.</p>
                        <div class="d-flex justify-content-center gap-2 mt-3">
                            <a href="#" class="sd-social-btn" style="background:#5D4037;"><i class="bi bi-instagram"></i></a>
                            <a href="#" class="sd-social-btn" style="background:#5D4037;"><i class="bi bi-linkedin"></i></a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Our Values -->
<section class="py-5" style="background:#FFFDF9;">
    <div class="container">
        <div class="sd-section-header">
            <span class="sd-section-subtitle">What We Stand For</span>
            <h2 class="sd-section-title">Our Core Values</h2>
        </div>
        <div class="row g-4">
            <div class="col-md-6">
                <div class="value-card">
                    <div class="value-icon"><i class="fa-solid fa-seedling"></i></div>
                    <div>
                        <h5 class="fw-bold mb-1">Farm-to-Table Ingredients</h5>
                        <p class="text-muted small mb-0">Every ingredient is sourced responsibly — organic butter from certified dairy farms, single-origin chocolate, and seasonal local fruits.</p>
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="value-card">
                    <div class="value-icon"><i class="bi bi-heart-fill"></i></div>
                    <div>
                        <h5 class="fw-bold mb-1">Made with Love, Zero Shortcuts</h5>
                        <p class="text-muted small mb-0">We never use pre-mixed bases or artificial flavourings. Each batch is hand-mixed, hand-decorated, and made to order.</p>
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="value-card">
                    <div class="value-icon"><i class="bi bi-people-fill"></i></div>
                    <div>
                        <h5 class="fw-bold mb-1">Community First Bakery</h5>
                        <p class="text-muted small mb-0">We employ local talent, partner with neighbourhood farms, and donate unsold baked goods to community shelters every evening.</p>
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="value-card">
                    <div class="value-icon"><i class="bi bi-leaf-fill"></i></div>
                    <div>
                        <h5 class="fw-bold mb-1">Sustainable Packaging</h5>
                        <p class="text-muted small mb-0">100% biodegradable boxes, recycled kraft paper ribbons, and compostable ice gel packs for every delivery order.</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- CTA -->
<section class="py-5 text-center" style="background:linear-gradient(135deg,#3E2723,#251612); color:white;">
    <div class="container">
        <h2 class="font-serif text-white mb-3">Ready to Taste the Difference?</h2>
        <p class="mb-4" style="color:#D7CCC8; max-width:500px; margin:0 auto 24px;">
            Order your first handcrafted cake today and experience why 50,000+ customers trust SweetDelights.
        </p>
        <div class="d-flex justify-content-center gap-3 flex-wrap">
            <a href="Show_Products.aspx" class="btn btn-sd-primary btn-lg">
                <i class="bi bi-bag-heart"></i> Order Now
            </a>
            <a href="Contact.aspx" class="btn btn-outline-light btn-lg rounded-pill px-4">
                <i class="bi bi-chat-dots"></i> Get in Touch
            </a>
        </div>
    </div>
</section>

</asp:Content>
