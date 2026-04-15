<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeBehind="OrderDetail.aspx.cs" Inherits="ElectroMart.AdminOrderDetail" %>
<asp:Content ContentPlaceHolderID="cphTitle" runat="server">Order Detail</asp:Content>
<asp:Content ContentPlaceHolderID="cphPageTitle" runat="server">Order #<asp:Literal ID="litCode" runat="server" /></asp:Content>
<asp:Content ContentPlaceHolderID="cphAdmin" runat="server">
<div class="pg-hdr"><h1>Order #<asp:Literal ID="litCode2" runat="server" /></h1><a href="/Admin/Orders.aspx" class="btn-view btn-sm"><i class="fas fa-arrow-left me-1"></i>Back</a></div>
<asp:Panel ID="pnlOK" runat="server" Visible="false"><div class="em-alert success mb-3"><i class="fas fa-check-circle"></i><asp:Literal ID="litOK" runat="server" /></div></asp:Panel>
<div class="row">
  <div class="col-lg-8 mb-4">
    <div class="a-card mb-3"><div class="a-card-hdr"><h5>Items</h5></div><div style="overflow-x:auto">
      <table class="a-tbl">
        <thead><tr><th>Product</th><th class="text-center">Qty</th><th>Unit Price</th><th>Total</th></tr></thead>
        <tbody>
          <asp:Repeater ID="rptItems" runat="server">
          <ItemTemplate>
            <tr><td><strong><%# Eval("ProductName") %></strong></td><td class="text-center"><%# Eval("Quantity") %></td><td>Rs. <%# string.Format("{0:N0}",Eval("Price")) %></td><td><strong style="color:var(--primary)">Rs. <%# string.Format("{0:N0}",Convert.ToDecimal(Eval("Price"))*Convert.ToInt32(Eval("Quantity"))) %></strong></td></tr>
          </ItemTemplate>
          </asp:Repeater>
        </tbody>
        <tfoot>
          <tr style="background:#F8F9FA"><td colspan="3" style="text-align:right;font-weight:700;padding:12px 14px">Subtotal</td><td style="padding:12px 14px;font-weight:700">Rs. <asp:Literal ID="litSub" runat="server" /></td></tr>
          <tr style="background:#F8F9FA"><td colspan="3" style="text-align:right;font-weight:700;padding:10px 14px">Delivery</td><td style="padding:10px 14px;font-weight:700">Rs. <asp:Literal ID="litDel" runat="server" /></td></tr>
          <tr style="background:#fff3cd"><td colspan="3" style="text-align:right;font-size:16px;font-weight:700;padding:14px">Total</td><td style="font-size:16px;font-weight:700;color:var(--primary);padding:14px">Rs. <asp:Literal ID="litTotal" runat="server" /></td></tr>
        </tfoot>
      </table>
    </div></div>
    <div class="a-card"><div class="a-card-hdr"><h5>Shipping</h5></div><div class="a-card-body" style="font-size:14px">
      <p style="margin:0;font-weight:700"><asp:Literal ID="litSN" runat="server" /></p>
      <p style="margin:0;color:#555"><asp:Literal ID="litSA" runat="server" /></p>
      <p style="margin:0;color:#555"><asp:Literal ID="litSC" runat="server" /></p>
      <p style="margin:0;color:#555"><i class="fas fa-phone me-1"></i><asp:Literal ID="litSP" runat="server" /></p>
    </div></div>
  </div>
  <div class="col-lg-4">
    <div class="a-card"><div class="a-card-hdr"><h5>Update Status</h5></div><div class="a-card-body">
      <div class="a-group"><label class="a-label">Order Status</label>
        <asp:DropDownList ID="ddlStatus" runat="server" CssClass="a-input"><asp:ListItem>Pending</asp:ListItem><asp:ListItem>Processing</asp:ListItem><asp:ListItem>Shipped</asp:ListItem><asp:ListItem>Delivered</asp:ListItem><asp:ListItem>Cancelled</asp:ListItem></asp:DropDownList>
      </div>
      <div class="a-group"><label class="a-label">Payment Status</label>
        <asp:DropDownList ID="ddlPay" runat="server" CssClass="a-input"><asp:ListItem>Unpaid</asp:ListItem><asp:ListItem>Paid</asp:ListItem><asp:ListItem>Refunded</asp:ListItem></asp:DropDownList>
      </div>
      <asp:Button ID="btnUpdate" runat="server" Text="Update" CssClass="btn-primary-a w-100" OnClick="btnUpdate_Click" />
    </div></div>
  </div>
</div>
</asp:Content>
