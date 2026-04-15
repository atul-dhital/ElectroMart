<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Products.aspx.cs" Inherits="ElectroMart.ProductsPage" %>
<asp:Content ContentPlaceHolderID="cphTitle" runat="server">Shop</asp:Content>
<asp:Content ContentPlaceHolderID="cphMain" runat="server">
<div class="container py-4">
  <div class="row">
    <%-- SIDEBAR --%>
    <div class="col-lg-3 mb-4">
      <div style="background:#fff;border-radius:12px;box-shadow:0 2px 15px rgba(0,0,0,.07);padding:20px;position:sticky;top:80px">
        <div class="d-flex justify-content-between mb-3"><h6 style="font-family:Poppins,sans-serif;font-weight:700;margin:0"><i class="fas fa-filter me-2" style="color:var(--primary)"></i>Filters</h6><a href="/User/Products.aspx" style="font-size:12px;color:var(--primary)">Clear</a></div>
        <hr class="mt-0 mb-3" />
        <h6 style="font-size:12px;font-weight:700;text-transform:uppercase;letter-spacing:.5px;color:#555;margin-bottom:10px">Category</h6>
        <asp:Repeater ID="rptCats" runat="server">
        <ItemTemplate>
          <div class="mb-1"><a href='/User/Products.aspx?cat=<%# Eval("Slug") %>' class='filter-link <%# Request.QueryString["cat"]==Eval("Slug").ToString()?"active":"" %>'><%# Eval("Name") %> <span style="float:right;background:#f0f0f0;border-radius:10px;padding:0 7px;font-size:11px"><%# Eval("Cnt") %></span></a></div>
        </ItemTemplate>
        </asp:Repeater>
        <hr class="my-3" />
        <h6 style="font-size:12px;font-weight:700;text-transform:uppercase;letter-spacing:.5px;color:#555;margin-bottom:10px">Price (Rs.)</h6>
        <div class="row g-2 mb-2">
          <div class="col-6"><input type="number" id="minP" class="em-input" placeholder="Min" style="font-size:13px;padding:7px 10px" value='<%=Request.QueryString["minP"] %>' /></div>
          <div class="col-6"><input type="number" id="maxP" class="em-input" placeholder="Max" style="font-size:13px;padding:7px 10px" value='<%=Request.QueryString["maxP"] %>' /></div>
        </div>
        <button onclick="applyPrice()" class="btn-em w-100" style="padding:8px;font-size:13px">Apply Price</button>
        <hr class="my-3" />
        <h6 style="font-size:12px;font-weight:700;text-transform:uppercase;letter-spacing:.5px;color:#555;margin-bottom:8px">Sort By</h6>
        <% string cs = Request.QueryString["sort"] ?? "newest"; %>
        <a href='<%=SortUrl("newest") %>' class='filter-link <%=cs=="newest"?"active":"" %>'>Newest First</a>
        <a href='<%=SortUrl("price_asc") %>' class='filter-link <%=cs=="price_asc"?"active":"" %>'>Price: Low → High</a>
        <a href='<%=SortUrl("price_desc") %>' class='filter-link <%=cs=="price_desc"?"active":"" %>'>Price: High → Low</a>
        <a href='<%=SortUrl("name") %>' class='filter-link <%=cs=="name"?"active":"" %>'>Name A–Z</a>
      </div>
    </div>
    <%-- PRODUCTS --%>
    <div class="col-lg-9">
      <div class="d-flex justify-content-between align-items-center mb-3 flex-wrap gap-2">
        <p class="mb-0" style="color:#6c757d;font-size:14px">Showing <strong><asp:Literal ID="litCount" runat="server" /></strong> products <asp:Literal ID="litLabel" runat="server" /></p>
        <form method="get" class="d-flex" style="border:1.5px solid var(--border);border-radius:8px;overflow:hidden">
          <asp:HiddenField ID="hfCat" runat="server" />
          <input type="text" name="q" value='<%=Request.QueryString["q"] %>' placeholder="Search..." style="border:none;padding:7px 12px;font-size:13px;outline:none;width:160px" />
          <button type="submit" style="border:none;background:var(--primary);color:#fff;padding:0 14px"><i class="fas fa-search"></i></button>
        </form>
      </div>
      <div class="row g-3">
        <asp:Repeater ID="rptProds" runat="server">
        <ItemTemplate>
          <div class="col-6 col-md-4">
            <div class="prod-card">
              <div class="prod-img-wrap">
                <%# Convert.ToDecimal(Eval("DiscountPrice"))>0?"<span class='badge-sale'>SALE</span>":Convert.ToBoolean(Eval("IsFeatured"))?"<span class='badge-hot'>HOT</span>":"" %>
                <a href='/User/ProductDetail.aspx?slug=<%# Eval("Slug") %>'><img class="prod-img" src='<%# string.IsNullOrEmpty(Eval("MainImage")?.ToString())?"https://via.placeholder.com/200x200/F8F9FA/1A1A2E?text=Product":"/Assets/images/products/"+Eval("MainImage") %>' alt='<%# Eval("Name") %>' loading="lazy" /></a>
                <div class="prod-actions"><button class="act-btn wl-btn" data-id='<%# Eval("ProductID") %>'><i class="far fa-heart"></i></button></div>
              </div>
              <div class="prod-body">
                <p class="prod-cat"><%# Eval("CategoryName") %></p>
                <a href='/User/ProductDetail.aspx?slug=<%# Eval("Slug") %>' class="text-decoration-none"><p class="prod-name"><%# Eval("Name") %></p></a>
                <div class="price-wrap">
                  <span class="price-now">Rs. <%# string.Format("{0:N0}",Convert.ToDecimal(Eval("DiscountPrice"))>0?Eval("DiscountPrice"):Eval("Price")) %></span>
                  <%# Convert.ToDecimal(Eval("DiscountPrice"))>0?"<span class='price-old'>Rs. "+string.Format("{0:N0}",Eval("Price"))+"</span>":"" %>
                </div>
                <button class="btn-cart" data-id='<%# Eval("ProductID") %>' <%# Convert.ToInt32(Eval("Stock"))==0?"disabled":"" %>><i class="fas fa-shopping-cart me-1"></i><%# Convert.ToInt32(Eval("Stock"))==0?"Out of Stock":"Add to Cart" %></button>
              </div>
            </div>
          </div>
        </ItemTemplate>
        </asp:Repeater>
      </div>
      <asp:Panel ID="pnlEmpty" runat="server" Visible="false">
        <div class="text-center py-5"><i class="fas fa-search" style="font-size:60px;color:#dee2e6;display:block;margin-bottom:16px"></i><h5 style="color:#6c757d">No products found</h5><a href="/User/Products.aspx" class="btn-em mt-3">View All</a></div>
      </asp:Panel>
      <asp:Panel ID="pnlPager" runat="server" Visible="false">
        <nav class="mt-4"><ul class="pagination justify-content-center em-page">
          <asp:Repeater ID="rptPager" runat="server">
          <ItemTemplate><li class='page-item <%# (bool)Eval("Current")?"active":"" %>'><a class="page-link" href='<%# Eval("Url") %>'><%# Eval("Lbl") %></a></li></ItemTemplate>
          </asp:Repeater>
        </ul></nav>
      </asp:Panel>
    </div>
  </div>
</div>
</asp:Content>
<asp:Content ContentPlaceHolderID="cphScripts" runat="server">
<style>.filter-link{display:block;padding:6px 8px;font-size:13.5px;color:#555;border-radius:6px;text-decoration:none;transition:all .2s;margin-bottom:2px}.filter-link:hover,.filter-link.active{background:rgba(255,107,53,.1);color:var(--primary);font-weight:700}</style>
<script>
function applyPrice(){
  var u=new URL(window.location.href);
  var mn=document.getElementById('minP').value, mx=document.getElementById('maxP').value;
  if(mn)u.searchParams.set('minP',mn); else u.searchParams.delete('minP');
  if(mx)u.searchParams.set('maxP',mx); else u.searchParams.delete('maxP');
  u.searchParams.delete('page'); window.location=u.toString();
}
</script>
</asp:Content>
