using System;
using ElectroMart;
namespace ElectroMart
{
    public partial class AdminLogoutPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e) { Auth.LogoutAdmin(); Session.Abandon(); Response.Redirect("/Admin/Login.aspx"); }
    }
}
