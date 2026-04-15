<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="OrderConfirm.aspx.cs" Inherits="ElectroMart.OrderConfirmPage" %>
<asp:Content ContentPlaceHolderID="cphTitle" runat="server">Order Confirmed</asp:Content>
<asp:Content ContentPlaceHolderID="cphMain" runat="server">
<div class="container py-5">
  <div style="max-width:540px;margin:0 auto;background:#fff;border-radius:16px;padding:44px;box-shadow:0 4px 30px rgba(0,0,0,.1);text-align:center">
    <div style="width:78px;height:78px;background:#d4edda;border-radius:50%;display:flex;align-items:center;justify-content:center;margin:0 auto 20px"><i class="fas fa-check" style="font-size:34px;color:#28a745"></i></div>
    <h3 style="font-family:Poppins,sans-serif;font-weight:700;color:#1A1A2E;margin-bottom:8px">Order Placed!</h3>
    <p style="color:#6c757d">Thank you for shopping with ElectroMart.</p>
    <div style="background:#F8F9FA;border-radius:10px;padding:18px;margin:20px 0;text-align:left">
      <div class="d-flex justify-content-between mb-2"><span style="color:#6c757d">Order Code</span><strong style="color:var(--primary)"><asp:Literal ID="litCode" runat="server" /></strong></div>
      <div class="d-flex justify-content-between mb-2"><span style="color:#6c757d">Total Amount</span><strong>Rs. <asp:Literal ID="litTotal" runat="server" /></strong></div>
      <div class="d-flex justify-content-between"><span style="color:#6c757d">Payment</span><span class="s-badge s-pending"><asp:Literal ID="litPay" runat="server" /></span></div>
    </div>
    <p style="font-size:13.5px;color:#6c757d">Our team will contact you to confirm delivery.</p>
    <a href="/User/Orders.aspx" class="btn-em me-2">Track Order</a>
    <a href="/Default.aspx" class="btn-outline-em">Continue Shopping</a>
  </div>
</div>
</asp:Content>
