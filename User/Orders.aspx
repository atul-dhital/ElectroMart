<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Orders.aspx.cs" Inherits="ElectroMart.OrdersPage" %>
<asp:Content ContentPlaceHolderID="cphTitle" runat="server">My Orders</asp:Content>
<asp:Content ContentPlaceHolderID="cphMain" runat="server">
<div class="container py-4">
  <h2 class="section-title">My Orders</h2>
  <asp:Panel ID="pnlNone" runat="server" Visible="false">
    <div class="text-center py-5"><i class="fas fa-box-open" style="font-size:60px;color:#dee2e6;display:block;margin-bottom:16px"></i><h5 style="color:#6c757d">No orders yet</h5><a href="/User/Products.aspx" class="btn-em mt-3">Start Shopping</a></div>
  </asp:Panel>
  <asp:Repeater ID="rptOrders" runat="server">
  <ItemTemplate>
    <div style="background:#fff;border-radius:12px;box-shadow:0 2px 15px rgba(0,0,0,.07);padding:20px;margin-bottom:16px">
      <div class="d-flex justify-content-between align-items-start flex-wrap">
        <div><h6 style="font-family:Poppins,sans-serif;font-weight:700;margin-bottom:3px">Order #<%# Eval("OrderCode") %></h6><p style="font-size:13px;color:#6c757d;margin:0"><%# Convert.ToDateTime(Eval("PlacedAt")).ToString("MMM dd, yyyy hh:mm tt") %></p></div>
        <span class='s-badge s-<%# Eval("Status").ToString().ToLower() %>'><%# Eval("Status") %></span>
      </div>
      <hr style="margin:12px 0" />
      <div class="row">
        <div class="col-4"><small style="color:#adb5bd;display:block">Items</small><strong><%# Eval("ItemCount") %></strong></div>
        <div class="col-4"><small style="color:#adb5bd;display:block">Total</small><strong style="color:var(--primary)">Rs. <%# string.Format("{0:N0}",Eval("Total")) %></strong></div>
        <div class="col-4 text-end"><a href='/User/OrderDetail.aspx?id=<%# Eval("OrderID") %>' class="btn-view"><i class="fas fa-eye"></i> View</a></div>
      </div>
    </div>
  </ItemTemplate>
  </asp:Repeater>
</div>
</asp:Content>
