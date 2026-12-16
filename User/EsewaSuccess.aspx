<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="EsewaSuccess.aspx.cs" Inherits="ElectroMart.EsewaSuccessPage" %>
<asp:Content ContentPlaceHolderID="cphTitle" runat="server">Payment verification pending</asp:Content>
<asp:Content ContentPlaceHolderID="cphMain" runat="server">
<div class="container py-5">
  <div style="max-width:520px;margin:0 auto;background:#fff;border-radius:16px;padding:44px;box-shadow:0 4px 30px rgba(0,0,0,.1);text-align:center">
    <div style="width:78px;height:78px;background:#fff3cd;border-radius:50%;display:flex;align-items:center;justify-content:center;margin:0 auto 20px"><i class="fas fa-info-circle" style="font-size:34px;color:#856404"></i></div>
    <h3 style="font-family:Poppins,sans-serif;font-weight:700;color:#1A1A2E;margin-bottom:8px">Payment verification pending</h3>
    <p style="color:#6c757d">A browser return does not confirm payment. Check your order status.</p>
    <p style="font-size:14px">Order: <strong style="color:var(--primary)"><asp:Literal ID="litCode" runat="server" /></strong></p>
    <a href="/User/Orders.aspx" class="btn-em me-2 mt-3">My Orders</a>
    <a href="/Default.aspx" class="btn-outline-em mt-3">Continue Shopping</a>
  </div>
</div>
</asp:Content>
