<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="ElectroMart.LoginPage" %>
<asp:Content ContentPlaceHolderID="cphTitle" runat="server">Login</asp:Content>
<asp:Content ContentPlaceHolderID="cphMain" runat="server">
<div class="auth-wrap">
  <div class="auth-card">
    <div class="text-center mb-4"><span style="font-family:Poppins,sans-serif;font-size:1.6rem;font-weight:700;color:#1A1A2E"><i class="fas fa-bolt" style="color:#FF6B35"></i> Electro<span style="color:#FF6B35">Mart</span></span></div>
    <h2 class="auth-title">Welcome back!</h2>
    <p class="auth-sub">Sign in to continue shopping.</p>
    <asp:Panel ID="pnlErr" runat="server" Visible="false">
      <div class="em-alert error"><i class="fas fa-exclamation-circle"></i><asp:Literal ID="litErr" runat="server" /></div>
    </asp:Panel>
    <div class="em-group"><label class="em-label">Email *</label><asp:TextBox ID="txtEmail" runat="server" CssClass="em-input" placeholder="you@example.com" TextMode="Email" /></div>
    <div class="em-group"><label class="em-label">Password *</label><asp:TextBox ID="txtPwd" runat="server" CssClass="em-input" placeholder="Password" TextMode="Password" /></div>
    <asp:Button ID="btnLogin" runat="server" Text="Sign In" CssClass="btn-em w-100" OnClick="btnLogin_Click" />
    <hr class="my-4" />
    <p class="text-center mb-0" style="font-size:14px">No account? <a href="/User/Register.aspx" style="color:var(--primary);font-weight:700">Register now</a></p>
  </div>
</div>
</asp:Content>
