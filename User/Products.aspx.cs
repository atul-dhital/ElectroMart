using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Text;
using ElectroMart;

namespace ElectroMart
{
    public partial class ProductsPage : System.Web.UI.Page
    {
        int pageSize = 12, page = 1, total = 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) { LoadCats(); LoadProducts(); }
        }

        void LoadCats()
        {
            var dt = DB.Query(@"SELECT c.Name,c.Slug,COUNT(p.ProductID) AS Cnt
                FROM Categories c LEFT JOIN Products p ON c.CategoryID=p.CategoryID AND p.IsActive=1
                WHERE c.IsActive=1
                GROUP BY c.CategoryID,c.Name,c.Slug
                ORDER BY c.SortOrder");
            rptCats.DataSource = dt;
            rptCats.DataBind();
        }

        void LoadProducts()
        {
            string cat  = Request.QueryString["cat"]      ?? "";
            string q    = Request.QueryString["q"]        ?? "";
            string sort = Request.QueryString["sort"]     ?? "newest";
            string feat = Request.QueryString["featured"] ?? "";
            decimal minP = 0, maxP = 0;
            decimal.TryParse(Request.QueryString["minP"], out minP);
            decimal.TryParse(Request.QueryString["maxP"], out maxP);
            int.TryParse(Request.QueryString["page"], out page);
            if (page < 1) page = 1;

            var where = new StringBuilder("WHERE p.IsActive=1");
            var prms  = new List<SqlParameter>();

            if (!string.IsNullOrEmpty(cat))
            {
                where.Append(" AND c.Slug=@cat");
                prms.Add(DB.P("@cat", cat));
            }
            if (!string.IsNullOrEmpty(q))
            {
                where.Append(" AND (p.Name LIKE @q OR p.Brand LIKE @q)");
                prms.Add(DB.P("@q", "%" + q + "%"));
            }
            if (feat == "1") where.Append(" AND p.IsFeatured=1");
            if (minP > 0)
            {
                where.Append(" AND ISNULL(p.DiscountPrice,p.Price)>=@mn");
                prms.Add(DB.P("@mn", minP));
            }
            if (maxP > 0)
            {
                where.Append(" AND ISNULL(p.DiscountPrice,p.Price)<=@mx");
                prms.Add(DB.P("@mx", maxP));
            }

            // C# 5 compatible - no switch expression
            string ord;
            if      (sort == "price_asc")  ord = "ORDER BY ISNULL(p.DiscountPrice,p.Price) ASC";
            else if (sort == "price_desc") ord = "ORDER BY ISNULL(p.DiscountPrice,p.Price) DESC";
            else if (sort == "name")       ord = "ORDER BY p.Name ASC";
            else                           ord = "ORDER BY p.CreatedAt DESC";

            var cnt = DB.Scalar(
                "SELECT COUNT(*) FROM Products p INNER JOIN Categories c ON p.CategoryID=c.CategoryID " + where,
                prms.ToArray());
            total = Convert.ToInt32(cnt);
            litCount.Text = total.ToString();

            if (!string.IsNullOrEmpty(cat))
                litLabel.Text = "in <strong>" + cat + "</strong>";
            if (!string.IsNullOrEmpty(q))
                litLabel.Text += " for <em>\"" + Server.HtmlEncode(q) + "\"</em>";

            int offset = (page - 1) * pageSize;
            string sql = "SELECT p.ProductID,p.Name,p.Slug,p.Price,p.DiscountPrice,p.Stock,p.MainImage,p.IsFeatured,c.Name AS CategoryName" +
                         " FROM Products p INNER JOIN Categories c ON p.CategoryID=c.CategoryID " +
                         where + " " + ord +
                         " OFFSET " + offset + " ROWS FETCH NEXT " + pageSize + " ROWS ONLY";

            var dt = DB.Query(sql, prms.ToArray());
            if (dt.Rows.Count == 0) pnlEmpty.Visible = true;
            else { rptProds.DataSource = dt; rptProds.DataBind(); }

            BuildPager(cat, q, sort, feat);
        }

        void BuildPager(string cat, string q, string sort, string feat)
        {
            int pages = (int)Math.Ceiling((double)total / pageSize);
            if (pages <= 1) return;
            pnlPager.Visible = true;
            var list = new List<object>();
            for (int i = 1; i <= pages; i++)
                list.Add(new { Lbl = i.ToString(), Url = PageUrl(cat, q, sort, feat, i), Current = (i == page) });
            rptPager.DataSource = list;
            rptPager.DataBind();
        }

        string PageUrl(string cat, string q, string sort, string feat, int p)
        {
            var sb = new StringBuilder("/User/Products.aspx?");
            if (!string.IsNullOrEmpty(cat))  sb.Append("cat=" + cat + "&");
            if (!string.IsNullOrEmpty(q))    sb.Append("q=" + Uri.EscapeDataString(q) + "&");
            if (!string.IsNullOrEmpty(sort)) sb.Append("sort=" + sort + "&");
            if (feat == "1")                 sb.Append("featured=1&");
            sb.Append("page=" + p);
            return sb.ToString();
        }

        protected string SortUrl(string s)
        {
            var qs = System.Web.HttpUtility.ParseQueryString(Request.QueryString.ToString());
            qs["sort"] = s;
            qs.Remove("page");
            return "/User/Products.aspx?" + qs;
        }
    }
}
