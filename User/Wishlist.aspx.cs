using System;
using ElectroMart;
namespace ElectroMart
{
    public partial class WishlistPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Auth.IsUser) Response.Redirect("/User/Login.aspx?ret=/User/Wishlist.aspx");
            if (!IsPostBack)
            {
                var dt = DB.Query(@"SELECT p.ProductID,p.Name,p.Slug,p.Price,p.DiscountPrice,p.MainImage
                    FROM Wishlist w INNER JOIN Products p ON w.ProductID=p.ProductID
                    WHERE w.UserID=@u AND p.IsActive=1 ORDER BY w.AddedAt DESC",
                    DB.P("@u", Auth.UID));
                if (dt.Rows.Count == 0) pnlEmpty.Visible = true;
                else { rptWL.DataSource = dt; rptWL.DataBind(); }
            }
        }
    }
}
