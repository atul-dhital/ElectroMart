<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="ElectroMart.DefaultPage" %>
<asp:Content ContentPlaceHolderID="cphTitle" runat="server">Home</asp:Content>
<asp:Content ContentPlaceHolderID="cphMain" runat="server">

<%-- HERO --%>
<section class="hero">
  <div class="container">
    <div class="row align-items-center">
      <div class="col-md-6">
        <span class="hero-badge"><i class="fas fa-fire me-1"></i>Nepal's #1 Electronics Store</span>
        <h1 class="hero-title">Next-Gen Tech<br/><span style="color:var(--primary)">Delivered Fast</span></h1>
        <p class="hero-sub">Latest smartphones, laptops &amp; more. Free delivery above Rs.5,000!</p>
        <a href="/User/Products.aspx" class="btn-em me-3"><i class="fas fa-shopping-bag me-2"></i>Shop Now</a>
        <a href="/User/Products.aspx?featured=1" class="btn-outline-em" style="color:#fff;border-color:#fff"><i class="fas fa-star me-2"></i>Featured</a>
      </div>
      <div class="col-md-6 text-center d-none d-md-block">
        <img src="https://via.placeholder.com/380x300/FF6B35/ffffff?text=ElectroMart" class="hero-img" style="max-width:340px" alt="ElectroMart" />
      </div>
    </div>
  </div>
</section>

<%-- PROMO BANNERS --%>
<section class="sec-pad-sm">
  <div class="container">
    <div class="row g-3">
      <div class="col-md-4">
        <div style="background:linear-gradient(135deg,#1A1A2E,#16213E);border-radius:12px;padding:22px;color:#fff;position:relative;overflow:hidden;">
          <p style="color:#FF6B35;font-weight:700;font-size:11px;text-transform:uppercase;letter-spacing:1px">Flash Sale</p>
          <h5 style="font-family:Poppins,sans-serif;font-weight:700">Smartphones</h5>
          <p style="color:#adb5bd;font-size:13px">Up to 15% off today only</p>
          <a href="/User/Products.aspx?cat=smartphones" class="btn btn-sm" style="background:var(--primary);color:#fff;border-radius:20px">Shop →</a>
          <i class="fas fa-mobile-alt" style="position:absolute;right:16px;top:50%;transform:translateY(-50%);font-size:55px;opacity:.1;color:#FF6B35"></i>
        </div>
      </div>
      <div class="col-md-4">
        <div style="background:linear-gradient(135deg,#0d6efd,#0a58ca);border-radius:12px;padding:22px;color:#fff;position:relative;overflow:hidden;">
          <p style="color:#90caf9;font-weight:700;font-size:11px;text-transform:uppercase;letter-spacing:1px">Best Sellers</p>
          <h5 style="font-family:Poppins,sans-serif;font-weight:700">Laptops</h5>
          <p style="color:#bbdefb;font-size:13px">Top brands, great prices</p>
          <a href="/User/Products.aspx?cat=laptops" class="btn btn-sm" style="background:#fff;color:#0d6efd;border-radius:20px;font-weight:700">Explore →</a>
          <i class="fas fa-laptop" style="position:absolute;right:16px;top:50%;transform:translateY(-50%);font-size:55px;opacity:.15;color:#fff"></i>
        </div>
      </div>
      <div class="col-md-4">
        <div style="background:linear-gradient(135deg,#198754,#146c43);border-radius:12px;padding:22px;color:#fff;position:relative;overflow:hidden;">
          <p style="color:#a3d9a5;font-weight:700;font-size:11px;text-transform:uppercase;letter-spacing:1px">New Arrivals</p>
          <h5 style="font-family:Poppins,sans-serif;font-weight:700">Audio Gear</h5>
          <p style="color:#d4edda;font-size:13px">Headphones &amp; speakers</p>
          <a href="/User/Products.aspx?cat=audio" class="btn btn-sm" style="background:#fff;color:#198754;border-radius:20px;font-weight:700">Listen →</a>
          <i class="fas fa-headphones" style="position:absolute;right:16px;top:50%;transform:translateY(-50%);font-size:55px;opacity:.15;color:#fff"></i>
        </div>
      </div>
    </div>
  </div>
</section>

<%-- CATEGORIES --%>
<section class="sec-pad-sm" style="background:var(--bg)">
  <div class="container">
    <div class="section-hdr"><h2 class="section-title mb-0">Shop by Category</h2><a href="/User/Products.aspx" class="view-all">View All →</a></div>
    <div class="row g-3">
      <div class="col-4 col-md-2"><a href="/User/Products.aspx?cat=smartphones" class="cat-card text-decoration-none"><div class="cat-icon"><i class="fas fa-mobile-alt"></i></div><p class="cat-name">Phones</p></a></div>
      <div class="col-4 col-md-2"><a href="/User/Products.aspx?cat=laptops" class="cat-card text-decoration-none"><div class="cat-icon"><i class="fas fa-laptop"></i></div><p class="cat-name">Laptops</p></a></div>
      <div class="col-4 col-md-2"><a href="/User/Products.aspx?cat=audio" class="cat-card text-decoration-none"><div class="cat-icon"><i class="fas fa-headphones"></i></div><p class="cat-name">Audio</p></a></div>
      <div class="col-4 col-md-2"><a href="/User/Products.aspx?cat=cameras" class="cat-card text-decoration-none"><div class="cat-icon"><i class="fas fa-camera"></i></div><p class="cat-name">Cameras</p></a></div>
      <div class="col-4 col-md-2"><a href="/User/Products.aspx?cat=smart-home" class="cat-card text-decoration-none"><div class="cat-icon"><i class="fas fa-home"></i></div><p class="cat-name">Smart Home</p></a></div>
      <div class="col-4 col-md-2"><a href="/User/Products.aspx?cat=accessories" class="cat-card text-decoration-none"><div class="cat-icon"><i class="fas fa-plug"></i></div><p class="cat-name">Accessories</p></a></div>
    </div>
  </div>
</section>

<%-- FEATURED PRODUCTS --%>
<section class="sec-pad">
  <div class="container">
    <div class="section-hdr"><h2 class="section-title mb-0">Featured Products</h2><a href="/User/Products.aspx?featured=1" class="view-all">View All →</a></div>
    <div class="row g-3" id="featuredGrid">
      <asp:Repeater ID="rptFeatured" runat="server">
      <ItemTemplate>
        <div class="col-6 col-md-3">
          <div class="prod-card">
            <div class="prod-img-wrap">
              <span class="badge-hot">HOT</span>
              <%# Convert.ToDecimal(Eval("DiscountPrice")) > 0 ? "<span class='badge-sale'>SALE</span>" : "" %>
              <a href="/User/ProductDetail.aspx?slug=<%# Eval("Slug") %>">
                <img class="prod-img" src='<%# string.IsNullOrEmpty(Eval("MainImage")?.ToString()) ? "https://via.placeholder.com/200x200/F8F9FA/1A1A2E?text=Product" : "/Assets/images/products/" + Eval("MainImage") %>' alt='<%# Eval("Name") %>' loading="lazy" />
              </a>
              <div class="prod-actions">
                <button class="act-btn wl-btn" data-id='<%# Eval("ProductID") %>' title="Wishlist"><i class="far fa-heart"></i></button>
              </div>
            </div>
            <div class="prod-body">
              <p class="prod-cat"><%# Eval("CategoryName") %></p>
              <a href="/User/ProductDetail.aspx?slug=<%# Eval("Slug") %>" class="text-decoration-none"><p class="prod-name"><%# Eval("Name") %></p></a>
              <div class="price-wrap">
                <span class="price-now">Rs. <%# string.Format("{0:N0}", Convert.ToDecimal(Eval("DiscountPrice")) > 0 ? Eval("DiscountPrice") : Eval("Price")) %></span>
                <%# Convert.ToDecimal(Eval("DiscountPrice")) > 0 ? "<span class='price-old'>Rs. " + string.Format("{0:N0}", Eval("Price")) + "</span>" : "" %>
              </div>
              <button class="btn-cart" data-id='<%# Eval("ProductID") %>' <%# Convert.ToInt32(Eval("Stock"))==0?"disabled":"" %>>
                <i class="fas fa-shopping-cart me-1"></i><%# Convert.ToInt32(Eval("Stock"))==0?"Out of Stock":"Add to Cart" %>
              </button>
            </div>
          </div>
        </div>
      </ItemTemplate>
      </asp:Repeater>
    </div>
  </div>
</section>

<%-- ALL PRODUCTS PREVIEW --%>
<section class="sec-pad" style="background:var(--bg)">
  <div class="container">
    <div class="section-hdr"><h2 class="section-title mb-0">Latest Products</h2><a href="/User/Products.aspx" class="view-all">View All →</a></div>
    <div class="row g-3">
      <asp:Repeater ID="rptLatest" runat="server">
      <ItemTemplate>
        <div class="col-6 col-md-3">
          <div class="prod-card">
            <div class="prod-img-wrap">
              <%# Convert.ToDecimal(Eval("DiscountPrice")) > 0 ? "<span class='badge-sale'>SALE</span>" : "" %>
              <a href="/User/ProductDetail.aspx?slug=<%# Eval("Slug") %>">
                <img class="prod-img" src='<%# string.IsNullOrEmpty(Eval("MainImage")?.ToString()) ? "https://via.placeholder.com/200x200/F8F9FA/1A1A2E?text=Product" : "/Assets/images/products/" + Eval("MainImage") %>' alt='<%# Eval("Name") %>' loading="lazy" />
              </a>
              <div class="prod-actions">
                <button class="act-btn wl-btn" data-id='<%# Eval("ProductID") %>'><i class="far fa-heart"></i></button>
              </div>
            </div>
            <div class="prod-body">
              <p class="prod-cat"><%# Eval("CategoryName") %></p>
              <a href="/User/ProductDetail.aspx?slug=<%# Eval("Slug") %>" class="text-decoration-none"><p class="prod-name"><%# Eval("Name") %></p></a>
              <div class="price-wrap">
                <span class="price-now">Rs. <%# string.Format("{0:N0}", Convert.ToDecimal(Eval("DiscountPrice")) > 0 ? Eval("DiscountPrice") : Eval("Price")) %></span>
                <%# Convert.ToDecimal(Eval("DiscountPrice")) > 0 ? "<span class='price-old'>Rs. " + string.Format("{0:N0}", Eval("Price")) + "</span>" : "" %>
              </div>
              <button class="btn-cart" data-id='<%# Eval("ProductID") %>' <%# Convert.ToInt32(Eval("Stock"))==0?"disabled":"" %>>
                <i class="fas fa-shopping-cart me-1"></i><%# Convert.ToInt32(Eval("Stock"))==0?"Out of Stock":"Add to Cart" %>
              </button>
            </div>
          </div>
        </div>
      </ItemTemplate>
      </asp:Repeater>
    </div>
  </div>
</section>

<%-- WHY US --%>
<section class="sec-pad">
  <div class="container">
    <div class="row text-center g-3">
      <div class="col-6 col-md-3"><div style="padding:22px;background:var(--bg);border-radius:12px;"><i class="fas fa-truck" style="font-size:30px;color:var(--primary);display:block;margin-bottom:10px"></i><h6 style="font-family:Poppins,sans-serif;font-weight:700">Fast Delivery</h6><p style="font-size:13px;color:#6c757d;margin:0">Same day in Kathmandu</p></div></div>
      <div class="col-6 col-md-3"><div style="padding:22px;background:var(--bg);border-radius:12px;"><i class="fas fa-shield-alt" style="font-size:30px;color:var(--primary);display:block;margin-bottom:10px"></i><h6 style="font-family:Poppins,sans-serif;font-weight:700">Secure Payment</h6><p style="font-size:13px;color:#6c757d;margin:0">eSewa &amp; COD accepted</p></div></div>
      <div class="col-6 col-md-3"><div style="padding:22px;background:var(--bg);border-radius:12px;"><i class="fas fa-certificate" style="font-size:30px;color:var(--primary);display:block;margin-bottom:10px"></i><h6 style="font-family:Poppins,sans-serif;font-weight:700">100% Genuine</h6><p style="font-size:13px;color:#6c757d;margin:0">Authentic products only</p></div></div>
      <div class="col-6 col-md-3"><div style="padding:22px;background:var(--bg);border-radius:12px;"><i class="fas fa-headset" style="font-size:30px;color:var(--primary);display:block;margin-bottom:10px"></i><h6 style="font-family:Poppins,sans-serif;font-weight:700">24/7 Support</h6><p style="font-size:13px;color:#6c757d;margin:0">Always here to help</p></div></div>
    </div>
  </div>
</section>

</asp:Content>
