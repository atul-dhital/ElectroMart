using System;
using System.Data;
using ElectroMart;
namespace ElectroMart
{
    public partial class ProfilePage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Auth.IsUser) Response.Redirect("/User/Login.aspx");
            if (!IsPostBack) Load();
        }
        void Load()
        {
            var dt = DB.Query("SELECT * FROM Users WHERE UserID=@u", DB.P("@u",Auth.UID));
            if (dt.Rows.Count == 0) return;
            var r = dt.Rows[0];
            txtFirst.Text = r["FirstName"].ToString(); txtLast.Text  = r["LastName"].ToString();
            txtEmail.Text = r["Email"].ToString();     txtPhone.Text = r["Phone"].ToString();
            txtAddr.Text  = r["Address"].ToString();
            try { ddlCity.SelectedValue = r["City"].ToString(); } catch { }
        }
        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            DB.Execute("UPDATE Users SET FirstName=@fn,LastName=@ln,Email=@em,Phone=@ph,Address=@ad,City=@ci WHERE UserID=@u",
                DB.P("@fn",txtFirst.Text.Trim()), DB.P("@ln",txtLast.Text.Trim()),
                DB.P("@em",txtEmail.Text.Trim()), DB.P("@ph",txtPhone.Text.Trim()),
                DB.P("@ad",txtAddr.Text.Trim()),  DB.P("@ci",ddlCity.SelectedValue), DB.P("@u",Auth.UID));
            Session["UName"] = txtFirst.Text.Trim()+" "+txtLast.Text.Trim();
            ShowOK("Profile updated successfully!");
        }
        protected void btnPwd_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txtOld.Text)||string.IsNullOrEmpty(txtNew.Text)) { ShowErr("Fill in all password fields."); return; }
            if (txtNew.Text != txtConf.Text) { ShowErr("Passwords do not match."); return; }
            if (txtNew.Text.Length < 6) { ShowErr("Password must be at least 6 characters."); return; }
            var dt = DB.Query("SELECT PasswordHash FROM Users WHERE UserID=@u", DB.P("@u",Auth.UID));
            if (!Auth.Verify(txtOld.Text, dt.Rows[0]["PasswordHash"].ToString())) { ShowErr("Current password is incorrect."); return; }
            DB.Execute("UPDATE Users SET PasswordHash=@pw WHERE UserID=@u", DB.P("@pw",Auth.Hash(txtNew.Text)), DB.P("@u",Auth.UID));
            ShowOK("Password changed successfully!");
            txtOld.Text = txtNew.Text = txtConf.Text = "";
        }
        void ShowOK(string m) { pnlOK.Visible=true; litOK.Text=m; pnlErr.Visible=false; }
        void ShowErr(string m) { pnlErr.Visible=true; litErr.Text=Auth.Safe(m); pnlOK.Visible=false; }
    }
}
