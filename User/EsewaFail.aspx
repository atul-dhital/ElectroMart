<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="EsewaFail.aspx.cs" Inherits="ElectroMart.EsewaFailPage" %>
<asp:Content ContentPlaceHolderID="cphTitle" runat="server">Payment return received</asp:Content>
<asp:Content ContentPlaceHolderID="cphMain" runat="server">
<div class="container py-5">
  <div style="max-width:520px;margin:0 auto;background:#fff;border-radius:16px;padding:44px;box-shadow:0 4px 30px rgba(0,0,0,.1);text-align:center">
    <div style="width:78px;height:78px;background:#f8d7da;border-radius:50%;display:flex;align-items:center;justify-content:center;margin:0 auto 20px"><i class="fas fa-times" style="font-size:34px;color:#dc3545"></i></div>
    <h3 style="font-family:Poppins,sans-serif;font-weight:700;color:#1A1A2E;margin-bottom:8px">Payment return received</h3>
    <p style="color:#6c757d;margin-bottom:24px">No order status has been changed by this page. Check My Orders for the current status.</p>
    <a href="/User/Orders.aspx" class="btn-em me-2">My Orders</a>
    <a href="/Default.aspx" class="btn-outline-em">Continue Shopping</a>
  </div>
</div>
</asp:Content>
