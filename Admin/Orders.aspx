<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeBehind="Orders.aspx.cs" Inherits="ElectroMart.AdminOrders" %>
<asp:Content ContentPlaceHolderID="cphTitle" runat="server">Orders</asp:Content>
<asp:Content ContentPlaceHolderID="cphPageTitle" runat="server">Orders</asp:Content>
<asp:Content ContentPlaceHolderID="cphAdmin" runat="server">
<div class="pg-hdr"><h1>All Orders</h1></div>
<div class="d-flex gap-2 mb-3 flex-wrap">
  <% string cs=Request.QueryString["s"]??""; %>
  <a href="/Admin/Orders.aspx" class='<%=string.IsNullOrEmpty(cs)?"btn-primary-a":"btn-view"%> btn-sm'>All</a>
  <a href="/Admin/Orders.aspx?s=Pending" class='<%=cs=="Pending"?"btn-primary-a":"btn-view"%> btn-sm'>Pending</a>
  <a href="/Admin/Orders.aspx?s=Processing" class='<%=cs=="Processing"?"btn-primary-a":"btn-view"%> btn-sm'>Processing</a>
  <a href="/Admin/Orders.aspx?s=Shipped" class='<%=cs=="Shipped"?"btn-primary-a":"btn-view"%> btn-sm'>Shipped</a>
  <a href="/Admin/Orders.aspx?s=Delivered" class='<%=cs=="Delivered"?"btn-primary-a":"btn-view"%> btn-sm'>Delivered</a>
  <a href="/Admin/Orders.aspx?s=Cancelled" class='<%=cs=="Cancelled"?"btn-primary-a":"btn-view"%> btn-sm'>Cancelled</a>
</div>
<div class="a-card"><div style="overflow-x:auto">
  <table class="a-tbl">
    <thead><tr><th>Code</th><th>Customer</th><th>City</th><th>Items</th><th>Total</th><th>Payment</th><th>Status</th><th>Date</th><th></th></tr></thead>
    <tbody>
      <asp:Repeater ID="rptOrds" runat="server">
      <ItemTemplate>
        <tr>
          <td><strong><%# Eval("OrderCode") %></strong></td>
          <td><div style="font-size:13.5px;font-weight:600"><%# Eval("CustomerName") %></div><div style="font-size:12px;color:#adb5bd"><%# Eval("ShipPhone") %></div></td>
          <td style="font-size:13px"><%# Eval("ShipCity") %></td>
          <td style="text-align:center"><%# Eval("ItemCount") %></td>
          <td><strong style="color:var(--primary)">Rs. <%# string.Format("{0:N0}",Eval("Total")) %></strong></td>
          <td><div style="font-size:12px"><%# Eval("PaymentMethod") %></div><span class='sb <%# Eval("PaymentStatus").ToString()=="Paid"?"sb-paid":"sb-unpaid" %>'><%# Eval("PaymentStatus") %></span></td>
          <td><span class='sb sb-<%# Eval("Status").ToString().ToLower() %>'><%# Eval("Status") %></span></td>
          <td style="font-size:12px;color:#6c757d;white-space:nowrap"><%# Convert.ToDateTime(Eval("PlacedAt")).ToString("MMM dd, yyyy") %></td>
          <td><a href='/Admin/OrderDetail.aspx?id=<%# Eval("OrderID") %>' class="btn-view btn-sm"><i class="fas fa-eye"></i></a></td>
        </tr>
      </ItemTemplate>
      </asp:Repeater>
    </tbody>
  </table>
</div></div>
</asp:Content>
