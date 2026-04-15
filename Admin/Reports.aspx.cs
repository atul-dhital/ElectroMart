using System;
using ElectroMart;

namespace ElectroMart
{
    public partial class AdminReports : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) Load();
        }

        void Load()
        {
            string fromS = Request.QueryString["from"] ?? "";
            string toS   = Request.QueryString["to"]   ?? "";

            DateTime from = string.IsNullOrEmpty(fromS)
                ? DateTime.Now.AddMonths(-1) : DateTime.Parse(fromS);
            DateTime to   = string.IsNullOrEmpty(toS)
                ? DateTime.Now : DateTime.Parse(toS).AddDays(1);

            var fp = new[] { DB.P("@from", from), DB.P("@to", to) };

            var kpi = DB.Query(
                "SELECT COUNT(*) AS Cnt,ISNULL(SUM(Total),0) AS Rev,ISNULL(AVG(Total),0) AS Avg" +
                " FROM Orders WHERE PlacedAt>=@from AND PlacedAt<@to", fp);

            litOrds.Text = kpi.Rows[0]["Cnt"].ToString();
            litRev.Text  = Convert.ToDecimal(kpi.Rows[0]["Rev"]).ToString("N0");
            litAvg.Text  = Convert.ToDecimal(kpi.Rows[0]["Avg"]).ToString("N0");

            object nu    = DB.Scalar(
                "SELECT COUNT(*) FROM Users WHERE CreatedAt>=@from AND CreatedAt<@to", fp);
            litNewU.Text = nu == null ? "0" : nu.ToString();

            var top = DB.Query(
                "SELECT TOP 8 i.ProductName,SUM(i.Quantity) AS TotalSold," +
                "SUM(i.Price*i.Quantity) AS Revenue" +
                " FROM OrderItems i INNER JOIN Orders o ON i.OrderID=o.OrderID" +
                " WHERE o.PlacedAt>=@from AND o.PlacedAt<@to" +
                " GROUP BY i.ProductName ORDER BY TotalSold DESC", fp);
            rptTop.DataSource = top;
            rptTop.DataBind();

            var monthly = DB.Query(
                "SELECT TOP 6 FORMAT(PlacedAt,'MMM yyyy') AS MonthYear," +
                "YEAR(PlacedAt) AS Yr,MONTH(PlacedAt) AS Mo," +
                "COUNT(*) AS OrderCount,ISNULL(SUM(Total),0) AS Revenue" +
                " FROM Orders" +
                " GROUP BY FORMAT(PlacedAt,'MMM yyyy'),YEAR(PlacedAt),MONTH(PlacedAt)" +
                " ORDER BY Yr DESC,Mo DESC");
            rptMonthly.DataSource = monthly;
            rptMonthly.DataBind();
        }
    }
}
