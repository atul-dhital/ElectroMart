using System;
using System.Data;
using ElectroMart;
namespace ElectroMart
{
    public partial class CartPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Auth.IsUser) Response.Redirect("/User/Login.aspx?ret=/User/Cart.aspx");
            if (!IsPostBack) Load();
        }
        void Load()
        {
            var dt=DB.Query(@"SELECT c.CartID,c.Quantity,p.Name,p.Slug,p.MainImage,ISNULL(p.DiscountPrice,p.Price) AS UnitPrice,c.Quantity*ISNULL(p.DiscountPrice,p.Price) AS LineTotal FROM Cart c INNER JOIN Products p ON c.ProductID=p.ProductID WHERE c.UserID=@u AND p.IsActive=1 ORDER BY c.AddedAt DESC", DB.P("@u",Auth.UID));
            if(dt.Rows.Count==0) { pnlEmpty.Visible=true; return; }
            pnlCart.Visible=true;
            rptCart.DataSource=dt; rptCart.DataBind();
            decimal sub=0; foreach(DataRow r in dt.Rows) sub+=Convert.ToDecimal(r["LineTotal"]);
            decimal del=Helpers.DeliveryFee(sub), tot=sub+del;
            litSub.Text=sub.ToString("N0"); litRawSub.Text=sub.ToString("F2");
            litDel.Text=del==0?"FREE":"Rs. "+del.ToString("N0");
            litTotal.Text=tot.ToString("N0");
        }
    }
}
