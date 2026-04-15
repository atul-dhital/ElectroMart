<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Wishlist.aspx.cs" Inherits="ElectroMart.WishlistPage" %>
<asp:Content ContentPlaceHolderID="cphTitle" runat="server">Wishlist</asp:Content>
<asp:Content ContentPlaceHolderID="cphMain" runat="server">
<div class="container py-4">
  <h2 class="section-title">My Wishlist</h2>
  <asp:Panel ID="pnlEmpty" runat="server" Visible="false">
    <div class="text-center py-5"><i class="fas fa-heart-broken" style="font-size:60px;color:#dee2e6;display:block;margin-bottom:16px"></i><h5 style="color:#6c757d">Your wishlist is empty</h5><a href="/User/Products.aspx" class="btn-em mt-3">Explore Products</a></div>
  </asp:Panel>
  <div class="row g-3">
    <asp:Repeater ID="rptWL" runat="server">
    <ItemTemplate>
      <div class="col-6 col-md-3">
        <div class="prod-card">
          <div class="prod-img-wrap">
            <div class="prod-actions" style="opacity:1"><button class="act-btn wl-btn wl-active" data-id='<%# Eval("ProductID") %>'><i class="fas fa-heart"></i></button></div>
            <a href='/User/ProductDetail.aspx?slug=<%# Eval("Slug") %>'><img class="prod-img" src='<%# string.IsNullOrEmpty(Eval("MainImage")?.ToString())?"https://via.placeholder.com/200x200/F8F9FA/1A1A2E?text=P":"/Assets/images/products/"+Eval("MainImage") %>' alt='<%# Eval("Name") %>' /></a>
          </div>
          <div class="prod-body">
            <a href='/User/ProductDetail.aspx?slug=<%# Eval("Slug") %>' class="text-decoration-none"><p class="prod-name"><%# Eval("Name") %></p></a>
            <div class="price-wrap"><span class="price-now">Rs. <%# string.Format("{0:N0}",Convert.ToDecimal(Eval("DiscountPrice"))>0?Eval("DiscountPrice"):Eval("Price")) %></span></div>
            <button class="btn-cart" data-id='<%# Eval("ProductID") %>'><i class="fas fa-shopping-cart me-1"></i>Add to Cart</button>
          </div>
        </div>
      </div>
    </ItemTemplate>
    </asp:Repeater>
  </div>
</div>
</asp:Content>
