<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="ElectroMart.ProfilePage" %>
<asp:Content ContentPlaceHolderID="cphTitle" runat="server">My Profile</asp:Content>
<asp:Content ContentPlaceHolderID="cphMain" runat="server">
<div class="container py-4" style="max-width:680px">
  <h2 class="section-title">My Profile</h2>
  <asp:Panel ID="pnlOK" runat="server" Visible="false"><div class="em-alert success"><i class="fas fa-check-circle"></i><asp:Literal ID="litOK" runat="server" /></div></asp:Panel>
  <asp:Panel ID="pnlErr" runat="server" Visible="false"><div class="em-alert error"><i class="fas fa-exclamation-circle"></i><asp:Literal ID="litErr" runat="server" /></div></asp:Panel>
  <div style="background:#fff;border-radius:12px;box-shadow:0 2px 15px rgba(0,0,0,.07);padding:28px">
    <div class="row">
      <div class="col-md-6"><div class="em-group"><label class="em-label">First Name</label><asp:TextBox ID="txtFirst" runat="server" CssClass="em-input" /></div></div>
      <div class="col-md-6"><div class="em-group"><label class="em-label">Last Name</label><asp:TextBox ID="txtLast" runat="server" CssClass="em-input" /></div></div>
    </div>
    <div class="em-group"><label class="em-label">Email</label><asp:TextBox ID="txtEmail" runat="server" CssClass="em-input" TextMode="Email" /></div>
    <div class="em-group"><label class="em-label">Phone</label><asp:TextBox ID="txtPhone" runat="server" CssClass="em-input" /></div>
    <div class="em-group"><label class="em-label">Address</label><asp:TextBox ID="txtAddr" runat="server" CssClass="em-input" /></div>
    <div class="em-group"><label class="em-label">City</label>
      <asp:DropDownList ID="ddlCity" runat="server" CssClass="em-input"><asp:ListItem Value="">-- City --</asp:ListItem><asp:ListItem>Kathmandu</asp:ListItem><asp:ListItem>Lalitpur</asp:ListItem><asp:ListItem>Bhaktapur</asp:ListItem><asp:ListItem>Pokhara</asp:ListItem><asp:ListItem>Biratnagar</asp:ListItem><asp:ListItem>Other</asp:ListItem></asp:DropDownList>
    </div>
    <asp:Button ID="btnUpdate" runat="server" Text="Update Profile" CssClass="btn-em" OnClick="btnUpdate_Click" />
    <hr style="margin:26px 0" />
    <h5 style="font-family:Poppins,sans-serif;font-weight:700;margin-bottom:16px">Change Password</h5>
    <div class="em-group"><label class="em-label">Current Password</label><asp:TextBox ID="txtOld" runat="server" CssClass="em-input" TextMode="Password" /></div>
    <div class="em-group"><label class="em-label">New Password</label><asp:TextBox ID="txtNew" runat="server" CssClass="em-input" TextMode="Password" /></div>
    <div class="em-group"><label class="em-label">Confirm New Password</label><asp:TextBox ID="txtConf" runat="server" CssClass="em-input" TextMode="Password" /></div>
    <asp:Button ID="btnPwd" runat="server" Text="Change Password" CssClass="btn-outline-em" OnClick="btnPwd_Click" />
  </div>
</div>
</asp:Content>
