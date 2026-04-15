using System;
using System.Web.UI;
using ElectroMart;

namespace ElectroMart
{
    public partial class AdminMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string path = Request.AppRelativeCurrentExecutionFilePath.ToLower();
            if (!path.Contains("login") && !Auth.IsAdmin)
                Response.Redirect("/Admin/Login.aspx");

            string name      = Auth.AName;
            litAName.Text    = Auth.Safe(name);
            litAInit.Text    = name.Length > 0 ? name[0].ToString().ToUpper() : "A";

            object pObj      = DB.Scalar("SELECT COUNT(*) FROM Orders WHERE Status='Pending'");
            int pend         = pObj == null ? 0 : Convert.ToInt32(pObj);
            litPendBadge.Text = pend > 0
                ? "<span style='background:#FF6B35;color:#fff;border-radius:10px;padding:1px 7px;font-size:10px;margin-left:auto'>" + pend + "</span>"
                : "";
        }

        protected string IsActive(string page)
        {
            return Request.AppRelativeCurrentExecutionFilePath
                .EndsWith(page, StringComparison.OrdinalIgnoreCase) ? "active" : "";
        }
    }
}
