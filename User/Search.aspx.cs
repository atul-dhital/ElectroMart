using System;
using ElectroMart;
namespace ElectroMart
{
    public partial class SearchPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string q = (Request.QueryString["q"] ?? "").Trim();
                litQ.Text = Auth.Safe(q);
                if (string.IsNullOrEmpty(q)) { pnlNone.Visible=true; litCount.Text="0"; return; }
                var dt = DB.Query(@"SELECT p.ProductID,p.Name,p.Slug,p.Price,p.DiscountPrice,p.MainImage,c.Name AS CategoryName
                    FROM Products p INNER JOIN Categories c ON p.CategoryID=c.CategoryID
                    WHERE p.IsActive=1 AND (p.Name LIKE @q OR p.Brand LIKE @q OR c.Name LIKE @q OR p.Description LIKE @q)
                    ORDER BY p.IsFeatured DESC,p.Name", DB.P("@q","%"+q+"%"));
                litCount.Text = dt.Rows.Count.ToString();
                if (dt.Rows.Count == 0) pnlNone.Visible = true;
                else { rptRes.DataSource=dt; rptRes.DataBind(); }
            }
        }
    }
}
