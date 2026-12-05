<%@ Page Title="Login" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Database_Connectivity.login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
<style>
.login-page-wrap {
    min-height: 88vh;
    display: flex;
    align-items: center;
    justify-content: center;
    background: radial-gradient(ellipse at top left, #FFF0F5 0%, #FDE8EF 45%, #FFFDF9 100%);
    padding: 40px 16px;
}
.login-split-card {
    background: white;
    border-radius: 24px;
    overflow: hidden;
    box-shadow: 0 20px 60px rgba(183,110,121,.18);
    border: 1px solid #F3D9E2;
    max-width: 900px;
    width: 100%;
}
.login-illustration {
    background: linear-gradient(145deg, #3E2723 0%, #5D4037 55%, #B76E79 100%);
    padding: 50px 36px;
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
    text-align: center;
    color: white;
    min-height: 480px;
    position: relative;
    overflow: hidden;
}
.login-illustration::before {
    content: '';
    position: absolute;
    width: 300px; height: 300px;
    border-radius: 50%;
    background: rgba(248,187,208,.1);
    bottom: -80px; right: -80px;
}
.login-illustration::after {
    content: '';
    position: absolute;
    width: 200px; height: 200px;
    border-radius: 50%;
    background: rgba(248,187,208,.07);
    top: -50px; left: -50px;
}
.login-illustration img {
    width: 100%; max-width: 260px;
    border-radius: 20px; margin-bottom: 28px;
    box-shadow: 0 12px 35px rgba(0,0,0,.3);
    object-fit: cover; height: 220px;
    position: relative; z-index: 1;
}
.login-form-panel { padding: 50px 46px; }
.login-form-panel h2 { font-size: 2rem; color: #3E2723; margin-bottom: 6px; }
.login-form-panel p.subtitle { color: #786C68; font-size: .93rem; margin-bottom: 30px; }
.sd-input-group { margin-bottom: 20px; }
.sd-input-group label { font-weight: 600; color: #3E2723; font-size: .88rem; margin-bottom: 7px; display: flex; align-items: center; gap: 7px; }
.sd-input-group label i { color: #E91E63; }
.sd-input-group input {
    width: 100%;
    padding: 13px 16px;
    border: 1.5px solid #F3D9E2;
    border-radius: 12px;
    font-size: .93rem;
    color: #2D2424;
    background: #FFFDF9;
    transition: all .3s ease;
    font-family: 'Poppins', sans-serif;
    box-sizing: border-box;
}
.sd-input-group input:focus {
    border-color: #E91E63;
    background: white;
    outline: none;
    box-shadow: 0 0 0 4px rgba(233,30,99,.1);
}
.btn-login-full {
    width: 100%;
    padding: 14px;
    border: none;
    border-radius: 12px;
    background: linear-gradient(135deg, #E91E63, #C2185B);
    color: white;
    font-size: 1rem;
    font-weight: 700;
    letter-spacing: .4px;
    cursor: pointer;
    box-shadow: 0 8px 22px rgba(233,30,99,.3);
    transition: all .3s ease;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 10px;
    margin-top: 8px;
}
.btn-login-full:hover { opacity: .95; transform: translateY(-2px); box-shadow: 0 12px 28px rgba(233,30,99,.42); }
.login-divider { display: flex; align-items: center; gap: 12px; margin: 20px 0; color: #9E8E88; font-size: .85rem; }
.login-divider span { flex:1; height:1px; background:#F3D9E2; }
.login-register { text-align: center; margin-top: 20px; font-size: .88rem; color: #786C68; padding-top: 16px; border-top: 1px solid #F7EFE8; }
.login-register a { color: #E91E63; font-weight: 700; }
.login-register a:hover { text-decoration: underline; }
.login-pill-badge {
    display: inline-flex; align-items: center; gap: 6px;
    background: rgba(248,187,208,.2); color: #F8BBD0;
    padding: 5px 14px; border-radius: 20px;
    font-size: .8rem; font-weight: 600;
    border: 1px solid rgba(248,187,208,.3);
    margin-bottom: 16px;
}
@media (max-width:767px) { .login-illustration { display:none; } .login-form-panel { padding:36px 24px; } }
</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
<div class="login-page-wrap">
    <div class="login-split-card">
        <div class="row g-0">

            <!-- Left: Illustration Panel -->
            <div class="col-lg-5">
                <div class="login-illustration">
                    <img src="https://images.unsplash.com/photo-1578985545062-69928b1d9587?auto=format&fit=crop&w=500&q=80"
                         alt="SweetDelights Cake" />
                    <div class="login-pill-badge">
                        <i class="fa-solid fa-cake-candles"></i> SweetDelights Portal
                    </div>
                    <h3 class="text-white font-serif mb-2" style="font-size:1.6rem;">Welcome Back!</h3>
                    <p class="mb-4" style="color:#D7CCC8; font-size:.88rem; max-width:260px;">
                        Sign in to manage your orders, track deliveries, and explore our artisan cake collection.
                    </p>
                    <div class="d-flex flex-column gap-2 w-100" style="max-width:240px;">
                        <div class="d-flex align-items-center gap-2" style="color:#E8B4B8; font-size:.8rem;">
                            <i class="bi bi-check-circle-fill text-success"></i> Same-day cake delivery
                        </div>
                        <div class="d-flex align-items-center gap-2" style="color:#E8B4B8; font-size:.8rem;">
                            <i class="bi bi-check-circle-fill text-success"></i> 100% fresh & eggless options
                        </div>
                        <div class="d-flex align-items-center gap-2" style="color:#E8B4B8; font-size:.8rem;">
                            <i class="bi bi-check-circle-fill text-success"></i> Track orders in real time
                        </div>
                    </div>
                </div>
            </div>

            <!-- Right: Login Form -->
            <div class="col-lg-7">
                <div class="login-form-panel">
                    <div class="mb-1">
                        <i class="fa-solid fa-cake-candles text-danger fs-2"></i>
                    </div>
                    <h2 class="font-serif">Sign In</h2>
                    <p class="subtitle">Enter your credentials to access your account</p>

                    <div class="sd-input-group">
                        <label><i class="bi bi-envelope-fill"></i> Email Address</label>
                        <asp:TextBox ID="txtemail" runat="server" TextMode="Email"
                            placeholder="name@sweetdelights.com"></asp:TextBox>
                    </div>

                    <div class="sd-input-group">
                        <label><i class="bi bi-lock-fill"></i> Password</label>
                        <asp:TextBox ID="txtpassword" runat="server" TextMode="Password"
                            placeholder="Enter your password"></asp:TextBox>
                    </div>

                    <div class="d-flex justify-content-between align-items-center mb-3" style="font-size:.85rem;">
                        <label class="d-flex align-items-center gap-2 cursor-pointer" style="color:#786C68; font-weight:400;">
                            <input type="checkbox" class="form-check-input mt-0" /> Remember me
                        </label>
                        <a href="#" style="color:#E91E63; font-weight:600;">Forgot password?</a>
                    </div>

                    <asp:Button ID="login_btn" runat="server" Text="Sign In to My Account"
                        CssClass="btn-login-full" OnClick="login_btn_Click" />

                    <div class="login-divider"><span></span>or continue as<span></span></div>

                    <a href="Admin_Dashboard.aspx" class="btn btn-sd-secondary w-100 justify-content-center mb-3">
                        <i class="bi bi-shield-lock text-danger"></i> Admin Portal Login
                    </a>

                    <div class="login-register">
                        New to SweetDelights?
                        <asp:HyperLink ID="hlRegister" runat="server" NavigateUrl="~/Insert.aspx">
                            Create a free account
                        </asp:HyperLink>
                    </div>
                </div>
            </div>

        </div>
    </div>
</div>
</asp:Content>
