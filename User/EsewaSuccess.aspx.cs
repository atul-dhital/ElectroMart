using System;
using ElectroMart;

namespace ElectroMart
{
    public partial class EsewaSuccessPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            int oid = 0;
            int.TryParse(Request.QueryString["oid"], out oid);
            string code = Request.QueryString["code"] ?? "";

            if (oid > 0)
            {
                DB.Execute(
                    "UPDATE Orders SET PaymentStatus='Paid',Status='Processing' WHERE OrderID=@id",
                    DB.P("@id", oid));
            }
            litCode.Text = code;
        }
    }
}
