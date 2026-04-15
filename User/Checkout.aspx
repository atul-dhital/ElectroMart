<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Checkout.aspx.cs" Inherits="ElectroMart.CheckoutPage" %>
<asp:Content ContentPlaceHolderID="cphTitle" runat="server">Checkout</asp:Content>
<asp:Content ContentPlaceHolderID="cphMain" runat="server">
<div class="container py-4">
  <h2 class="section-title">Checkout</h2>
  <asp:Panel ID="pnlErr" runat="server" Visible="false">
    <div class="em-alert error"><i class="fas fa-exclamation-circle"></i><asp:Literal ID="litErr" runat="server" /></div>
  </asp:Panel>
  <div class="row">
    <div class="col-lg-7 mb-4">
      <div style="background:#fff;border-radius:12px;box-shadow:0 2px 15px rgba(0,0,0,.07);padding:26px">
        <h5 style="font-family:Poppins,sans-serif;font-weight:700;margin-bottom:18px"><i class="fas fa-map-marker-alt me-2" style="color:var(--primary)"></i>Delivery Details</h5>
        <div class="row">
          <div class="col-md-6"><div class="em-group"><label class="em-label">Full Name *</label><asp:TextBox ID="txtName" runat="server" CssClass="em-input" placeholder="Your full name" /></div></div>
          <div class="col-md-6"><div class="em-group"><label class="em-label">Phone *</label><asp:TextBox ID="txtPhone" runat="server" CssClass="em-input" placeholder="98XXXXXXXX" /></div></div>
        </div>
        <div class="em-group"><label class="em-label">Address *</label><asp:TextBox ID="txtAddr" runat="server" CssClass="em-input" placeholder="Street / Ward / Area" /></div>
        <div class="em-group"><label class="em-label">City *</label>
          <asp:DropDownList ID="ddlCity" runat="server" CssClass="em-input">
            <asp:ListItem Value="">-- Select City --</asp:ListItem>
            <asp:ListItem>Kathmandu</asp:ListItem><asp:ListItem>Lalitpur</asp:ListItem><asp:ListItem>Bhaktapur</asp:ListItem>
            <asp:ListItem>Pokhara</asp:ListItem><asp:ListItem>Biratnagar</asp:ListItem><asp:ListItem>Birgunj</asp:ListItem>
            <asp:ListItem>Butwal</asp:ListItem><asp:ListItem>Dharan</asp:ListItem><asp:ListItem>Other</asp:ListItem>
          </asp:DropDownList>
        </div>
        <div class="em-group"><label class="em-label">Order Notes (optional)</label><asp:TextBox ID="txtNotes" runat="server" CssClass="em-input" TextMode="MultiLine" Rows="3" placeholder="Special instructions?" /></div>
        <hr style="margin:22px 0" />
        <h5 style="font-family:Poppins,sans-serif;font-weight:700;margin-bottom:16px"><i class="fas fa-credit-card me-2" style="color:var(--primary)"></i>Payment Method</h5>
        <label class="pay-opt" onclick="document.getElementById('rbCOD').checked=true;selectPay('cod')">
          <asp:RadioButton ID="rbCOD" runat="server" GroupName="pay" Checked="true" ClientIDMode="Static" />
          <i class="fas fa-money-bill-wave" style="font-size:22px;color:#ffc107"></i>
          <div><strong>Cash on Delivery</strong><p style="font-size:12px;color:#6c757d;margin:0">Pay when order arrives</p></div>
        </label>
        <label class="pay-opt" onclick="document.getElementById('rbEsewa').checked=true;selectPay('esewa')">
          <asp:RadioButton ID="rbEsewa" runat="server" GroupName="pay" ClientIDMode="Static" />
          <div style="background:#60BB46;color:#fff;padding:4px 12px;border-radius:6px;font-weight:700;font-size:14px">eSewa</div>
          <div><strong>eSewa</strong><p style="font-size:12px;color:#6c757d;margin:0">Pay online via eSewa wallet</p></div>
        </label>
        <asp:Button ID="btnOrder" runat="server" Text="Place Order" CssClass="btn-em w-100 mt-4" Style="padding:14px;font-size:16px;border:none" OnClick="btnOrder_Click" />
      </div>
    </div>
    <div class="col-lg-5">
      <div class="order-summary">
        <h5 style="font-family:Poppins,sans-serif;font-weight:700;margin-bottom:16px">Your Order</h5>
        <asp:Repeater ID="rptItems" runat="server">
        <ItemTemplate>
          <div class="d-flex justify-content-between align-items-center mb-2 pb-2" style="border-bottom:1px solid var(--border)">
            <div class="d-flex align-items-center gap-2">
              <img src='<%# string.IsNullOrEmpty(Eval("MainImage")?.ToString())?"https://via.placeholder.com/48x48/F8F9FA/1A1A2E?text=P":"/Assets/images/products/"+Eval("MainImage") %>' style="width:48px;height:48px;object-fit:contain;border-radius:6px;background:#F8F9FA;padding:4px" alt="" />
              <div><p style="font-size:13px;font-weight:700;margin:0"><%# Eval("Name") %></p><p style="font-size:12px;color:#6c757d;margin:0">Qty: <%# Eval("Quantity") %></p></div>
            </div>
            <strong style="font-size:14px;color:var(--primary)">Rs. <%# string.Format("{0:N0}",Eval("LineTotal")) %></strong>
          </div>
        </ItemTemplate>
        </asp:Repeater>
        <div class="sum-row mt-2"><span>Subtotal</span><span>Rs. <asp:Literal ID="litSub" runat="server" /></span></div>
        <div class="sum-row"><span>Delivery</span><span><asp:Literal ID="litDel" runat="server" /></span></div>
        <div class="sum-row" style="border-top:2px solid var(--border);margin-top:8px;padding-top:14px">
          <span class="sum-total">Total</span>
          <span class="sum-total" style="color:var(--primary)">Rs. <asp:Literal ID="litTotal" runat="server" /></span>
        </div>
        <div class="mt-3 p-3" style="background:rgba(40,167,69,.08);border-radius:8px;font-size:13px;color:#155724">
          <i class="fas fa-check-circle me-2"></i>Free delivery on orders above Rs. 5,000
        </div>
      </div>
    </div>
  </div>
</div>
<form id="esewaForm" action="https://uat.esewa.com.np/epay/main" method="POST" style="display:none">
  <input type="hidden" name="amt"   id="e_amt" />
  <input type="hidden" name="psc"   value="0" />
  <input type="hidden" name="pdc"   value="0" />
  <input type="hidden" name="txAmt" value="0" />
  <input type="hidden" name="tAmt"  id="e_tAmt" />
  <input type="hidden" name="pid"   id="e_pid" />
  <input type="hidden" name="scd"   value="epay_payment" />
  <input type="hidden" name="su"    id="e_su" />
  <input type="hidden" name="fu"    id="e_fu" />
</form>
</asp:Content>
<asp:Content ContentPlaceHolderID="cphScripts" runat="server">
<script>
function selectPay(m){ document.querySelector('.pay-opt:has(#rbCOD)').style.borderColor=m==='cod'?'var(--primary)':'var(--border)'; document.querySelector('.pay-opt:has(#rbEsewa)').style.borderColor=m==='esewa'?'var(--primary)':'var(--border)'; }
</script>
</asp:Content>
