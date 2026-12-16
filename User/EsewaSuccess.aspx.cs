using System;

namespace ElectroMart
{
    public partial class EsewaSuccessPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Browser return URLs are not proof of payment; never mutate orders here.
            if (!Auth.IsUser) { Response.Redirect("/User/Login.aspx"); return; }
            litCode.Text = "See My Orders";
        }
    }
}
