<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="SweetDelights.Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
<style>
.hero-banner-img { max-height:490px; object-fit:cover; width:100%; border-radius:20px; }
.sd-usp-box {
    background:#fff; border-radius:16px; padding:30px 20px; text-align:center;
    border:1px solid #F3D9E2; transition:all .3s ease;
}
.sd-usp-box:hover { transform:translateY(-8px); box-shadow:0 15px 35px rgba(233,30,99,.12); border-color:#F8BBD0; }
.sd-usp-icon {
    width:68px; height:68px; border-radius:50%;
    background:#FFF0F5; color:#E91E63;
    display:flex; align-items:center; justify-content:center;
    font-size:1.75rem; margin:0 auto 16px;
    transition:all .3s ease;
}
.sd-usp-box:hover .sd-usp-icon { background:#E91E63; color:#fff; transform:scale(1.1); }
.hero-stat-num { font-size:2rem; font-weight:800; color:#E91E63; font-family:'Playfair Display',serif; }
.testimonial-card {
    background:white; border-radius:18px; padding:28px;
    border:1px solid #F3D9E2; box-shadow:0 8px 24px rgba(183,110,121,.08);
    height:100%; transition:all .3s ease;
}
.testimonial-card:hover { transform:translateY(-5px); box-shadow:0 16px 36px rgba(183,110,121,.16); }
.cta-dark-section {
    background:linear-gradient(135deg,#3E2723 0%,#251612 100%);
    color:white; padding:60px 0;
}
</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

<!-- ===== HERO ===== -->
<section class="sd-hero">
    <div class="container">
        <div class="row align-items-center g-5">
            <div class="col-lg-6">
                <div class="sd-hero-badge">
                    <i class="fa-solid fa-sparkles"></i> Artisan Bakery &amp; Patisserie
                </div>
                <h1 class="font-serif">
                    Baked with <span class="font-script" style="font-size:3.6rem;">Passion</span>,<br/>
                    Crafted for Pure <span style="color:#B76E79;">Delight</span>.
                </h1>
                <p class="lead text-muted mb-4">
                    Indulge in handcrafted cakes, French macarons, fudgy brownies, and decadent cheesecakes
                    made with pure Belgian chocolate and organic farm-fresh berries.
                </p>
                <div class="d-flex flex-wrap gap-3 mb-5">
                    <a href="Show_Products.aspx" class="btn btn-sd-primary btn-lg">
                        <i class="bi bi-bag-heart"></i> Order Cakes Now
                    </a>
                    <a href="Menu.aspx" class="btn btn-sd-secondary btn-lg">
                        <i class="bi bi-book"></i> View Full Menu
                    </a>
                </div>
                <div class="row g-3 pt-3 border-top border-pink">
                    <div class="col-4 text-center">
                        <div class="hero-stat-num">100%</div>
                        <small class="text-muted">Fresh &amp; Eggless</small>
                    </div>
                    <div class="col-4 text-center">
                        <div class="hero-stat-num">50k+</div>
                        <small class="text-muted">Happy Customers</small>
                    </div>
                    <div class="col-4 text-center">
                        <div class="hero-stat-num">4.9★</div>
                        <small class="text-muted">Customer Rating</small>
                    </div>
                </div>
            </div>
            <div class="col-lg-6">
                <div class="sd-hero-img-wrap">
                    <img src="https://images.unsplash.com/photo-1578985545062-69928b1d9587?auto=format&fit=crop&w=800&q=80"
                         alt="Delicious Berry Cake" class="hero-banner-img" />
                    <div class="sd-hero-float-card sd-hero-float-1">
                        <div class="p-2 bg-pink-soft rounded-circle text-danger fs-4"><i class="fa-solid fa-crown"></i></div>
                        <div>
                            <div class="fw-bold text-dark" style="font-size:.88rem;">Chef's Special</div>
                            <small class="text-muted">Belgian Truffle Cake</small>
                        </div>
                    </div>
                    <div class="sd-hero-float-card sd-hero-float-2">
                        <div class="p-2 rounded-circle text-success fs-4" style="background:#E8F5E9;"><i class="bi bi-truck"></i></div>
                        <div>
                            <div class="fw-bold text-dark" style="font-size:.88rem;">Same Day Delivery</div>
                            <small class="text-muted">Within 2 Hours</small>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- ===== TRUST BAR ===== -->
<section class="py-3" style="background:#fff; border-top:1px solid #F3D9E2; border-bottom:1px solid #F3D9E2;">
    <div class="container">
        <div class="sd-trust-bar">
            <div class="sd-trust-item"><i class="bi bi-clock-fill"></i> Same-Day Delivery</div>
            <div class="sd-trust-item"><i class="fa-solid fa-seedling"></i> 100% Organic</div>
            <div class="sd-trust-item"><i class="bi bi-shield-check"></i> Hygiene Certified</div>
            <div class="sd-trust-item"><i class="bi bi-award-fill"></i> Bakery of the Year 2024</div>
            <div class="sd-trust-item"><i class="bi bi-heart-fill"></i> 50,000+ Happy Orders</div>
        </div>
    </div>
</section>

<!-- ===== CATEGORIES ===== -->
<section class="py-5">
    <div class="container">
        <div class="sd-section-header">
            <span class="sd-section-subtitle">Sweet Selections</span>
            <h2 class="sd-section-title">Explore by Category</h2>
            <div class="sd-section-divider"><span></span><i class="fa-solid fa-cake-candles"></i><span></span></div>
        </div>
        <div class="row g-4 justify-content-center">
            <div class="col-6 col-md-4 col-lg-2">
                <a href="Show_Products.aspx" class="sd-cat-card d-block text-decoration-none">
                    <div class="sd-cat-icon"><i class="fa-solid fa-cake-candles"></i></div>
                    <h6 class="fw-bold mb-1">Cakes</h6>
                    <small class="text-muted">45+ Varieties</small>
                </a>
            </div>
            <div class="col-6 col-md-4 col-lg-2">
                <a href="Show_Products.aspx" class="sd-cat-card d-block text-decoration-none">
                    <div class="sd-cat-icon"><i class="fa-solid fa-cookie"></i></div>
                    <h6 class="fw-bold mb-1">Cupcakes</h6>
                    <small class="text-muted">20+ Flavors</small>
                </a>
            </div>
            <div class="col-6 col-md-4 col-lg-2">
                <a href="Show_Products.aspx" class="sd-cat-card d-block text-decoration-none">
                    <div class="sd-cat-icon"><i class="fa-solid fa-square"></i></div>
                    <h6 class="fw-bold mb-1">Brownies</h6>
                    <small class="text-muted">Fudge &amp; Walnut</small>
                </a>
            </div>
            <div class="col-6 col-md-4 col-lg-2">
                <a href="Show_Products.aspx" class="sd-cat-card d-block text-decoration-none">
                    <div class="sd-cat-icon"><i class="fa-solid fa-cheese"></i></div>
                    <h6 class="fw-bold mb-1">Cheesecake</h6>
                    <small class="text-muted">New York Style</small>
                </a>
            </div>
            <div class="col-6 col-md-4 col-lg-2">
                <a href="Show_Products.aspx" class="sd-cat-card d-block text-decoration-none">
                    <div class="sd-cat-icon"><i class="fa-solid fa-circle-dot"></i></div>
                    <h6 class="fw-bold mb-1">Macarons</h6>
                    <small class="text-muted">French Box</small>
                </a>
            </div>
            <div class="col-6 col-md-4 col-lg-2">
                <a href="Insert.aspx" class="sd-cat-card d-block text-decoration-none">
                    <div class="sd-cat-icon"><i class="fa-solid fa-wand-magic-sparkles"></i></div>
                    <h6 class="fw-bold mb-1">Custom Cake</h6>
                    <small class="text-muted">Design Your Own</small>
                </a>
            </div>
        </div>
    </div>
</section>

<!-- ===== BESTSELLERS ===== -->
<section class="py-5" style="background:#FFF6F8;">
    <div class="container">
        <div class="d-flex flex-wrap justify-content-between align-items-end mb-4">
            <div>
                <span class="sd-section-subtitle text-start">Fresh From The Oven</span>
                <h2 class="sd-section-title text-start mb-0">Our Signature Bestsellers</h2>
            </div>
            <a href="Show_Products.aspx" class="btn btn-sd-outline mt-3 mt-md-0">
                View All <i class="bi bi-arrow-right"></i>
            </a>
        </div>
        <div class="row g-4">
            <div class="col-lg-3 col-md-6">
                <div class="sd-product-card">
                    <span class="sd-badge-pill">Bestseller</span>
                    <span class="sd-badge-eggless"><i class="bi bi-circle-fill" style="font-size:.45rem;"></i> Eggless</span>
                    <div class="sd-product-img-wrap">
                        <img src="https://images.unsplash.com/photo-1588195538326-c5b1e9f80a1b?auto=format&fit=crop&w=600&q=80" alt="Belgian Chocolate Truffle" />
                    </div>
                    <div class="sd-product-body">
                        <div class="sd-product-cat">Artisan Cakes</div>
                        <h5 class="sd-product-title">Belgian Chocolate Truffle</h5>
                        <div class="sd-rating">
                            <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i>
                            <span class="sd-rating-count">(142)</span>
                        </div>
                        <div class="d-flex align-items-center justify-content-between mt-auto pt-3 border-top border-pink">
                            <div>
                                <span class="sd-product-price"><i class="fa-solid fa-indian-rupee-sign me-1"></i>349</span>
                                <span class="sd-price-old"><i class="fa-solid fa-indian-rupee-sign"></i>399</span>
                            </div>
                            <a href="Show_Products.aspx" class="btn btn-sm btn-sd-primary"><i class="bi bi-cart-plus"></i> Order</a>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-lg-3 col-md-6">
                <div class="sd-product-card">
                    <span class="sd-badge-pill" style="background:#E91E63;">Popular</span>
                    <div class="sd-product-img-wrap">
                        <img src="https://images.unsplash.com/photo-1563729784474-d77dbb933a9e?auto=format&fit=crop&w=600&q=80" alt="Red Velvet" />
                    </div>
                    <div class="sd-product-body">
                        <div class="sd-product-cat">Celebration Cakes</div>
                        <h5 class="sd-product-title">Red Velvet Cream Cheese</h5>
                        <div class="sd-rating">
                            <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-half"></i>
                            <span class="sd-rating-count">(98)</span>
                        </div>
                        <div class="d-flex align-items-center justify-content-between mt-auto pt-3 border-top border-pink">
                            <span class="sd-product-price"><i class="fa-solid fa-indian-rupee-sign me-1"></i>385</span>
                            <a href="Show_Products.aspx" class="btn btn-sm btn-sd-primary"><i class="bi bi-cart-plus"></i> Order</a>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-lg-3 col-md-6">
                <div class="sd-product-card">
                    <span class="sd-badge-eggless"><i class="bi bi-circle-fill" style="font-size:.45rem;"></i> Eggless</span>
                    <div class="sd-product-img-wrap">
                        <img src="https://images.unsplash.com/photo-1535141192574-5d4897c13136?auto=format&fit=crop&w=600&q=80" alt="Blueberry Cheesecake" />
                    </div>
                    <div class="sd-product-body">
                        <div class="sd-product-cat">Cheesecakes</div>
                        <h5 class="sd-product-title">Wild Blueberry Cheesecake</h5>
                        <div class="sd-rating">
                            <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i>
                            <span class="sd-rating-count">(215)</span>
                        </div>
                        <div class="d-flex align-items-center justify-content-between mt-auto pt-3 border-top border-pink">
                            <div>
                                <span class="sd-product-price"><i class="fa-solid fa-indian-rupee-sign me-1"></i>420</span>
                                <span class="sd-price-old"><i class="fa-solid fa-indian-rupee-sign"></i>460</span>
                            </div>
                            <a href="Show_Products.aspx" class="btn btn-sm btn-sd-primary"><i class="bi bi-cart-plus"></i> Order</a>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-lg-3 col-md-6">
                <div class="sd-product-card">
                    <span class="sd-badge-pill" style="background:#5D4037;">Box of 6</span>
                    <div class="sd-product-img-wrap">
                        <img src="https://images.unsplash.com/photo-1576618148400-f54bed99fcfd?auto=format&fit=crop&w=600&q=80" alt="Blossom Cupcakes" />
                    </div>
                    <div class="sd-product-body">
                        <div class="sd-product-cat">Cupcakes</div>
                        <h5 class="sd-product-title">Blossom Cupcakes Box</h5>
                        <div class="sd-rating">
                            <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i>
                            <span class="sd-rating-count">(88)</span>
                        </div>
                        <div class="d-flex align-items-center justify-content-between mt-auto pt-3 border-top border-pink">
                            <span class="sd-product-price"><i class="fa-solid fa-indian-rupee-sign me-1"></i>220</span>
                            <a href="Show_Products.aspx" class="btn btn-sm btn-sd-primary"><i class="bi bi-cart-plus"></i> Order</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- ===== WHY CHOOSE US ===== -->
<section class="py-5">
    <div class="container">
        <div class="sd-section-header">
            <span class="sd-section-subtitle">Our Promise</span>
            <h2 class="sd-section-title">Why SweetDelights?</h2>
            <div class="sd-section-divider"><span></span><i class="fa-solid fa-heart"></i><span></span></div>
        </div>
        <div class="row g-4">
            <div class="col-md-6 col-lg-3">
                <div class="sd-usp-box">
                    <div class="sd-usp-icon"><i class="fa-solid fa-clock-rotate-left"></i></div>
                    <h5 class="fw-bold mb-2">Baked Fresh Daily</h5>
                    <p class="text-muted small mb-0">Every dessert is baked the morning of delivery for peak freshness and soft texture.</p>
                </div>
            </div>
            <div class="col-md-6 col-lg-3">
                <div class="sd-usp-box">
                    <div class="sd-usp-icon"><i class="fa-solid fa-seedling"></i></div>
                    <h5 class="fw-bold mb-2">100% Organic Butter</h5>
                    <p class="text-muted small mb-0">No artificial preservatives. Pure butter, Belgian cocoa and farm-fresh eggs only.</p>
                </div>
            </div>
            <div class="col-md-6 col-lg-3">
                <div class="sd-usp-box">
                    <div class="sd-usp-icon"><i class="fa-solid fa-cake-candles"></i></div>
                    <h5 class="fw-bold mb-2">Custom Designs</h5>
                    <p class="text-muted small mb-0">Dreamy tiered wedding cakes to playful birthday themes — our decorators craft your vision.</p>
                </div>
            </div>
            <div class="col-md-6 col-lg-3">
                <div class="sd-usp-box">
                    <div class="sd-usp-icon"><i class="fa-solid fa-van-shuttle"></i></div>
                    <h5 class="fw-bold mb-2">Temperature-Safe Delivery</h5>
                    <p class="text-muted small mb-0">Delivered in refrigerated vehicles so your icing stays immaculate in any weather.</p>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- ===== CAKE OF THE MONTH DARK BANNER ===== -->
<section class="cta-dark-section">
    <div class="container">
        <div class="row align-items-center g-4">
            <div class="col-lg-5 text-center">
                <img src="https://images.unsplash.com/photo-1542826438-bd32f43d626f?auto=format&fit=crop&w=650&q=80"
                     alt="Rose Pistachio Cake"
                     class="img-fluid rounded-4 shadow-lg border border-2 border-danger"
                     style="max-height:360px; object-fit:cover;" />
            </div>
            <div class="col-lg-7">
                <span class="badge bg-danger px-3 py-2 rounded-pill mb-3">CAKE OF THE MONTH</span>
                <h2 class="display-6 font-serif text-white mb-3">Persian Rose &amp; Pistachio Velvet Cake</h2>
                <p class="mb-4" style="color:#E0D0CC;">
                    Infused with real rosewater, crushed Iranian pistachios, and silky mascarpone frosting decorated with
                    edible 24k gold leaf and candied rose petals. Handcrafted in limited batches daily.
                </p>
                <div class="d-flex align-items-baseline gap-3 mb-4">
                    <span class="fs-1 fw-bold text-white"><i class="fa-solid fa-indian-rupee-sign me-1"></i>650</span>
                    <span class="text-decoration-line-through text-muted fs-4"><i class="fa-solid fa-indian-rupee-sign"></i>750</span>
                    <span class="badge bg-success">Save ₹100</span>
                </div>
                <div class="d-flex flex-wrap gap-3">
                    <a href="Show_Products.aspx" class="btn btn-sd-primary btn-lg">
                        <i class="bi bi-cart3"></i> Order Limited Edition
                    </a>
                    <a href="Show_Company.aspx" class="btn btn-outline-light btn-lg rounded-pill px-4">
                        Explore Bakeries
                    </a>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- ===== TESTIMONIALS ===== -->
<section class="py-5">
    <div class="container">
        <div class="sd-section-header">
            <span class="sd-section-subtitle">Customer Love</span>
            <h2 class="sd-section-title">What Our Guests Say</h2>
            <div class="sd-section-divider"><span></span><i class="fa-solid fa-quote-right"></i><span></span></div>
        </div>
        <div class="row g-4">
            <div class="col-md-4">
                <div class="testimonial-card">
                    <div class="d-flex gap-1 text-warning mb-3">
                        <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i>
                    </div>
                    <p class="text-muted italic mb-4">"The Belgian Truffle Cake was the centrepiece of my daughter's 18th birthday! Super moist, rich chocolate, and the delivery was right on time!"</p>
                    <div class="d-flex align-items-center gap-3 mt-auto">
                        <img src="https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=100&q=80"
                             alt="Sophia" class="rounded-circle" style="width:46px;height:46px;object-fit:cover;" />
                        <div><h6 class="mb-0 fw-bold">Sophia Miller</h6><small class="text-muted">Verified Customer</small></div>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="testimonial-card">
                    <div class="d-flex gap-1 text-warning mb-3">
                        <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i>
                    </div>
                    <p class="text-muted italic mb-4">"Best eggless desserts hands down. Their blueberry cheesecake is creamy without being overly sweet. SweetDelights has earned a lifetime customer!"</p>
                    <div class="d-flex align-items-center gap-3 mt-auto">
                        <img src="https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=100&q=80"
                             alt="David" class="rounded-circle" style="width:46px;height:46px;object-fit:cover;" />
                        <div><h6 class="mb-0 fw-bold">David Reynolds</h6><small class="text-muted">Food Blogger</small></div>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="testimonial-card">
                    <div class="d-flex gap-1 text-warning mb-3">
                        <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i>
                    </div>
                    <p class="text-muted italic mb-4">"Ordered custom cupcakes for our corporate anniversary. The brand colours were matched perfectly, and everyone raved about the raspberry buttercream!"</p>
                    <div class="d-flex align-items-center gap-3 mt-auto">
                        <img src="https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=100&q=80"
                             alt="Jessica" class="rounded-circle" style="width:46px;height:46px;object-fit:cover;" />
                        <div><h6 class="mb-0 fw-bold">Jessica Taylor</h6><small class="text-muted">Event Planner</small></div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- ===== NEWSLETTER CTA ===== -->
<section class="py-5" style="background:#FFF0F5; border-top:1px solid #F3D9E2;">
    <div class="container text-center">
        <h2 class="font-serif mb-2">🎂 Get 15% Off Your First Order</h2>
        <p class="text-muted mb-4">Use promo code <strong class="text-danger">SWEET15</strong> at checkout — plus get exclusive cake drops & seasonal offers.</p>
        <div class="d-flex justify-content-center gap-3 flex-wrap">
            <a href="Show_Products.aspx" class="btn btn-sd-primary btn-lg">
                <i class="bi bi-bag-heart"></i> Shop Now
            </a>
            <a href="Contact.aspx" class="btn btn-sd-secondary btn-lg">
                <i class="bi bi-chat-dots"></i> Contact Us
            </a>
        </div>
    </div>
</section>

</asp:Content>
