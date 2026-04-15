<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="ElectroMart.RegisterPage" %>
<asp:Content ContentPlaceHolderID="cphTitle" runat="server">Register</asp:Content>
<asp:Content ContentPlaceHolderID="cphMain" runat="server">
<div class="auth-wrap" style="align-items:flex-start;padding-top:40px">
  <div class="auth-card" style="max-width:520px">
    <div class="text-center mb-3"><span style="font-family:Poppins,sans-serif;font-size:1.6rem;font-weight:700;color:#1A1A2E"><i class="fas fa-bolt" style="color:#FF6B35"></i> Electro<span style="color:#FF6B35">Mart</span></span></div>
    <h2 class="auth-title">Create Account</h2><p class="auth-sub">Join and start shopping today.</p>
    <asp:Panel ID="pnlErr" runat="server" Visible="false"><div class="em-alert error"><i class="fas fa-exclamation-circle"></i><asp:Literal ID="litErr" runat="server" /></div></asp:Panel>
    <div class="row"><div class="col-6"><div class="em-group"><label class="em-label">First Name *</label><asp:TextBox ID="txtFirst" runat="server" CssClass="em-input" placeholder="Ram" /></div></div><div class="col-6"><div class="em-group"><label class="em-label">Last Name *</label><asp:TextBox ID="txtLast" runat="server" CssClass="em-input" placeholder="Sharma" /></div></div></div>
    <div class="em-group"><label class="em-label">Email *</label><asp:TextBox ID="txtEmail" runat="server" CssClass="em-input" placeholder="you@example.com" TextMode="Email" /></div>
    <div class="em-group"><label class="em-label">Phone</label><asp:TextBox ID="txtPhone" runat="server" CssClass="em-input" placeholder="98XXXXXXXX" /></div>
    <div class="em-group"><label class="em-label">Password * (min 6 chars)</label><asp:TextBox ID="txtPwd" runat="server" CssClass="em-input" placeholder="Password" TextMode="Password" /></div>
    <div class="em-group"><label class="em-label">Confirm Password *</label><asp:TextBox ID="txtPwd2" runat="server" CssClass="em-input" placeholder="Repeat password" TextMode="Password" /></div>
    <div class="em-group"><label class="em-label">City</label>
      <asp:DropDownList ID="ddlCity" runat="server" CssClass="em-input"><asp:ListItem Value="">-- Select City --</asp:ListItem><asp:ListItem>Kathmandu</asp:ListItem><asp:ListItem>Lalitpur</asp:ListItem><asp:ListItem>Bhaktapur</asp:ListItem><asp:ListItem>Pokhara</asp:ListItem><asp:ListItem>Biratnagar</asp:ListItem><asp:ListItem>Other</asp:ListItem></asp:DropDownList>
    </div>
    <asp:Button ID="btnReg" runat="server" Text="Create Account" CssClass="btn-em w-100" OnClick="btnReg_Click" />
    <hr class="my-3" /><p class="text-center mb-0" style="font-size:14px">Already registered? <a href="/User/Login.aspx" style="color:var(--primary);font-weight:700">Login</a></p>
  </div>
</div>
</asp:Content>
