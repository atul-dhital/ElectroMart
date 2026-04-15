<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeBehind="Coupons.aspx.cs" Inherits="ElectroMart.AdminCoupons" %>
<asp:Content ContentPlaceHolderID="cphTitle" runat="server">Coupons</asp:Content>
<asp:Content ContentPlaceHolderID="cphPageTitle" runat="server">Coupons</asp:Content>
<asp:Content ContentPlaceHolderID="cphAdmin" runat="server">
<asp:Panel ID="pnlOK" runat="server" Visible="false"><div class="em-alert success mb-3"><i class="fas fa-check-circle"></i><asp:Literal ID="litOK" runat="server" /></div></asp:Panel>
<div class="row">
  <div class="col-lg-4 mb-4">
    <div class="a-card"><div class="a-card-hdr"><h5>Add Coupon</h5></div><div class="a-card-body">
      <div class="a-group"><label class="a-label">Code *</label><asp:TextBox ID="txtCode" runat="server" CssClass="a-input" placeholder="e.g. SAVE20" style="text-transform:uppercase" /></div>
      <div class="a-group"><label class="a-label">Type</label><asp:DropDownList ID="ddlType" runat="server" CssClass="a-input"><asp:ListItem Value="percent">Percentage (%)</asp:ListItem><asp:ListItem Value="flat">Flat (Rs.)</asp:ListItem></asp:DropDownList></div>
      <div class="a-group"><label class="a-label">Value *</label><asp:TextBox ID="txtVal" runat="server" CssClass="a-input" TextMode="Number" placeholder="e.g. 10" /></div>
      <div class="a-group"><label class="a-label">Min Order (Rs.)</label><asp:TextBox ID="txtMin" runat="server" CssClass="a-input" TextMode="Number" Text="0" /></div>
      <div class="a-group"><label class="a-label">Max Uses (0=unlimited)</label><asp:TextBox ID="txtMax" runat="server" CssClass="a-input" TextMode="Number" Text="0" /></div>
      <div class="a-group"><label class="a-label">Expiry Date</label><asp:TextBox ID="txtExp" runat="server" CssClass="a-input" TextMode="Date" /></div>
      <div class="a-group"><label class="a-label"><asp:CheckBox ID="chkAct" runat="server" Checked="true" /> Active</label></div>
      <asp:Button ID="btnSave" runat="server" Text="Create Coupon" CssClass="btn-primary-a w-100" OnClick="btnSave_Click" />
    </div></div>
  </div>
  <div class="col-lg-8">
    <div class="a-card"><div style="overflow-x:auto">
      <table class="a-tbl">
        <thead><tr><th>Code</th><th>Type</th><th>Value</th><th>Min Order</th><th>Used/Max</th><th>Expires</th><th>Status</th><th></th></tr></thead>
        <tbody>
          <asp:Repeater ID="rptCoup" runat="server" OnItemCommand="rptCoup_Command">
          <ItemTemplate>
            <tr>
              <td><strong style="font-family:monospace;color:var(--primary)"><%# Eval("Code") %></strong></td>
              <td style="font-size:13px"><%# Eval("DiscountType").ToString()=="percent"?"Percent":"Flat Rs." %></td>
              <td style="font-weight:700"><%# Eval("DiscountType").ToString()=="percent"?Eval("DiscountValue")+"%":"Rs."+string.Format("{0:N0}",Eval("DiscountValue")) %></td>
              <td style="font-size:13px"><%# Convert.ToDecimal(Eval("MinOrder"))>0?"Rs."+string.Format("{0:N0}",Eval("MinOrder")):"None" %></td>
              <td style="font-size:13px"><%# Eval("UsedCount") %>/<%# Convert.ToInt32(Eval("MaxUses"))==0?"∞":Eval("MaxUses").ToString() %></td>
              <td style="font-size:12px;color:#6c757d"><%# Eval("ExpiresAt")==DBNull.Value?"No Expiry":Convert.ToDateTime(Eval("ExpiresAt")).ToString("MMM dd, yyyy") %></td>
              <td><span class='sb <%# Convert.ToBoolean(Eval("IsActive"))?"sb-active":"sb-inactive" %>'><%# Convert.ToBoolean(Eval("IsActive"))?"Active":"Off" %></span></td>
              <td><asp:LinkButton runat="server" CssClass="btn-del confirm-del btn-sm" CommandName="Del" CommandArgument='<%# Eval("CouponID") %>'><i class="fas fa-trash"></i></asp:LinkButton></td>
            </tr>
          </ItemTemplate>
          </asp:Repeater>
        </tbody>
      </table>
    </div></div>
  </div>
</div>
</asp:Content>
