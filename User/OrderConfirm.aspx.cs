using System;
using System.Data;
using ElectroMart;
namespace ElectroMart
{
    public partial class OrderConfirmPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Auth.IsUser) Response.Redirect("/User/Login.aspx");
            int id = 0; int.TryParse(Request.QueryString["id"], out id);
            if (id == 0) Response.Redirect("/Default.aspx");
            var dt = DB.Query("SELECT OrderCode,Total,PaymentMethod FROM Orders WHERE OrderID=@id AND UserID=@u",
                DB.P("@id",id), DB.P("@u",Auth.UID));
            if (dt.Rows.Count == 0) Response.Redirect("/Default.aspx");
            var r = dt.Rows[0];
            litCode.Text  = r["OrderCode"].ToString();
            litTotal.Text = Convert.ToDecimal(r["Total"]).ToString("N0");
            litPay.Text   = r["PaymentMethod"].ToString() == "COD" ? "COD — Cash on Delivery" : r["PaymentMethod"].ToString();
        }
    }
}
