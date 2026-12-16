using System;

namespace ElectroMart
{
    public partial class EsewaFailPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Browser return URLs are not proof of payment; never mutate orders here.
            if (!Auth.IsUser) { Response.Redirect("/User/Login.aspx"); return; }
        }
    }
}
