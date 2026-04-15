using System;
using ElectroMart;
namespace ElectroMart
{
    public partial class OrdersPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Auth.IsUser) Response.Redirect("/User/Login.aspx");
            if (!IsPostBack)
            {
                var dt = DB.Query(@"SELECT o.OrderID,o.OrderCode,o.Status,o.Total,o.PlacedAt,COUNT(i.ItemID) AS ItemCount
                    FROM Orders o LEFT JOIN OrderItems i ON o.OrderID=i.OrderID
                    WHERE o.UserID=@u GROUP BY o.OrderID,o.OrderCode,o.Status,o.Total,o.PlacedAt
                    ORDER BY o.PlacedAt DESC", DB.P("@u", Auth.UID));
                if (dt.Rows.Count == 0) pnlNone.Visible = true;
                else { rptOrders.DataSource = dt; rptOrders.DataBind(); }
            }
        }
    }
}
