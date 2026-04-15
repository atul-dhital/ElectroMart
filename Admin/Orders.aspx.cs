using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using ElectroMart;
namespace ElectroMart
{
    public partial class AdminOrders : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e) { if(!IsPostBack) Load(); }
        void Load()
        {
            string s=Request.QueryString["s"]??"";
            string sql=@"SELECT o.OrderID,o.OrderCode,o.Total,o.Status,o.PaymentMethod,o.PaymentStatus,o.PlacedAt,o.ShipPhone,o.ShipCity,u.FirstName+' '+u.LastName AS CustomerName,COUNT(i.ItemID) AS ItemCount FROM Orders o INNER JOIN Users u ON o.UserID=u.UserID LEFT JOIN OrderItems i ON o.OrderID=i.OrderID";
            var p=new List<SqlParameter>();
            if(!string.IsNullOrEmpty(s)){sql+=" WHERE o.Status=@s";p.Add(DB.P("@s",s));}
            sql+=" GROUP BY o.OrderID,o.OrderCode,o.Total,o.Status,o.PaymentMethod,o.PaymentStatus,o.PlacedAt,o.ShipPhone,o.ShipCity,u.FirstName,u.LastName ORDER BY o.PlacedAt DESC";
            var dt=DB.Query(sql,p.ToArray());
            rptOrds.DataSource=dt; rptOrds.DataBind();
        }
    }
}
