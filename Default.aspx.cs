using System;
using ElectroMart;

namespace ElectroMart
{
    public partial class DefaultPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                var featured = DB.Query(@"SELECT TOP 8 p.ProductID,p.Name,p.Slug,p.Price,p.DiscountPrice,p.Stock,p.MainImage,c.Name AS CategoryName
                    FROM Products p INNER JOIN Categories c ON p.CategoryID=c.CategoryID
                    WHERE p.IsActive=1 AND p.IsFeatured=1 ORDER BY p.CreatedAt DESC");
                rptFeatured.DataSource = featured;
                rptFeatured.DataBind();

                var latest = DB.Query(@"SELECT TOP 8 p.ProductID,p.Name,p.Slug,p.Price,p.DiscountPrice,p.Stock,p.MainImage,c.Name AS CategoryName
                    FROM Products p INNER JOIN Categories c ON p.CategoryID=c.CategoryID
                    WHERE p.IsActive=1 AND p.IsFeatured=0 ORDER BY p.CreatedAt DESC");
                rptLatest.DataSource = latest;
                rptLatest.DataBind();
            }
        }
    }
}
