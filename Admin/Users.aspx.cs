using System;
using System.Web.UI.WebControls;
using ElectroMart;
namespace ElectroMart
{
    public partial class AdminUsers : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e) { if(!IsPostBack) Load(); }
        void Load()
        {
            string q=Request.QueryString["q"]??"";
            string sql=@"SELECT u.UserID,u.FirstName,u.LastName,u.Email,u.Phone,u.City,u.IsActive,u.CreatedAt,COUNT(o.OrderID) AS OrderCount FROM Users u LEFT JOIN Orders o ON u.UserID=o.UserID WHERE 1=1";
            var pl=new System.Collections.Generic.List<System.Data.SqlClient.SqlParameter>();
            if(!string.IsNullOrEmpty(q)){sql+=" AND (u.FirstName LIKE @q OR u.LastName LIKE @q OR u.Email LIKE @q)";pl.Add(DB.P("@q","%"+q+"%"));}
            sql+=" GROUP BY u.UserID,u.FirstName,u.LastName,u.Email,u.Phone,u.City,u.IsActive,u.CreatedAt ORDER BY u.CreatedAt DESC";
            var dt=DB.Query(sql,pl.ToArray());
            litCnt.Text=dt.Rows.Count.ToString();
            rptUsers.DataSource=dt; rptUsers.DataBind();
        }
        protected void rptUsers_Command(object s, RepeaterCommandEventArgs e)
        {
            var parts=e.CommandArgument.ToString().Split('|');
            int uid=Convert.ToInt32(parts[0]); bool cur=parts[1].ToLower()=="true";
            DB.Execute("UPDATE Users SET IsActive=@ac WHERE UserID=@u",DB.P("@ac",!cur),DB.P("@u",uid));
            Load();
        }
    }
}
