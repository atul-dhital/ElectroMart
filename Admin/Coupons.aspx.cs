using System;
using System.Web.UI.WebControls;
using ElectroMart;

namespace ElectroMart
{
    public partial class AdminCoupons : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e) { if (!IsPostBack) Load(); }

        void Load()
        {
            var dt = DB.Query("SELECT * FROM Coupons ORDER BY CreatedAt DESC");
            rptCoup.DataSource = dt;
            rptCoup.DataBind();
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            string code = txtCode.Text.Trim().ToUpper();
            if (string.IsNullOrEmpty(code)) return;

            object dup = DB.Scalar("SELECT COUNT(*) FROM Coupons WHERE Code=@c", DB.P("@c", code));
            if (Convert.ToInt32(dup) > 0)
            {
                litOK.Text    = "Code already exists.";
                pnlOK.Visible = true;
                Load(); return;
            }

            decimal val = 0, min = 0;
            int max = 0;
            decimal.TryParse(txtVal.Text, out val);
            decimal.TryParse(txtMin.Text, out min);
            int.TryParse(txtMax.Text, out max);

            object exp = DBNull.Value;
            if (!string.IsNullOrEmpty(txtExp.Text))
                exp = DateTime.Parse(txtExp.Text);

            DB.Execute(
                "INSERT INTO Coupons(Code,DiscountType,DiscountValue,MinOrder,MaxUses,ExpiresAt,IsActive)" +
                " VALUES(@co,@dt,@dv,@mo,@mu,@ex,@ac)",
                DB.P("@co", code), DB.P("@dt", ddlType.SelectedValue),
                DB.P("@dv", val),  DB.P("@mo", min),
                DB.P("@mu", max),  DB.P("@ex", exp),
                DB.P("@ac", chkAct.Checked));

            litOK.Text    = "Coupon '" + code + "' created.";
            pnlOK.Visible = true;
            txtCode.Text  = txtVal.Text = txtExp.Text = "";
            txtMin.Text   = txtMax.Text = "0";
            Load();
        }

        protected void rptCoup_Command(object s, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Del")
            {
                DB.Execute("DELETE FROM Coupons WHERE CouponID=@id", DB.P("@id", e.CommandArgument));
                litOK.Text    = "Coupon deleted.";
                pnlOK.Visible = true;
            }
            Load();
        }
    }
}
