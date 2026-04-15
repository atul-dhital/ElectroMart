using System;
using System.Data;
using ElectroMart;
namespace ElectroMart
{
    public partial class OrderDetailPage : System.Web.UI.Page
    {
        protected string statusClass = "pending";
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Auth.IsUser) Response.Redirect("/User/Login.aspx");
            int id = 0; int.TryParse(Request.QueryString["id"], out id);
            if (id == 0) Response.Redirect("/User/Orders.aspx");
            if (!IsPostBack) Load(id);
        }
        void Load(int id)
        {
            var dt = DB.Query("SELECT * FROM Orders WHERE OrderID=@id AND UserID=@u",
                DB.P("@id",id), DB.P("@u",Auth.UID));
            if (dt.Rows.Count == 0) { Response.Redirect("/User/Orders.aspx"); return; }
            var r = dt.Rows[0];
            litCode.Text   = r["OrderCode"].ToString();
            litSub.Text    = Convert.ToDecimal(r["SubTotal"]).ToString("N0");
            litDel.Text    = Convert.ToDecimal(r["Delivery"]).ToString("N0");
            litTotal.Text  = Convert.ToDecimal(r["Total"]).ToString("N0");
            litName.Text   = r["ShipName"].ToString();
            litAddr.Text   = r["ShipAddress"].ToString();
            litCity.Text   = r["ShipCity"].ToString();
            litPhone.Text  = r["ShipPhone"].ToString();
            litStatus.Text = r["Status"].ToString();
            litPay.Text    = r["PaymentMethod"] + " — " + r["PaymentStatus"];
            litDate.Text   = Convert.ToDateTime(r["PlacedAt"]).ToString("MMM dd, yyyy");
            statusClass    = r["Status"].ToString().ToLower();
            var items = DB.Query("SELECT * FROM OrderItems WHERE OrderID=@id", DB.P("@id",id));
            rptItems.DataSource = items; rptItems.DataBind();
        }
    }
}
