<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeBehind="Categories.aspx.cs" Inherits="ElectroMart.AdminCategories" %>
<asp:Content ContentPlaceHolderID="cphTitle" runat="server">Categories</asp:Content>
<asp:Content ContentPlaceHolderID="cphPageTitle" runat="server">Categories</asp:Content>
<asp:Content ContentPlaceHolderID="cphAdmin" runat="server">
<asp:Panel ID="pnlOK" runat="server" Visible="false"><div class="em-alert success mb-3"><i class="fas fa-check-circle"></i><asp:Literal ID="litOK" runat="server" /></div></asp:Panel>
<div class="row">
  <div class="col-lg-4 mb-4">
    <div class="a-card"><div class="a-card-hdr"><h5><asp:Literal ID="litFT" runat="server">Add Category</asp:Literal></h5></div><div class="a-card-body">
      <asp:HiddenField ID="hfID" runat="server" Value="0" />
      <div class="a-group"><label class="a-label">Name *</label><asp:TextBox ID="txtName" runat="server" CssClass="a-input" placeholder="e.g. Smartphones" /></div>
      <div class="a-group"><label class="a-label">Slug</label><asp:TextBox ID="txtSlug" runat="server" CssClass="a-input" placeholder="e.g. smartphones" /></div>
      <div class="a-group"><label class="a-label">Description</label><asp:TextBox ID="txtDesc" runat="server" CssClass="a-input" TextMode="MultiLine" Rows="2" /></div>
      <div class="a-group"><label class="a-label">Sort Order</label><asp:TextBox ID="txtSort" runat="server" CssClass="a-input" TextMode="Number" Text="0" /></div>
      <div class="a-group"><label class="a-label"><asp:CheckBox ID="chkAct" runat="server" Checked="true" /> Active</label></div>
      <div class="d-flex gap-2">
        <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="btn-primary-a" OnClick="btnSave_Click" />
        <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn-edit btn-sm" OnClick="btnCancel_Click" Visible="false" CausesValidation="false" />
      </div>
    </div></div>
  </div>
  <div class="col-lg-8">
    <div class="a-card"><div style="overflow-x:auto">
      <table class="a-tbl">
        <thead><tr><th>Name</th><th>Slug</th><th>Products</th><th>Sort</th><th>Status</th><th>Actions</th></tr></thead>
        <tbody>
          <asp:Repeater ID="rptCats" runat="server" OnItemCommand="rptCats_Command">
          <ItemTemplate>
            <tr>
              <td><strong><%# Eval("Name") %></strong></td>
              <td style="font-size:12px;color:#6c757d">/<%# Eval("Slug") %></td>
              <td style="text-align:center"><%# Eval("Cnt") %></td>
              <td style="text-align:center"><%# Eval("SortOrder") %></td>
              <td><span class='sb <%# Convert.ToBoolean(Eval("IsActive"))?"sb-active":"sb-inactive" %>'><%# Convert.ToBoolean(Eval("IsActive"))?"Active":"Inactive" %></span></td>
              <td>
                <asp:LinkButton runat="server" CssClass="btn-edit me-1" CommandName="Edit" CommandArgument='<%# Eval("CategoryID") %>'><i class="fas fa-edit"></i></asp:LinkButton>
                <asp:LinkButton runat="server" CssClass="btn-del confirm-del" CommandName="Del" CommandArgument='<%# Eval("CategoryID") %>'><i class="fas fa-trash"></i></asp:LinkButton>
              </td>
            </tr>
          </ItemTemplate>
          </asp:Repeater>
        </tbody>
      </table>
    </div></div>
  </div>
</div>
</asp:Content>
<asp:Content ContentPlaceHolderID="cphScripts" runat="server">
<script>
$('#<%=txtName.ClientID%>').on('input',function(){var s=$(this).val().toLowerCase().replace(/[^a-z0-9]+/g,'-').trim('-');var $sl=$('#<%=txtSlug.ClientID%>');if(!$sl.data('m'))$sl.val(s);});
$('#<%=txtSlug.ClientID%>').on('input',function(){$(this).data('m',true);});
</script>
</asp:Content>
