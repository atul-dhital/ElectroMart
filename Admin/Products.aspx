<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeBehind="Products.aspx.cs" Inherits="ElectroMart.AdminProducts" %>
<asp:Content ContentPlaceHolderID="cphTitle" runat="server">Products</asp:Content>
<asp:Content ContentPlaceHolderID="cphPageTitle" runat="server">Products</asp:Content>
<asp:Content ContentPlaceHolderID="cphAdmin" runat="server">
<div class="pg-hdr"><h1>Products</h1><a href="/Admin/ProductForm.aspx" class="btn-primary-a"><i class="fas fa-plus"></i> Add Product</a></div>
<div class="a-card mb-3"><div class="a-card-body" style="padding:14px 18px">
  <form method="get" class="d-flex gap-3 align-items-center flex-wrap">
    <div style="display:flex;border:1.5px solid var(--border);border-radius:8px;overflow:hidden;flex:1;max-width:340px">
      <input type="text" name="q" value='<%=Request.QueryString["q"]%>' placeholder="Search..." class="a-input" style="border:none;border-radius:0" />
      <button type="submit" style="border:none;background:var(--primary);color:#fff;padding:0 14px"><i class="fas fa-search"></i></button>
    </div>
    <span style="font-size:13px;color:#6c757d"><asp:Literal ID="litCnt" runat="server" /> products</span>
  </form>
</div></div>
<div class="a-card"><div style="overflow-x:auto">
  <table class="a-tbl">
    <thead><tr><th>#</th><th>Image</th><th>Name</th><th>Category</th><th>Price</th><th>Stock</th><th>Status</th><th>Actions</th></tr></thead>
    <tbody>
      <asp:Repeater ID="rptP" runat="server" OnItemCommand="rptP_Command">
      <ItemTemplate>
        <tr>
          <td style="color:#adb5bd;font-size:12px"><%# Eval("ProductID") %></td>
          <td><img src='<%# string.IsNullOrEmpty(Eval("MainImage")?.ToString())?"https://via.placeholder.com/44x44/F8F9FA/1A1A2E?text=P":"/Assets/images/products/"+Eval("MainImage") %>' style="width:44px;height:44px;object-fit:contain;border-radius:6px;background:#F8F9FA;padding:4px;border:1px solid #e9ecef" alt="" /></td>
          <td><strong style="font-size:13.5px"><%# Eval("Name") %></strong><div style="font-size:11.5px;color:#adb5bd"><%# Eval("SKU") %></div></td>
          <td style="font-size:13px"><%# Eval("CatName") %></td>
          <td><strong style="color:var(--primary)">Rs. <%# string.Format("{0:N0}",Eval("Price")) %></strong><%# Convert.ToDecimal(Eval("DiscountPrice"))>0?"<div style='font-size:11px;color:#28a745'>Sale: Rs."+string.Format("{0:N0}",Eval("DiscountPrice"))+"</div>":"" %></td>
          <td><span class='sb <%# Convert.ToInt32(Eval("Stock"))==0?"sb-cancelled":Convert.ToInt32(Eval("Stock"))<=5?"sb-pending":"sb-shipped" %>'><%# Eval("Stock") %></span></td>
          <td><span class='sb <%# Convert.ToBoolean(Eval("IsActive"))?"sb-active":"sb-inactive" %>'><%# Convert.ToBoolean(Eval("IsActive"))?"Active":"Inactive" %></span></td>
          <td>
            <a href='/Admin/ProductForm.aspx?id=<%# Eval("ProductID") %>' class="btn-edit me-1"><i class="fas fa-edit"></i></a>
            <asp:LinkButton runat="server" CssClass="btn-del confirm-del" CommandName="Del" CommandArgument='<%# Eval("ProductID") %>'><i class="fas fa-trash"></i></asp:LinkButton>
          </td>
        </tr>
      </ItemTemplate>
      </asp:Repeater>
    </tbody>
  </table>
</div></div>
</asp:Content>
