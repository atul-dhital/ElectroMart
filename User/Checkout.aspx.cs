using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using ElectroMart;

namespace ElectroMart
{
    public partial class CheckoutPage : Page
    {
        decimal _sub = 0, _del = 0, _tot = 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Auth.IsUser) Response.Redirect("/User/Login.aspx?ret=/User/Checkout.aspx");
            if (!IsPostBack) { LoadSummary(); PreFill(); }
        }

        void LoadSummary()
        {
            var dt = DB.Query(@"SELECT c.Quantity,p.Name,p.MainImage,
                ISNULL(p.DiscountPrice,p.Price) AS UnitPrice,
                c.Quantity*ISNULL(p.DiscountPrice,p.Price) AS LineTotal
                FROM Cart c INNER JOIN Products p ON c.ProductID=p.ProductID
                WHERE c.UserID=@u AND p.IsActive=1",
                DB.P("@u", Auth.UID));

            if (dt.Rows.Count == 0) { Response.Redirect("/User/Cart.aspx"); return; }

            rptItems.DataSource = dt;
            rptItems.DataBind();

            foreach (DataRow r in dt.Rows)
                _sub += Convert.ToDecimal(r["LineTotal"]);

            _del = Helpers.DeliveryFee(_sub);
            _tot = _sub + _del;

            litSub.Text   = _sub.ToString("N0");
            litDel.Text   = _del == 0 ? "FREE" : "Rs. " + _del.ToString("N0");
            litTotal.Text = _tot.ToString("N0");

            ViewState["sub"] = _sub;
            ViewState["del"] = _del;
            ViewState["tot"] = _tot;
        }

        void PreFill()
        {
            var dt = DB.Query(
                "SELECT FirstName+' '+LastName AS N,Phone,Address,City FROM Users WHERE UserID=@u",
                DB.P("@u", Auth.UID));
            if (dt.Rows.Count == 0) return;
            var r      = dt.Rows[0];
            txtName.Text  = r["N"].ToString();
            txtPhone.Text = r["Phone"].ToString();
            txtAddr.Text  = r["Address"].ToString();
            try { ddlCity.SelectedValue = r["City"].ToString(); } catch { }
        }

        protected void btnOrder_Click(object sender, EventArgs e)
        {
            _sub = ViewState["sub"] != null ? (decimal)ViewState["sub"] : 0;
            _del = ViewState["del"] != null ? (decimal)ViewState["del"] : 0;
            _tot = ViewState["tot"] != null ? (decimal)ViewState["tot"] : 0;

            string name  = txtName.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string addr  = txtAddr.Text.Trim();
            string city  = ddlCity.SelectedValue;

            if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(phone) ||
                string.IsNullOrEmpty(addr)  || string.IsNullOrEmpty(city))
            {
                ShowErr("Please fill in all delivery details.");
                return;
            }

            int uid = Auth.UID;
            var cart = DB.Query(@"SELECT c.ProductID,c.Quantity,p.Name AS ProductName,
                ISNULL(p.DiscountPrice,p.Price) AS UnitPrice
                FROM Cart c INNER JOIN Products p ON c.ProductID=p.ProductID
                WHERE c.UserID=@u AND p.IsActive=1",
                DB.P("@u", uid));

            if (cart.Rows.Count == 0) { Response.Redirect("/User/Cart.aspx"); return; }

            string code = Helpers.OrderCode();
            string pm   = rbEsewa.Checked ? "eSewa" : "COD";

            int orderId = DB.Insert(
                "INSERT INTO Orders(UserID,OrderCode,Status,PaymentMethod,PaymentStatus," +
                "SubTotal,Delivery,Total,ShipName,ShipPhone,ShipAddress,ShipCity,Notes)" +
                " VALUES(@uid,@code,'Pending',@pm,'Unpaid',@sub,@del,@tot,@sn,@sp,@sa,@sc,@no)",
                DB.P("@uid", uid),   DB.P("@code", code), DB.P("@pm", pm),
                DB.P("@sub", _sub),  DB.P("@del", _del),  DB.P("@tot", _tot),
                DB.P("@sn", name),   DB.P("@sp", phone),
                DB.P("@sa", addr),   DB.P("@sc", city),
                DB.P("@no", txtNotes.Text.Trim()));

            if (orderId <= 0) { ShowErr("Failed to place order. Try again."); return; }

            foreach (DataRow r in cart.Rows)
            {
                DB.Execute(
                    "INSERT INTO OrderItems(OrderID,ProductID,ProductName,Price,Quantity)" +
                    " VALUES(@oid,@pid,@pn,@pr,@qty)",
                    DB.P("@oid", orderId), DB.P("@pid", r["ProductID"]),
                    DB.P("@pn",  r["ProductName"]),
                    DB.P("@pr",  r["UnitPrice"]),
                    DB.P("@qty", r["Quantity"]));
            }

            DB.Execute("DELETE FROM Cart WHERE UserID=@u", DB.P("@u", uid));

            if (pm == "eSewa")
            {
                string baseUrl = Request.Url.Scheme + "://" + Request.Url.Authority;
                string su = baseUrl + "/User/EsewaSuccess.aspx?oid=" + orderId + "&code=" + code;
                string fu = baseUrl + "/User/EsewaFail.aspx?oid=" + orderId;

                // No string interpolation - use concatenation
                string script =
                    "document.getElementById('e_amt').value='" + _sub.ToString("F2") + "';" +
                    "document.getElementById('e_tAmt').value='" + _tot.ToString("F2") + "';" +
                    "document.getElementById('e_pid').value='" + code + "';" +
                    "document.getElementById('e_su').value='" + su + "';" +
                    "document.getElementById('e_fu').value='" + fu + "';" +
                    "document.getElementById('esewaForm').submit();";

                ScriptManager.RegisterStartupScript(this, GetType(), "esewa", script, true);
            }
            else
            {
                Response.Redirect("/User/OrderConfirm.aspx?id=" + orderId);
            }
        }

        void ShowErr(string m)
        {
            pnlErr.Visible = true;
            litErr.Text    = Auth.Safe(m);
        }
    }
}
