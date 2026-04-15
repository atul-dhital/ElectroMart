using System;
using System.Data;
using ElectroMart;
namespace ElectroMart
{
    public partial class AdminOrderDetail : System.Web.UI.Page
    {
        int oid=0;
        protected void Page_Load(object sender, EventArgs e){ int.TryParse(Request.QueryString["id"],out oid); if(oid==0)Response.Redirect("/Admin/Orders.aspx"); if(!IsPostBack)Load(); }
        void Load()
        {
            var dt=DB.Query("SELECT * FROM Orders WHERE OrderID=@id",DB.P("@id",oid));
            if(dt.Rows.Count==0){Response.Redirect("/Admin/Orders.aspx");return;}
            var r=dt.Rows[0];
            litCode.Text=litCode2.Text=r["OrderCode"].ToString();
            litSub.Text=Convert.ToDecimal(r["SubTotal"]).ToString("N0");
            litDel.Text=Convert.ToDecimal(r["Delivery"]).ToString("N0");
            litTotal.Text=Convert.ToDecimal(r["Total"]).ToString("N0");
            litSN.Text=r["ShipName"].ToString(); litSA.Text=r["ShipAddress"].ToString();
            litSC.Text=r["ShipCity"].ToString(); litSP.Text=r["ShipPhone"].ToString();
            try{ddlStatus.SelectedValue=r["Status"].ToString();ddlPay.SelectedValue=r["PaymentStatus"].ToString();}catch{}
            var items=DB.Query("SELECT * FROM OrderItems WHERE OrderID=@id",DB.P("@id",oid));
            rptItems.DataSource=items; rptItems.DataBind();
        }
        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            DB.Execute("UPDATE Orders SET Status=@s,PaymentStatus=@ps WHERE OrderID=@id",DB.P("@s",ddlStatus.SelectedValue),DB.P("@ps",ddlPay.SelectedValue),DB.P("@id",oid));
            litOK.Text="Order status updated."; pnlOK.Visible=true; Load();
        }
    }
}
