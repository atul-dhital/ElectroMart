using System;
using System.Data;
using ElectroMart;
namespace ElectroMart
{
    public partial class AdminLoginPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e) { if (Auth.IsAdmin) Response.Redirect("/Admin/Dashboard.aspx"); }
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string u = txtUser.Text.Trim(), p = txtPwd.Text;
            if (string.IsNullOrEmpty(u)||string.IsNullOrEmpty(p)) { litErr.Text="Enter username and password."; return; }
            var dt = DB.Query("SELECT * FROM Admins WHERE Username=@u AND IsActive=1", DB.P("@u",u));
            if (dt.Rows.Count==0||!Auth.Verify(p,dt.Rows[0]["PasswordHash"].ToString())) { litErr.Text="Invalid credentials."; return; }
            var r=dt.Rows[0]; Auth.LoginAdmin(Convert.ToInt32(r["AdminID"]),r["FullName"].ToString());
            Response.Redirect("/Admin/Dashboard.aspx");
        }
    }
}
