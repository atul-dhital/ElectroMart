<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeBehind="Users.aspx.cs" Inherits="ElectroMart.AdminUsers" %>
<asp:Content ContentPlaceHolderID="cphTitle" runat="server">Users</asp:Content>
<asp:Content ContentPlaceHolderID="cphPageTitle" runat="server">Users</asp:Content>
<asp:Content ContentPlaceHolderID="cphAdmin" runat="server">
<div class="pg-hdr"><h1>Users <small style="font-size:14px;font-weight:400;color:#6c757d">(<asp:Literal ID="litCnt" runat="server" /> total)</small></h1></div>
<div class="a-card mb-3"><div class="a-card-body" style="padding:14px 18px">
  <form method="get" style="display:flex;border:1.5px solid var(--border);border-radius:8px;overflow:hidden;max-width:360px">
    <input type="text" name="q" value='<%=Request.QueryString["q"]%>' placeholder="Search name or email..." class="a-input" style="border:none;border-radius:0" />
    <button type="submit" style="border:none;background:var(--primary);color:#fff;padding:0 14px"><i class="fas fa-search"></i></button>
  </form>
</div></div>
<div class="a-card"><div style="overflow-x:auto">
  <table class="a-tbl">
    <thead><tr><th>#</th><th>Name</th><th>Email</th><th>Phone</th><th>City</th><th>Orders</th><th>Joined</th><th>Status</th><th>Action</th></tr></thead>
    <tbody>
      <asp:Repeater ID="rptUsers" runat="server" OnItemCommand="rptUsers_Command">
      <ItemTemplate>
        <tr>
          <td style="color:#adb5bd;font-size:12px"><%# Eval("UserID") %></td>
          <td><div class="d-flex align-items-center gap-2"><div style="width:32px;height:32px;border-radius:50%;background:rgba(255,107,53,.12);color:var(--primary);display:flex;align-items:center;justify-content:center;font-weight:700;font-size:13px;flex-shrink:0"><%# Eval("FirstName").ToString().Substring(0,1).ToUpper() %></div><strong style="font-size:13.5px"><%# Eval("FirstName") %> <%# Eval("LastName") %></strong></div></td>
          <td style="font-size:13px;color:#555"><%# Eval("Email") %></td>
          <td style="font-size:13px"><%# Eval("Phone") %></td>
          <td style="font-size:13px"><%# Eval("City") %></td>
          <td style="text-align:center"><strong style="color:var(--primary)"><%# Eval("OrderCount") %></strong></td>
          <td style="font-size:12px;color:#6c757d;white-space:nowrap"><%# Convert.ToDateTime(Eval("CreatedAt")).ToString("MMM dd, yyyy") %></td>
          <td><span class='sb <%# Convert.ToBoolean(Eval("IsActive"))?"sb-active":"sb-inactive" %>'><%# Convert.ToBoolean(Eval("IsActive"))?"Active":"Blocked" %></span></td>
          <td><asp:LinkButton runat="server" CssClass='<%# Convert.ToBoolean(Eval("IsActive"))?"btn-del btn-sm":"btn-view btn-sm" %>' CommandName="Toggle" CommandArgument='<%# Eval("UserID")+"|"+Eval("IsActive") %>'><%# Convert.ToBoolean(Eval("IsActive"))?"<i class='fas fa-ban'></i> Block":"<i class='fas fa-check'></i> Unblock" %></asp:LinkButton></td>
        </tr>
      </ItemTemplate>
      </asp:Repeater>
    </tbody>
  </table>
</div></div>
</asp:Content>
