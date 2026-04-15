<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="OrderDetail.aspx.cs" Inherits="ElectroMart.OrderDetailPage" %>
<asp:Content ContentPlaceHolderID="cphTitle" runat="server">Order Detail</asp:Content>
<asp:Content ContentPlaceHolderID="cphMain" runat="server">
<div class="container py-4" style="max-width:800px">
  <div class="d-flex align-items-center gap-3 mb-4">
    <a href="/User/Orders.aspx" class="btn-view"><i class="fas fa-arrow-left"></i> Back</a>
    <h2 class="section-title mb-0">Order #<asp:Literal ID="litCode" runat="server" /></h2>
  </div>
  <div class="row">
    <div class="col-md-8 mb-4">
      <div style="background:#fff;border-radius:12px;box-shadow:0 2px 15px rgba(0,0,0,.07);padding:22px;margin-bottom:16px">
        <h5 style="font-family:Poppins,sans-serif;font-weight:700;margin-bottom:14px">Items Ordered</h5>
        <asp:Repeater ID="rptItems" runat="server">
        <ItemTemplate>
          <div class="d-flex justify-content-between align-items-center py-2" style="border-bottom:1px solid var(--border)">
            <div><p style="font-weight:700;font-size:14px;margin:0"><%# Eval("ProductName") %></p><p style="font-size:12px;color:#6c757d;margin:0">Qty: <%# Eval("Quantity") %> × Rs. <%# string.Format("{0:N0}",Eval("Price")) %></p></div>
            <strong style="color:var(--primary)">Rs. <%# string.Format("{0:N0}",Convert.ToDecimal(Eval("Price"))*Convert.ToInt32(Eval("Quantity"))) %></strong>
          </div>
        </ItemTemplate>
        </asp:Repeater>
        <div class="d-flex justify-content-between mt-3"><span style="color:#6c757d">Subtotal</span><span>Rs. <asp:Literal ID="litSub" runat="server" /></span></div>
        <div class="d-flex justify-content-between mt-1"><span style="color:#6c757d">Delivery</span><span>Rs. <asp:Literal ID="litDel" runat="server" /></span></div>
        <div class="d-flex justify-content-between mt-1" style="font-size:16px;font-weight:700"><span>Total</span><span style="color:var(--primary)">Rs. <asp:Literal ID="litTotal" runat="server" /></span></div>
      </div>
      <div style="background:#fff;border-radius:12px;box-shadow:0 2px 15px rgba(0,0,0,.07);padding:22px">
        <h5 style="font-family:Poppins,sans-serif;font-weight:700;margin-bottom:14px">Delivery Address</h5>
        <p style="font-weight:700;margin-bottom:3px"><asp:Literal ID="litName" runat="server" /></p>
        <p style="color:#555;margin-bottom:2px"><asp:Literal ID="litAddr" runat="server" /></p>
        <p style="color:#555;margin-bottom:2px"><asp:Literal ID="litCity" runat="server" /></p>
        <p style="color:#555;margin-bottom:0"><i class="fas fa-phone me-1"></i><asp:Literal ID="litPhone" runat="server" /></p>
      </div>
    </div>
    <div class="col-md-4">
      <div style="background:#fff;border-radius:12px;box-shadow:0 2px 15px rgba(0,0,0,.07);padding:22px">
        <h5 style="font-family:Poppins,sans-serif;font-weight:700;margin-bottom:14px">Order Info</h5>
        <div class="d-flex justify-content-between mb-2 pb-2" style="border-bottom:1px solid var(--border)"><span style="color:#6c757d;font-size:13px">Status</span><span class='s-badge s-<%# statusClass %>'><asp:Literal ID="litStatus" runat="server" /></span></div>
        <div class="d-flex justify-content-between mb-2 pb-2" style="border-bottom:1px solid var(--border)"><span style="color:#6c757d;font-size:13px">Payment</span><span style="font-size:13px;font-weight:700"><asp:Literal ID="litPay" runat="server" /></span></div>
        <div class="d-flex justify-content-between"><span style="color:#6c757d;font-size:13px">Date</span><span style="font-size:13px"><asp:Literal ID="litDate" runat="server" /></span></div>
      </div>
    </div>
  </div>
</div>
</asp:Content>
