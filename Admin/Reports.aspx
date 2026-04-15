<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeBehind="Reports.aspx.cs" Inherits="ElectroMart.AdminReports" %>
<asp:Content ContentPlaceHolderID="cphTitle" runat="server">Reports</asp:Content>
<asp:Content ContentPlaceHolderID="cphPageTitle" runat="server">Reports &amp; Analytics</asp:Content>
<asp:Content ContentPlaceHolderID="cphAdmin" runat="server">
<div class="a-card mb-4"><div class="a-card-body" style="padding:14px 18px">
  <form method="get" class="d-flex gap-3 align-items-center flex-wrap">
    <div class="d-flex align-items-center gap-2"><label class="a-label mb-0">From:</label><input type="date" name="from" value='<%=Request.QueryString["from"]%>' class="a-input" style="width:160px" /></div>
    <div class="d-flex align-items-center gap-2"><label class="a-label mb-0">To:</label><input type="date" name="to" value='<%=Request.QueryString["to"]%>' class="a-input" style="width:160px" /></div>
    <button type="submit" class="btn-primary-a"><i class="fas fa-filter me-1"></i>Filter</button>
    <a href="/Admin/Reports.aspx" style="font-size:13px;color:#6c757d">Reset</a>
  </form>
</div></div>
<div class="row g-3 mb-4">
  <div class="col-sm-3"><div class="stat-card"><div class="si orange"><i class="fas fa-shopping-bag"></i></div><div><div class="sv"><asp:Literal ID="litOrds" runat="server" /></div><div class="sl">Orders</div></div></div></div>
  <div class="col-sm-3"><div class="stat-card"><div class="si green"><i class="fas fa-rupee-sign"></i></div><div><div class="sv">Rs. <asp:Literal ID="litRev" runat="server" /></div><div class="sl">Revenue</div></div></div></div>
  <div class="col-sm-3"><div class="stat-card"><div class="si blue"><i class="fas fa-user-plus"></i></div><div><div class="sv"><asp:Literal ID="litNewU" runat="server" /></div><div class="sl">New Users</div></div></div></div>
  <div class="col-sm-3"><div class="stat-card"><div class="si purple"><i class="fas fa-chart-line"></i></div><div><div class="sv">Rs. <asp:Literal ID="litAvg" runat="server" /></div><div class="sl">Avg Order</div></div></div></div>
</div>
<div class="row g-3">
  <div class="col-lg-6">
    <div class="a-card"><div class="a-card-hdr"><h5>Top Products</h5></div><table class="a-tbl"><thead><tr><th>Product</th><th class="text-center">Sold</th><th>Revenue</th></tr></thead><tbody>
      <asp:Repeater ID="rptTop" runat="server">
      <ItemTemplate><tr><td style="font-size:13px;font-weight:600"><%# Eval("ProductName") %></td><td class="text-center"><strong style="color:var(--primary)"><%# Eval("TotalSold") %></strong></td><td><strong>Rs. <%# string.Format("{0:N0}",Eval("Revenue")) %></strong></td></tr></ItemTemplate>
      </asp:Repeater>
    </tbody></table></div>
  </div>
  <div class="col-lg-6">
    <div class="a-card"><div class="a-card-hdr"><h5>Monthly Revenue</h5></div><table class="a-tbl"><thead><tr><th>Month</th><th>Orders</th><th>Revenue</th></tr></thead><tbody>
      <asp:Repeater ID="rptMonthly" runat="server">
      <ItemTemplate><tr><td><strong><%# Eval("MonthYear") %></strong></td><td><%# Eval("OrderCount") %></td><td><strong style="color:var(--primary)">Rs. <%# string.Format("{0:N0}",Eval("Revenue")) %></strong></td></tr></ItemTemplate>
      </asp:Repeater>
    </tbody></table></div>
  </div>
</div>
</asp:Content>
