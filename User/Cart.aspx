<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Cart.aspx.cs" Inherits="ElectroMart.CartPage" %>
<asp:Content ContentPlaceHolderID="cphTitle" runat="server">My Cart</asp:Content>
<asp:Content ContentPlaceHolderID="cphMain" runat="server">
<div class="container py-4">
  <h2 class="section-title">Shopping Cart</h2>
  <asp:Panel ID="pnlEmpty" runat="server" Visible="false">
    <div class="text-center py-5"><i class="fas fa-shopping-cart" style="font-size:70px;color:#dee2e6;display:block;margin-bottom:16px"></i><h4 style="color:#6c757d">Your cart is empty</h4><a href="/User/Products.aspx" class="btn-em mt-3"><i class="fas fa-shopping-bag me-2"></i>Shop Now</a></div>
  </asp:Panel>
  <asp:Panel ID="pnlCart" runat="server" Visible="false">
  <div class="row">
    <div class="col-lg-8 mb-4">
      <div style="overflow-x:auto">
        <table class="cart-tbl">
          <thead><tr><th>Product</th><th class="text-center">Qty</th><th class="text-end">Subtotal</th><th></th></tr></thead>
          <tbody id="cartBody">
            <asp:Repeater ID="rptCart" runat="server">
            <ItemTemplate>
              <tr data-price='<%# Eval("UnitPrice") %>'>
                <td>
                  <div class="d-flex align-items-center gap-3">
                    <img src='<%# string.IsNullOrEmpty(Eval("MainImage")?.ToString())?"https://via.placeholder.com/70x70/F8F9FA/1A1A2E?text=P":"/Assets/images/products/"+Eval("MainImage") %>' class="cart-img" alt='<%# Eval("Name") %>' />
                    <div><a href='/User/ProductDetail.aspx?slug=<%# Eval("Slug") %>' style="font-weight:700;font-size:14px;color:#1A1A2E"><%# Eval("Name") %></a><p style="color:#6c757d;font-size:13px;margin:3px 0 0">Rs. <%# string.Format("{0:N0}",Eval("UnitPrice")) %> each</p></div>
                  </div>
                </td>
                <td class="text-center">
                  <div class="d-inline-flex align-items-center qty-grp">
                    <button class="qty-btn" data-dir="dec" data-cid='<%# Eval("CartID") %>' style="width:30px;height:34px;background:#f8f9fa;border:1px solid #dee2e6;border-radius:6px 0 0 6px;cursor:pointer">−</button>
                    <input class="qty-inp" type="number" value='<%# Eval("Quantity") %>' style="width:48px;height:34px;text-align:center;border-top:1px solid #dee2e6;border-bottom:1px solid #dee2e6;border-left:none;border-right:none;outline:none" />
                    <button class="qty-btn" data-dir="inc" data-cid='<%# Eval("CartID") %>' style="width:30px;height:34px;background:#f8f9fa;border:1px solid #dee2e6;border-radius:0 6px 6px 0;cursor:pointer">+</button>
                  </div>
                </td>
                <td class="text-end"><strong class="line-total" style="color:var(--primary);font-size:15px">Rs. <%# string.Format("{0:N0}",Eval("LineTotal")) %></strong></td>
                <td><button class="btn-remove" data-cid='<%# Eval("CartID") %>' style="background:none;border:none;color:#dc3545;cursor:pointer;font-size:17px"><i class="fas fa-trash-alt"></i></button></td>
              </tr>
            </ItemTemplate>
            </asp:Repeater>
          </tbody>
        </table>
      </div>
      <a href="/User/Products.aspx" style="font-size:14px;color:var(--primary);display:inline-block;margin-top:12px"><i class="fas fa-arrow-left me-1"></i>Continue Shopping</a>
    </div>
    <div class="col-lg-4">
      <div class="order-summary">
        <h5 style="font-family:Poppins,sans-serif;font-weight:700;margin-bottom:18px">Order Summary</h5>
        <div class="sum-row"><span>Subtotal</span><span id="cartSub">Rs. <asp:Literal ID="litSub" runat="server" /></span></div>
        <div class="sum-row"><span>Delivery</span><span id="cartDel"><asp:Literal ID="litDel" runat="server" /></span></div>
        <div class="sum-row" id="discRow" style="display:none;color:var(--success)"><span>Discount</span><span id="discDisplay"></span></div>
        <div class="sum-row" style="border-top:2px solid var(--border);margin-top:8px;padding-top:14px"><span class="sum-total">Total</span><span class="sum-total" id="cartTotal" style="color:var(--primary)">Rs. <asp:Literal ID="litTotal" runat="server" /></span></div>
        <div class="mt-3">
          <label style="font-size:13px;font-weight:700;color:#555;display:block;margin-bottom:6px">Coupon Code</label>
          <div class="d-flex gap-2">
            <input type="text" id="couponCode" class="em-input" placeholder="Enter code" style="text-transform:uppercase;font-size:13px" />
            <button id="btnCoupon" class="btn-em" style="padding:9px 14px;font-size:13px;white-space:nowrap">Apply</button>
          </div>
          <div id="couponMsg" class="mt-1" style="font-size:13px"></div>
          <input type="hidden" id="discountAmt" value="0" />
          <input type="hidden" id="rawSub" value='<asp:Literal ID="litRawSub" runat="server" />' />
          <input type="hidden" id="appliedCoupon" />
        </div>
        <a href="/User/Checkout.aspx" class="btn-em w-100 mt-4 text-center d-block" style="padding:13px;font-size:15px"><i class="fas fa-lock me-2"></i>Proceed to Checkout</a>
        <p class="text-center mt-2 mb-0" style="font-size:12px;color:#6c757d"><i class="fas fa-shield-alt me-1" style="color:var(--success)"></i>Secure 256-bit SSL checkout</p>
      </div>
    </div>
  </div>
  </asp:Panel>
</div>
</asp:Content>
