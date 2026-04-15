<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="ElectroMart.AdminLoginPage" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" /><meta name="viewport" content="width=device-width,initial-scale=1" />
<title>Admin Login — ElectroMart</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" />
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&family=Nunito:wght@400;600&display=swap" rel="stylesheet" />
<style>
:root{--primary:#FF6B35;}
body{font-family:'Nunito',sans-serif;background:linear-gradient(135deg,#1A1A2E,#16213E);min-height:100vh;display:flex;align-items:center;justify-content:center;}
.card{border-radius:16px;padding:44px 40px;width:100%;max-width:420px;border:none;box-shadow:0 20px 60px rgba(0,0,0,.3);}
.brand{font-family:'Poppins',sans-serif;font-size:1.6rem;font-weight:700;color:#1A1A2E;text-align:center;margin-bottom:6px;}
.brand span{color:var(--primary);}
.f-ctrl{border:2px solid #e9ecef;border-radius:8px;padding:10px 14px;font-size:14px;width:100%;outline:none;transition:all .2s;font-family:'Nunito',sans-serif;}
.f-ctrl:focus{border-color:var(--primary);box-shadow:0 0 0 3px rgba(255,107,53,.12);}
.f-lbl{font-size:13px;font-weight:700;color:#555;margin-bottom:4px;display:block;}
.btn-in{background:var(--primary);color:#fff;border:none;border-radius:8px;padding:12px;width:100%;font-size:15px;font-weight:700;cursor:pointer;font-family:'Poppins',sans-serif;transition:all .2s;}
.btn-in:hover{background:#E85A24;}
.err-box{background:#f8d7da;color:#721c24;border-left:4px solid #dc3545;padding:12px 14px;border-radius:8px;font-size:14px;margin-bottom:14px;display:none;}
.admin-tag{display:block;text-align:center;background:rgba(255,107,53,.1);color:var(--primary);padding:4px 14px;border-radius:20px;font-size:12px;font-weight:700;margin-bottom:16px;}
</style>
</head>
<body>
<div class="card bg-white">
  <div class="brand"><i class="fas fa-bolt" style="color:var(--primary)"></i> Electro<span>Mart</span></div>
  <span class="admin-tag"><i class="fas fa-shield-alt me-1"></i>Admin Portal</span>
  <div class="err-box" id="errBox"><i class="fas fa-exclamation-circle me-2"></i><asp:Literal ID="litErr" runat="server" /></div>
  <div class="mb-3"><label class="f-lbl">Username</label><asp:TextBox ID="txtUser" runat="server" CssClass="f-ctrl" placeholder="admin" /></div>
  <div class="mb-3"><label class="f-lbl">Password</label><asp:TextBox ID="txtPwd" runat="server" CssClass="f-ctrl" TextMode="Password" placeholder="••••••••" /></div>
  <asp:Button ID="btnLogin" runat="server" Text="Sign In to Dashboard" CssClass="btn-in" OnClick="btnLogin_Click" />
  <p style="text-align:center;font-size:12px;color:#adb5bd;margin-top:18px">Default: admin / Admin@123</p>
</div>
<script>
window.onload=function(){var l=document.getElementById('<%= litErr.ClientID %>');if(l&&l.innerText.trim())document.getElementById('errBox').style.display='block';};
</script>
</body>
</html>
