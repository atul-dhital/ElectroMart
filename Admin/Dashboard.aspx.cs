using System;
using ElectroMart;

namespace ElectroMart
{
    public partial class AdminDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) { LoadStats(); LoadOrders(); LoadLowStock(); }
        }

        void LoadStats()
        {
            litOrds.Text  = SafeScalar("SELECT COUNT(*) FROM Orders");
            litRev.Text   = SafeDecimal("SELECT ISNULL(SUM(Total),0) FROM Orders WHERE PaymentStatus='Paid'");
            litUsers.Text = SafeScalar("SELECT COUNT(*) FROM Users WHERE IsActive=1");
            litProds.Text = SafeScalar("SELECT COUNT(*) FROM Products WHERE IsActive=1");
            litPend.Text  = SafeScalar("SELECT COUNT(*) FROM Orders WHERE Status='Pending'");
            litShip.Text  = SafeScalar("SELECT COUNT(*) FROM Orders WHERE Status='Shipped'");
            litDeliv.Text = SafeScalar("SELECT COUNT(*) FROM Orders WHERE Status='Delivered'");
        }

        void LoadOrders()
        {
            var dt = DB.Query(@"SELECT TOP 8 o.OrderID,o.OrderCode,o.Total,o.Status,
                o.PaymentMethod,o.PaymentStatus,o.PlacedAt,
                u.FirstName+' '+u.LastName AS CustomerName
                FROM Orders o INNER JOIN Users u ON o.UserID=u.UserID
                ORDER BY o.PlacedAt DESC");
            rptOrds.DataSource = dt;
            rptOrds.DataBind();
        }

        void LoadLowStock()
        {
            var dt = DB.Query("SELECT TOP 6 ProductID,Name,SKU,Stock FROM Products WHERE IsActive=1 AND Stock<=5 ORDER BY Stock ASC");
            rptLow.DataSource = dt;
            rptLow.DataBind();
        }

        string SafeScalar(string sql)
        {
            object v = DB.Scalar(sql);
            return v == null ? "0" : v.ToString();
        }

        string SafeDecimal(string sql)
        {
            object v = DB.Scalar(sql);
            return v == null ? "0" : Convert.ToDecimal(v).ToString("N0");
        }
    }
}
