<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="ProductDetail.aspx.cs" Inherits="ElectroMart.ProductDetailPage" %>
<asp:Content ContentPlaceHolderID="cphTitle" runat="server"><asp:Literal ID="litTitle" runat="server" /></asp:Content>
<asp:Content ContentPlaceHolderID="cphMain" runat="server">
<asp:Panel ID="pnlNotFound" runat="server" Visible="false">
  <div class="container text-center py-5"><i class="fas fa-box-open" style="font-size:60px;color:#dee2e6;display:block;margin-bottom:16px"></i><h4>Product not found</h4><a href="/User/Products.aspx" class="btn-em mt-3">Browse Products</a></div>
</asp:Panel>
<asp:Panel ID="pnlProd" runat="server" Visible="false">
<div class="container py-4">
  <nav style="margin-bottom:18px"><ol class="breadcrumb" style="background:none;padding:0;font-size:13px">
    <li class="breadcrumb-item"><a href="/Default.aspx" style="color:var(--primary)">Home</a></li>
    <li class="breadcrumb-item"><a href="/User/Products.aspx" style="color:var(--primary)">Shop</a></li>
    <li class="breadcrumb-item active"><asp:Literal ID="litBread" runat="server" /></li>
  </ol></nav>
  <div class="row">
    <div class="col-md-5 mb-4">
      <div class="pd-img-wrap"><img id="mainImg" src="" alt="" /></div>
      <div class="thumb-row" id="thumbRow"></div>
    </div>
    <div class="col-md-7">
      <p style="font-size:11px;color:var(--primary);font-weight:700;text-transform:uppercase;letter-spacing:1px;margin-bottom:6px"><asp:Literal ID="litBrand" runat="server" /></p>
      <h1 style="font-family:Poppins,sans-serif;font-size:1.55rem;font-weight:700;color:#1A1A2E;line-height:1.3;margin-bottom:12px"><asp:Literal ID="litName" runat="server" /></h1>
      <div class="d-flex align-items-center mb-3">
        <div class="me-3"><asp:Literal ID="litStars" runat="server" /></div>
        <span style="font-size:13px;color:#6c757d">(<asp:Literal ID="litRevCount" runat="server" /> reviews)</span>
        <asp:Panel ID="pnlInStock" runat="server" Visible="false"><span class="ms-3" style="background:#d4edda;color:#155724;padding:3px 12px;border-radius:20px;font-size:12px;font-weight:700"><i class="fas fa-check-circle me-1"></i>In Stock</span></asp:Panel>
        <asp:Panel ID="pnlOOS" runat="server" Visible="false"><span class="ms-3" style="background:#f8d7da;color:#721c24;padding:3px 12px;border-radius:20px;font-size:12px;font-weight:700"><i class="fas fa-times-circle me-1"></i>Out of Stock</span></asp:Panel>
      </div>
      <div class="price-wrap mb-3" style="margin-bottom:20px">
        <span class="price-now" style="font-size:1.9rem">Rs. <asp:Literal ID="litPrice" runat="server" /></span>
        <asp:Panel ID="pnlOldPrice" runat="server" Visible="false" style="display:inline">
          <span class="price-old" style="font-size:1rem">Rs. <asp:Literal ID="litOld" runat="server" /></span>
          <span class="disc-pct" style="font-size:13px"><asp:Literal ID="litDisc" runat="server" />% OFF</span>
        </asp:Panel>
      </div>
      <p style="color:#555;font-size:14.5px;line-height:1.8;margin-bottom:22px"><asp:Literal ID="litDesc" runat="server" /></p>
      <div class="d-flex align-items-center gap-3 mb-3" style="flex-wrap:wrap">
        <div class="d-flex align-items-center" style="border:1.5px solid #dee2e6;border-radius:8px;overflow:hidden">
          <button id="btnDec" style="width:36px;height:42px;background:#f8f9fa;border:none;font-size:16px;cursor:pointer">−</button>
          <input id="detQty" type="number" value="1" min="1" style="width:52px;height:42px;text-align:center;border:none;outline:none;font-size:15px;font-weight:700" />
          <button id="btnInc" style="width:36px;height:42px;background:#f8f9fa;border:none;font-size:16px;cursor:pointer">+</button>
        </div>
        <button class="btn-cart" id="btnDetCart" data-id='<asp:Literal ID="litPID" runat="server" />' style="flex:1;padding:12px;font-size:15px;min-width:160px"><i class="fas fa-shopping-cart me-2"></i>Add to Cart</button>
        <button class="act-btn wl-btn" data-id='<asp:Literal ID="litPIDWL" runat="server" />' style="width:44px;height:44px;border-radius:8px;font-size:18px"><i class="far fa-heart"></i></button>
      </div>
      <div style="background:#F8F9FA;border-radius:10px;padding:14px;font-size:13.5px">
        <div class="d-flex mb-2"><span style="width:110px;color:#6c757d;font-weight:700">SKU:</span><span><asp:Literal ID="litSKU" runat="server" /></span></div>
        <div class="d-flex mb-2"><span style="width:110px;color:#6c757d;font-weight:700">Category:</span><span><asp:Literal ID="litCat" runat="server" /></span></div>
        <div class="d-flex"><span style="width:110px;color:#6c757d;font-weight:700">Delivery:</span><span><i class="fas fa-truck me-1" style="color:var(--primary)"></i>Same day KTM · 2–3 days others</span></div>
      </div>
    </div>
  </div>
  <%-- TABS --%>
  <div class="mt-5">
    <ul class="nav nav-tabs" style="border-bottom:2px solid var(--border)">
      <li class="nav-item"><a class="nav-link active fw-bold" data-bs-toggle="tab" href="#tabDesc">Description</a></li>
      <li class="nav-item"><a class="nav-link fw-bold" data-bs-toggle="tab" href="#tabRev">Reviews (<asp:Literal ID="litRevTab" runat="server" />)</a></li>
    </ul>
    <div class="tab-content pt-4">
      <div id="tabDesc" class="tab-pane fade show active"><div style="font-size:14.5px;line-height:1.9;color:#444;max-width:720px"><asp:Literal ID="litFullDesc" runat="server" /></div></div>
      <div id="tabRev" class="tab-pane fade">
        <asp:Repeater ID="rptRevs" runat="server">
        <ItemTemplate>
          <div style="border-bottom:1px solid var(--border);padding:16px 0">
            <div class="d-flex justify-content-between">
              <div>
                <strong style="font-size:15px"><%# Eval("UserName") %></strong>
                <div style="color:#ffc107;font-size:13px;margin:4px 0"><%# new string('★', Convert.ToInt32(Eval("Rating"))) %><span style="color:#dee2e6"><%# new string('★', 5-Convert.ToInt32(Eval("Rating"))) %></span></div>
                <p style="font-size:14px;color:#555;margin:0"><%# Server.HtmlEncode(Eval("Body")?.ToString() ?? "") %></p>
              </div>
              <small style="color:#adb5bd"><%# Convert.ToDateTime(Eval("CreatedAt")).ToString("MMM dd, yyyy") %></small>
            </div>
          </div>
        </ItemTemplate>
        </asp:Repeater>
        <asp:Panel ID="pnlNoRev" runat="server" Visible="false"><p style="color:#6c757d;padding:16px 0">No reviews yet.</p></asp:Panel>
        <asp:Panel ID="pnlWriteRev" runat="server" Visible="false">
        <div style="background:#F8F9FA;border-radius:12px;padding:22px;margin-top:22px">
          <h5 style="font-family:Poppins,sans-serif;font-weight:700;margin-bottom:14px">Write a Review</h5>
          <asp:Panel ID="pnlRevErr" runat="server" Visible="false"><div class="em-alert error mb-3"><asp:Literal ID="litRevErr" runat="server" /></div></asp:Panel>
          <div class="em-group"><label class="em-label">Rating *</label>
            <div style="display:flex;flex-direction:row-reverse;gap:6px;width:fit-content">
              <% for(int s=5;s>=1;s--) { %><input type="radio" name="starRating" value="<%=s%>" id="s<%=s%>" style="display:none" /><label for="s<%=s%>" style="font-size:28px;color:#dee2e6;cursor:pointer;transition:color .2s" onmouseover="hoverStar(<%=s%>)" onmouseout="resetStars()" onclick="pickStar(<%=s%>)">★</label><% } %>
            </div>
            <asp:HiddenField ID="hfRating" runat="server" Value="0" />
          </div>
          <div class="em-group"><label class="em-label">Your Review *</label><asp:TextBox ID="txtRev" runat="server" CssClass="em-input" TextMode="MultiLine" Rows="4" placeholder="Share your experience..." /></div>
          <asp:Button ID="btnRev" runat="server" Text="Submit Review" CssClass="btn-em" OnClick="btnRev_Click" />
        </div>
        </asp:Panel>
        <asp:Panel ID="pnlLoginRev" runat="server" Visible="false"><div class="em-alert info mt-3"><i class="fas fa-info-circle"></i><a href="/User/Login.aspx" style="color:var(--primary);font-weight:700">Login</a> to write a review.</div></asp:Panel>
      </div>
    </div>
  </div>
  <%-- RELATED --%>
  <div class="mt-5">
    <div class="section-hdr"><h3 class="section-title mb-0">Related Products</h3></div>
    <div class="row g-3">
      <asp:Repeater ID="rptRelated" runat="server">
      <ItemTemplate>
        <div class="col-6 col-md-3">
          <div class="prod-card">
            <div class="prod-img-wrap"><a href='/User/ProductDetail.aspx?slug=<%# Eval("Slug") %>'><img class="prod-img" src='<%# string.IsNullOrEmpty(Eval("MainImage")?.ToString())?"https://via.placeholder.com/200x200/F8F9FA/1A1A2E?text=P":"/Assets/images/products/"+Eval("MainImage") %>' alt='<%# Eval("Name") %>' loading="lazy" /></a></div>
            <div class="prod-body"><a href='/User/ProductDetail.aspx?slug=<%# Eval("Slug") %>' class="text-decoration-none"><p class="prod-name"><%# Eval("Name") %></p></a><div class="price-wrap"><span class="price-now">Rs. <%# string.Format("{0:N0}",Convert.ToDecimal(Eval("DiscountPrice"))>0?Eval("DiscountPrice"):Eval("Price")) %></span></div><button class="btn-cart" data-id='<%# Eval("ProductID") %>'><i class="fas fa-shopping-cart me-1"></i>Add to Cart</button></div>
          </div>
        </div>
      </ItemTemplate>
      </asp:Repeater>
    </div>
  </div>
</div>
</asp:Panel>
</asp:Content>
<asp:Content ContentPlaceHolderID="cphScripts" runat="server">
<script>
var imgs = <%=imgsJson%>;
if(imgs&&imgs.length){ $('#mainImg').attr('src',imgs[0].s); var h=''; imgs.forEach(function(im,i){h+='<img src="'+im.s+'" class="thumb'+(i===0?' active':'')+'" data-full="'+im.s+'" />'}); $('#thumbRow').html(h); }
function hoverStar(n){$('.star-lbl').each(function(){$(this).css('color',parseInt($(this).attr('data-s'))<=n?'#ffc107':'#dee2e6');})}
function resetStars(){var v=parseInt($('#<%=hfRating.ClientID%>').val());$('.star-lbl').each(function(){$(this).css('color',parseInt($(this).attr('data-s'))<=v?'#ffc107':'#dee2e6');})}
function pickStar(n){$('#<%=hfRating.ClientID%>').val(n);resetStars();}
</script>
</asp:Content>
