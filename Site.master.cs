using System;
using System.Web.UI;
using ElectroMart;

namespace ElectroMart
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Auth.IsUser)
            {
                pnlGuest.Visible = false;
                pnlUser.Visible  = true;
                litName.Text     = Auth.Safe(Auth.UName);
                int c = Helpers.CartCount(Auth.UID);
                litCart.Text    = c.ToString();
                litCartMob.Text = c.ToString();
            }
            else
            {
                pnlGuest.Visible = true;
                pnlUser.Visible  = false;
                litCart.Text    = "0";
                litCartMob.Text = "0";
            }
        }
    }
}
