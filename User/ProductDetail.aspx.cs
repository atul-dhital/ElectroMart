using System;
using System.Collections.Generic;
using System.Data;
using System.Text;
using System.Web.Script.Serialization;
using ElectroMart;

namespace ElectroMart
{
    public partial class ProductDetailPage : System.Web.UI.Page
    {
        protected string imgsJson = "[]";

        protected void Page_Load(object sender, EventArgs e)
        {
            string slug = Request.QueryString["slug"] ?? "";
            if (string.IsNullOrEmpty(slug)) Response.Redirect("/User/Products.aspx");
            if (!IsPostBack) LoadProduct(slug);
        }

        void LoadProduct(string slug)
        {
            var dt = DB.Query(@"SELECT p.*,c.Name AS CatName,c.Slug AS CatSlug
                FROM Products p INNER JOIN Categories c ON p.CategoryID=c.CategoryID
                WHERE p.Slug=@s AND p.IsActive=1", DB.P("@s", slug));

            if (dt.Rows.Count == 0) { pnlNotFound.Visible = true; return; }
            pnlProd.Visible = true;
            var r = dt.Rows[0];

            int pid   = Convert.ToInt32(r["ProductID"]);
            decimal price = Convert.ToDecimal(r["Price"]);
            decimal disc  = r["DiscountPrice"] == DBNull.Value ? 0 : Convert.ToDecimal(r["DiscountPrice"]);
            decimal show  = disc > 0 ? disc : price;
            int stock     = Convert.ToInt32(r["Stock"]);

            litTitle.Text  = Auth.Safe(r["Name"].ToString());
            litBread.Text  = Auth.Safe(r["Name"].ToString());
            litName.Text   = Auth.Safe(r["Name"].ToString());
            litBrand.Text  = Auth.Safe(r["Brand"].ToString());

            // C# 5 compatible - no ?. operator
            object descObj = r["Description"];
            string descStr = (descObj == null || descObj == DBNull.Value) ? "" : descObj.ToString();
            litDesc.Text     = Auth.Safe(descStr);
            litFullDesc.Text = descStr;

            object skuObj = r["SKU"];
            litSKU.Text = (skuObj == null || skuObj == DBNull.Value) ? "N/A" : skuObj.ToString();

            // No string interpolation - use concatenation
            litCat.Text  = "<a href='/User/Products.aspx?cat=" + r["CatSlug"] +
                           "' style='color:var(--primary)'>" + r["CatName"] + "</a>";
            litPrice.Text   = show.ToString("N0");
            litPID.Text     = pid.ToString();
            litPIDWL.Text   = pid.ToString();

            if (disc > 0)
            {
                pnlOldPrice.Visible = true;
                litOld.Text  = price.ToString("N0");
                litDisc.Text = ((int)Math.Round((price - disc) / price * 100)).ToString();
            }

            pnlInStock.Visible = stock > 0;
            pnlOOS.Visible     = stock == 0;

            // Rating
            var revStats = DB.Query(
                "SELECT AVG(CAST(Rating AS FLOAT)) AS Avg,COUNT(*) AS Cnt FROM Reviews WHERE ProductID=@pid AND IsApproved=1",
                DB.P("@pid", pid));
            int revCnt = Convert.ToInt32(revStats.Rows[0]["Cnt"]);
            double avg = revStats.Rows[0]["Avg"] == DBNull.Value ? 0 : Convert.ToDouble(revStats.Rows[0]["Avg"]);
            litStars.Text    = BuildStars(avg);
            litRevCount.Text = revCnt.ToString();
            litRevTab.Text   = revCnt.ToString();

            // Images
            var imgList = new List<object>();
            object miObj  = r["MainImage"];
            string mi     = (miObj == null || miObj == DBNull.Value) ? "" : miObj.ToString();
            string ms     = string.IsNullOrEmpty(mi)
                ? "https://via.placeholder.com/400x400/F8F9FA/1A1A2E?text=Product"
                : "/Assets/images/products/" + mi;
            imgList.Add(new { s = ms });
            imgsJson = new JavaScriptSerializer().Serialize(imgList);

            // Reviews
            var revs = DB.Query(@"SELECT rv.Rating,rv.Body,rv.CreatedAt,
                u.FirstName+' '+u.LastName AS UserName
                FROM Reviews rv INNER JOIN Users u ON rv.UserID=u.UserID
                WHERE rv.ProductID=@pid AND rv.IsApproved=1 ORDER BY rv.CreatedAt DESC",
                DB.P("@pid", pid));
            if (revs.Rows.Count == 0) pnlNoRev.Visible = true;
            else { rptRevs.DataSource = revs; rptRevs.DataBind(); }

            if (Auth.IsUser) pnlWriteRev.Visible = true;
            else pnlLoginRev.Visible = true;

            // Related
            var related = DB.Query(
                "SELECT TOP 4 ProductID,Name,Slug,Price,DiscountPrice,MainImage" +
                " FROM Products WHERE CategoryID=@cid AND ProductID<>@pid AND IsActive=1 ORDER BY NEWID()",
                DB.P("@cid", r["CategoryID"]), DB.P("@pid", pid));
            rptRelated.DataSource = related;
            rptRelated.DataBind();
        }

        protected void btnRev_Click(object sender, EventArgs e)
        {
            if (!Auth.IsUser) return;
            string slug = Request.QueryString["slug"] ?? "";
            int rating = 0;
            int.TryParse(hfRating.Value, out rating);
            string body = txtRev.Text.Trim();

            if (rating == 0 || string.IsNullOrEmpty(body))
            {
                pnlRevErr.Visible = true;
                litRevErr.Text    = "Select a rating and write your review.";
                return;
            }

            object pd = DB.Scalar("SELECT ProductID FROM Products WHERE Slug=@s", DB.P("@s", slug));
            if (pd == null) return;
            int pid = Convert.ToInt32(pd);

            object dup = DB.Scalar(
                "SELECT COUNT(*) FROM Reviews WHERE ProductID=@p AND UserID=@u",
                DB.P("@p", pid), DB.P("@u", Auth.UID));
            if (Convert.ToInt32(dup) > 0)
            {
                pnlRevErr.Visible = true;
                litRevErr.Text    = "You already reviewed this product.";
                return;
            }

            DB.Execute("INSERT INTO Reviews(ProductID,UserID,Rating,Body) VALUES(@p,@u,@r,@b)",
                DB.P("@p", pid), DB.P("@u", Auth.UID),
                DB.P("@r", rating), DB.P("@b", body));
            Response.Redirect(Request.Url.AbsoluteUri);
        }

        string BuildStars(double avg)
        {
            var sb = new StringBuilder();
            for (int i = 1; i <= 5; i++)
            {
                if      (avg >= i)       sb.Append("<span class='star'>★</span>");
                else if (avg >= i - 0.5) sb.Append("<span class='star' style='opacity:.5'>★</span>");
                else                     sb.Append("<span style='color:#dee2e6'>★</span>");
            }
            return sb.ToString();
        }
    }
}
