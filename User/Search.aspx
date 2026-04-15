<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Search.aspx.cs" Inherits="ElectroMart.SearchPage" %>
<asp:Content ContentPlaceHolderID="cphTitle" runat="server">Search</asp:Content>
<asp:Content ContentPlaceHolderID="cphMain" runat="server">
<div class="container py-4">
  <div class="section-hdr">
    <h2 class="section-title mb-0">Results for "<asp:Literal ID="litQ" runat="server" />"</h2>
    <span style="color:#6c757d;font-size:14px"><asp:Literal ID="litCount" runat="server" /> found</span>
  </div>
  <asp:Panel ID="pnlNone" runat="server" Visible="false">
    <div class="text-center py-5"><i class="fas fa-search" style="font-size:60px;color:#dee2e6;display:block;margin-bottom:16px"></i><h5 style="color:#6c757d">No results found</h5><a href="/User/Products.aspx" class="btn-em mt-3">Browse All</a></div>
  </asp:Panel>
  <div class="row g-3">
    <asp:Repeater ID="rptRes" runat="server">
    <ItemTemplate>
      <div class="col-6 col-md-3">
        <div class="prod-card">
          <div class="prod-img-wrap">
            <a href='/User/ProductDetail.aspx?slug=<%# Eval("Slug") %>'><img class="prod-img" src='<%# string.IsNullOrEmpty(Eval("MainImage")?.ToString())?"https://via.placeholder.com/200x200/F8F9FA/1A1A2E?text=P":"/Assets/images/products/"+Eval("MainImage") %>' alt='<%# Eval("Name") %>' loading="lazy" /></a>
            <div class="prod-actions"><button class="act-btn wl-btn" data-id='<%# Eval("ProductID") %>'><i class="far fa-heart"></i></button></div>
          </div>
          <div class="prod-body">
            <p class="prod-cat"><%# Eval("CategoryName") %></p>
            <a href='/User/ProductDetail.aspx?slug=<%# Eval("Slug") %>' class="text-decoration-none"><p class="prod-name"><%# Eval("Name") %></p></a>
            <div class="price-wrap"><span class="price-now">Rs. <%# string.Format("{0:N0}",Convert.ToDecimal(Eval("DiscountPrice"))>0?Eval("DiscountPrice"):Eval("Price")) %></span><%# Convert.ToDecimal(Eval("DiscountPrice"))>0?"<span class='price-old'>Rs. "+string.Format("{0:N0}",Eval("Price"))+"</span>":"" %></div>
            <button class="btn-cart" data-id='<%# Eval("ProductID") %>'><i class="fas fa-shopping-cart me-1"></i>Add to Cart</button>
          </div>
        </div>
      </div>
    </ItemTemplate>
    </asp:Repeater>
  </div>
</div>
</asp:Content>
