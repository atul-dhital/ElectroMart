<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeBehind="ProductForm.aspx.cs" Inherits="ElectroMart.AdminProductForm" %>
<asp:Content ContentPlaceHolderID="cphTitle" runat="server"><asp:Literal ID="litT" runat="server">Add Product</asp:Literal></asp:Content>
<asp:Content ContentPlaceHolderID="cphPageTitle" runat="server"><asp:Literal ID="litT2" runat="server">Add Product</asp:Literal></asp:Content>
<asp:Content ContentPlaceHolderID="cphAdmin" runat="server">
<asp:Panel ID="pnlErr" runat="server" Visible="false"><div class="em-alert error mb-3"><i class="fas fa-exclamation-circle"></i><asp:Literal ID="litErr" runat="server" /></div></asp:Panel>
<div class="row">
  <div class="col-lg-8 mb-4">
    <div class="a-card"><div class="a-card-hdr"><h5>Product Information</h5></div><div class="a-card-body">
      <div class="a-group"><label class="a-label">Product Name *</label><asp:TextBox ID="txtName" runat="server" CssClass="a-input" placeholder="e.g. Samsung Galaxy S24" /></div>
      <div class="row"><div class="col-md-6 a-group"><label class="a-label">Category *</label><asp:DropDownList ID="ddlCat" runat="server" CssClass="a-input" /></div><div class="col-md-6 a-group"><label class="a-label">Brand</label><asp:TextBox ID="txtBrand" runat="server" CssClass="a-input" placeholder="Samsung" /></div></div>
      <div class="a-group"><label class="a-label">Description</label><asp:TextBox ID="txtDesc" runat="server" CssClass="a-input" TextMode="MultiLine" Rows="5" placeholder="Full description..." /></div>
      <div class="row">
        <div class="col-md-4 a-group"><label class="a-label">Price (Rs.) *</label><asp:TextBox ID="txtPrice" runat="server" CssClass="a-input" TextMode="Number" placeholder="0" /></div>
        <div class="col-md-4 a-group"><label class="a-label">Sale Price (Rs.)</label><asp:TextBox ID="txtDisc" runat="server" CssClass="a-input" TextMode="Number" placeholder="0 = none" /></div>
        <div class="col-md-4 a-group"><label class="a-label">Stock *</label><asp:TextBox ID="txtStock" runat="server" CssClass="a-input" TextMode="Number" placeholder="0" /></div>
      </div>
      <div class="row">
        <div class="col-md-6 a-group"><label class="a-label">SKU</label><asp:TextBox ID="txtSKU" runat="server" CssClass="a-input" placeholder="e.g. SGS24-256" /></div>
        <div class="col-md-6 a-group"><label class="a-label">Slug (URL)</label><asp:TextBox ID="txtSlug" runat="server" CssClass="a-input" placeholder="auto-generated" /></div>
      </div>
    </div></div>
  </div>
  <div class="col-lg-4">
    <div class="a-card mb-3"><div class="a-card-hdr"><h5>Main Image</h5></div><div class="a-card-body text-center">
      <img id="imgPreview" src="https://via.placeholder.com/140x140/F8F9FA/dee2e6?text=No+Image" style="width:140px;height:140px;object-fit:contain;border:2px dashed #dee2e6;border-radius:8px;padding:8px;margin-bottom:10px" alt="" />
      <asp:FileUpload ID="fuImg" runat="server" CssClass="a-input" accept=".jpg,.jpeg,.png,.webp" style="font-size:13px" />
      <small style="color:#6c757d;font-size:12px;display:block;margin-top:4px">Max 2MB. JPG/PNG/WEBP</small>
      <asp:Panel ID="pnlCurImg" runat="server" Visible="false"><p style="font-size:12px;color:#6c757d;margin-top:6px">Current: <asp:Literal ID="litCurImg" runat="server" /></p></asp:Panel>
    </div></div>
    <div class="a-card"><div class="a-card-hdr"><h5>Status</h5></div><div class="a-card-body">
      <div class="a-group"><label class="a-label"><asp:CheckBox ID="chkActive" runat="server" Checked="true" /> Active (visible in store)</label></div>
      <div class="a-group"><label class="a-label"><asp:CheckBox ID="chkFeat" runat="server" /> Featured (on homepage)</label></div>
      <asp:Button ID="btnSave" runat="server" Text="Save Product" CssClass="btn-primary-a w-100" OnClick="btnSave_Click" />
      <a href="/Admin/Products.aspx" style="display:block;text-align:center;margin-top:10px;font-size:13px;color:#6c757d">Cancel</a>
    </div></div>
  </div>
</div>
</asp:Content>
<asp:Content ContentPlaceHolderID="cphScripts" runat="server">
<script>
$('#<%= txtName.ClientID %>').on('input',function(){var s=$(this).val().toLowerCase().replace(/[^a-z0-9]+/g,'-').replace(/^-|-$/g,'');var $sl=$('#<%=txtSlug.ClientID%>');if(!$sl.data('m'))$sl.val(s);});
$('#<%=txtSlug.ClientID%>').on('input',function(){$(this).data('m',true);});
document.getElementById('<%=fuImg.ClientID%>').addEventListener('change',function(){var f=this.files[0];if(!f)return;var r=new FileReader();r.onload=function(e){document.getElementById('imgPreview').src=e.target.result;};r.readAsDataURL(f);});
</script>
</asp:Content>
