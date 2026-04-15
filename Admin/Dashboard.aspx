<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="ElectroMart.AdminDashboard" %>
<asp:Content ContentPlaceHolderID="cphTitle" runat="server">Dashboard</asp:Content>
<asp:Content ContentPlaceHolderID="cphPageTitle" runat="server">Dashboard Overview</asp:Content>
<asp:Content ContentPlaceHolderID="cphAdmin" runat="server">
<div class="row g-3 mb-4">
  <div class="col-sm-6 col-xl-3"><div class="stat-card"><div class="si orange"><i class="fas fa-shopping-bag"></i></div><div><div class="sv"><asp:Literal ID="litOrds" runat="server" /></div><div class="sl">Total Orders</div></div></div></div>
  <div class="col-sm-6 col-xl-3"><div class="stat-card"><div class="si green"><i class="fas fa-rupee-sign"></i></div><div><div class="sv">Rs. <asp:Literal ID="litRev" runat="server" /></div><div class="sl">Revenue</div></div></div></div>
  <div class="col-sm-6 col-xl-3"><div class="stat-card"><div class="si blue"><i class="fas fa-users"></i></div><div><div class="sv"><asp:Literal ID="litUsers" runat="server" /></div><div class="sl">Users</div></div></div></div>
  <div class="col-sm-6 col-xl-3"><div class="stat-card"><div class="si purple"><i class="fas fa-box"></i></div><div><div class="sv"><asp:Literal ID="litProds" runat="server" /></div><div class="sl">Active Products</div></div></div></div>
</div>
<div class="row g-3 mb-4">
  <div class="col-sm-4"><div class="stat-card"><div class="si orange"><i class="fas fa-clock"></i></div><div><div class="sv"><asp:Literal ID="litPend" runat="server" /></div><div class="sl">Pending</div></div></div></div>
  <div class="col-sm-4"><div class="stat-card"><div class="si blue"><i class="fas fa-truck"></i></div><div><div class="sv"><asp:Literal ID="litShip" runat="server" /></div><div class="sl">Shipped</div></div></div></div>
  <div class="col-sm-4"><div class="stat-card"><div class="si green"><i class="fas fa-check-double"></i></div><div><div class="sv"><asp:Literal ID="litDeliv" runat="server" /></div><div class="sl">Delivered</div></div></div></div>
</div>
<div class="row g-3">
  <div class="col-lg-8">
    <div class="a-card">
      <div class="a-card-hdr"><h5><i class="fas fa-list me-2" style="color:var(--primary)"></i>Recent Orders</h5><a href="/Admin/Orders.aspx" class="btn-view btn-sm">View All</a></div>
      <div style="overflow-x:auto">
        <table class="a-tbl">
          <thead><tr><th>Code</th><th>Customer</th><th>Total</th><th>Payment</th><th>Status</th><th>Date</th><th></th></tr></thead>
          <tbody>
            <asp:Repeater ID="rptOrds" runat="server">
            <ItemTemplate>
              <tr>
                <td><strong><%# Eval("OrderCode") %></strong></td>
                <td style="font-size:13px"><%# Eval("CustomerName") %></td>
                <td><strong style="color:var(--primary)">Rs. <%# string.Format("{0:N0}",Eval("Total")) %></strong></td>
                <td><span class='sb <%# Eval("PaymentStatus").ToString()=="Paid"?"sb-paid":"sb-unpaid" %>'><%# Eval("PaymentMethod") %></span></td>
                <td><span class='sb sb-<%# Eval("Status").ToString().ToLower() %>'><%# Eval("Status") %></span></td>
                <td style="font-size:12px;color:#6c757d"><%# Convert.ToDateTime(Eval("PlacedAt")).ToString("MMM dd, yyyy") %></td>
                <td><a href='/Admin/OrderDetail.aspx?id=<%# Eval("OrderID") %>' class="btn-view btn-sm"><i class="fas fa-eye"></i></a></td>
              </tr>
            </ItemTemplate>
            </asp:Repeater>
          </tbody>
        </table>
      </div>
    </div>
  </div>
  <div class="col-lg-4">
    <div class="a-card">
      <div class="a-card-hdr"><h5><i class="fas fa-exclamation-triangle me-2" style="color:#ffc107"></i>Low Stock</h5></div>
      <table class="a-tbl">
        <thead><tr><th>Product</th><th>Stock</th></tr></thead>
        <tbody>
          <asp:Repeater ID="rptLow" runat="server">
          <ItemTemplate>
            <tr>
              <td style="font-size:13px"><strong><%# Eval("Name") %></strong><div style="font-size:11px;color:#adb5bd"><%# Eval("SKU") %></div></td>
              <td><span class='sb <%# Convert.ToInt32(Eval("Stock"))==0?"sb-cancelled":"sb-pending" %>'><%# Eval("Stock") %></span></td>
            </tr>
          </ItemTemplate>
          </asp:Repeater>
        </tbody>
      </table>
    </div>
  </div>
</div>
</asp:Content>
