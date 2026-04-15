using System;
using ElectroMart;
namespace ElectroMart
{
    public partial class EsewaFailPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            int oid=0; int.TryParse(Request.QueryString["oid"],out oid);
            if (oid>0) DB.Execute("UPDATE Orders SET Status='Cancelled' WHERE OrderID=@id",DB.P("@id",oid));
        }
    }
}
