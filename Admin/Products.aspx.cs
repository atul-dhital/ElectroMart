using System;
using System.Web.UI.WebControls;
using ElectroMart;
namespace ElectroMart
{
    public partial class AdminProducts : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e) { if(!IsPostBack) Load(); }
        void Load()
        {
            string q=Request.QueryString["q"]??"";
            string sql=@"SELECT p.ProductID,p.Name,p.SKU,p.Price,p.DiscountPrice,p.Stock,p.MainImage,p.IsActive,c.Name AS CatName FROM Products p INNER JOIN Categories c ON p.CategoryID=c.CategoryID WHERE 1=1";
            var prms=new System.Collections.Generic.List<System.Data.SqlClient.SqlParameter>();
            if(!string.IsNullOrEmpty(q)){sql+=" AND (p.Name LIKE @q OR p.SKU LIKE @q)";prms.Add(DB.P("@q","%"+q+"%"));}
            sql+=" ORDER BY p.CreatedAt DESC";
            var dt=DB.Query(sql,prms.ToArray());
            litCnt.Text=dt.Rows.Count.ToString();
            rptP.DataSource=dt; rptP.DataBind();
        }
        protected void rptP_Command(object s, RepeaterCommandEventArgs e)
        {
            if(e.CommandName=="Del") DB.Execute("UPDATE Products SET IsActive=0 WHERE ProductID=@id",DB.P("@id",e.CommandArgument));
            Load();
        }
    }
}
