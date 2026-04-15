using System;
using ElectroMart;
namespace ElectroMart
{
    public partial class LogoutPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e) { Auth.LogoutUser(); Session.Abandon(); Response.Redirect("/Default.aspx"); }
    }
}
