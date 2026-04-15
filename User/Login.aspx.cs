using System;
using System.Data;
using ElectroMart;
namespace ElectroMart
{
    public partial class LoginPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e) { if (Auth.IsUser) Response.Redirect("/Default.aspx"); }
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim().ToLower(), pwd = txtPwd.Text;
            if (string.IsNullOrEmpty(email)||string.IsNullOrEmpty(pwd)) { ShowErr("Fill in all fields."); return; }
            var dt = DB.Query("SELECT * FROM Users WHERE Email=@e AND IsActive=1", DB.P("@e", email));
            if (dt.Rows.Count==0 || !Auth.Verify(pwd, dt.Rows[0]["PasswordHash"].ToString())) { ShowErr("Invalid email or password."); return; }
            var r = dt.Rows[0];
            Auth.LoginUser(Convert.ToInt32(r["UserID"]), r["FirstName"]+" "+r["LastName"], email);
            string ret = Request.QueryString["ret"];
            Response.Redirect(string.IsNullOrEmpty(ret) ? "/Default.aspx" : ret);
        }
        void ShowErr(string m) { pnlErr.Visible=true; litErr.Text=Auth.Safe(m); }
    }
}
