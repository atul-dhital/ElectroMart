<%@ WebHandler Language="C#" Class="AjaxHandler" %>
using System;
using System.Collections.Generic;
using System.Data;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.SessionState;
using ElectroMart;

public class AjaxHandler : IHttpHandler, IRequiresSessionState
{
    JavaScriptSerializer js = new JavaScriptSerializer();

    public void ProcessRequest(HttpContext ctx)
    {
        ctx.Response.ContentType = "application/json";
        string action = ctx.Request.Form["action"] ?? ctx.Request.QueryString["action"] ?? "";

        try
        {
            switch (action)
            {
                case "addcart":    AddCart(ctx);    break;
                case "updatecart": UpdateCart(ctx); break;
                case "removecart": RemoveCart(ctx); break;
                case "wishlist":   Wishlist(ctx);   break;
                case "search":     Search(ctx);     break;
                case "coupon":     Coupon(ctx);     break;
                default:
                    ctx.Response.Write(js.Serialize(new { ok = false, msg = "Unknown action" }));
                    break;
            }
        }
        catch (Exception ex)
        {
            ctx.Response.Write(js.Serialize(new { ok = false, msg = ex.Message }));
        }
    }

    void AddCart(HttpContext ctx)
    {
        if (!Auth.IsUser) { ctx.Response.Write(js.Serialize(new { ok = false, msg = "Please login to add to cart." })); return; }
        int pid = int.Parse(ctx.Request.Form["pid"] ?? "0");
        int qty = int.Parse(ctx.Request.Form["qty"] ?? "1");
        int uid = Auth.UID;

        var prod = DB.Query("SELECT Stock FROM Products WHERE ProductID=@p AND IsActive=1", DB.P("@p", pid));
        if (prod.Rows.Count == 0) { ctx.Response.Write(js.Serialize(new { ok = false, msg = "Product not found." })); return; }
        if (Convert.ToInt32(prod.Rows[0]["Stock"]) < qty) { ctx.Response.Write(js.Serialize(new { ok = false, msg = "Insufficient stock." })); return; }

        DB.Execute(@"IF EXISTS(SELECT 1 FROM Cart WHERE UserID=@u AND ProductID=@p)
                        UPDATE Cart SET Quantity=Quantity+@q WHERE UserID=@u AND ProductID=@p
                     ELSE INSERT INTO Cart(UserID,ProductID,Quantity) VALUES(@u,@p,@q)",
            DB.P("@u", uid), DB.P("@p", pid), DB.P("@q", qty));

        int count = Helpers.CartCount(uid);
        ctx.Response.Write(js.Serialize(new { ok = true, count = count }));
    }

    void UpdateCart(HttpContext ctx)
    {
        if (!Auth.IsUser) { ctx.Response.Write(js.Serialize(new { ok = false })); return; }
        int cid = int.Parse(ctx.Request.Form["cid"]);
        int qty = int.Parse(ctx.Request.Form["qty"]);
        DB.Execute("UPDATE Cart SET Quantity=@q WHERE CartID=@c AND UserID=@u",
            DB.P("@q", qty), DB.P("@c", cid), DB.P("@u", Auth.UID));
        ctx.Response.Write(js.Serialize(new { ok = true }));
    }

    void RemoveCart(HttpContext ctx)
    {
        if (!Auth.IsUser) { ctx.Response.Write(js.Serialize(new { ok = false })); return; }
        int cid = int.Parse(ctx.Request.Form["cid"]);
        DB.Execute("DELETE FROM Cart WHERE CartID=@c AND UserID=@u",
            DB.P("@c", cid), DB.P("@u", Auth.UID));
        ctx.Response.Write(js.Serialize(new { ok = true }));
    }

    void Wishlist(HttpContext ctx)
    {
        if (!Auth.IsUser) { ctx.Response.Write(js.Serialize(new { ok = false, msg = "Please login first." })); return; }
        int pid = int.Parse(ctx.Request.Form["pid"]);
        int uid = Auth.UID;
        var ex = DB.Scalar("SELECT COUNT(*) FROM Wishlist WHERE UserID=@u AND ProductID=@p",
            DB.P("@u", uid), DB.P("@p", pid));
        bool exists = Convert.ToInt32(ex) > 0;
        if (exists)
            DB.Execute("DELETE FROM Wishlist WHERE UserID=@u AND ProductID=@p", DB.P("@u", uid), DB.P("@p", pid));
        else
            DB.Execute("INSERT INTO Wishlist(UserID,ProductID) VALUES(@u,@p)", DB.P("@u", uid), DB.P("@p", pid));
        ctx.Response.Write(js.Serialize(new { ok = true, added = !exists }));
    }

    void Search(HttpContext ctx)
    {
        string q = ctx.Request.QueryString["q"] ?? "";
        if (q.Length < 2) { ctx.Response.Write("[]"); return; }
        var dt = DB.Query("SELECT TOP 8 Name,Slug FROM Products WHERE IsActive=1 AND (Name LIKE @q OR Brand LIKE @q) ORDER BY IsFeatured DESC",
            DB.P("@q", "%" + q + "%"));
        var list = new List<object>();
        foreach (DataRow r in dt.Rows)
            list.Add(new { Name = r["Name"].ToString(), Slug = r["Slug"].ToString() });
        ctx.Response.Write(js.Serialize(list));
    }

    void Coupon(HttpContext ctx)
    {
        string code = (ctx.Request.Form["code"] ?? "").Trim().ToUpper();
        decimal sub = 0; decimal.TryParse(ctx.Request.Form["sub"], out sub);

        var dt = DB.Query(@"SELECT * FROM Coupons WHERE Code=@c AND IsActive=1
            AND (ExpiresAt IS NULL OR ExpiresAt > GETDATE())
            AND (MaxUses=0 OR UsedCount < MaxUses)", DB.P("@c", code));

        if (dt.Rows.Count == 0) { ctx.Response.Write(js.Serialize(new { ok = false, msg = "Invalid or expired coupon." })); return; }

        DataRow r = dt.Rows[0];
        decimal minOrder = Convert.ToDecimal(r["MinOrder"]);
        if (sub < minOrder) { ctx.Response.Write(js.Serialize(new { ok = false, msg = "Minimum order Rs." + minOrder.ToString("N0") + " required." })); return; }

        string dtype = r["DiscountType"].ToString();
        decimal dval = Convert.ToDecimal(r["DiscountValue"]);
        decimal disc = dtype == "percent" ? Math.Round(sub * dval / 100, 0) : dval;
        disc = Math.Min(disc, sub);

        string msg = dtype == "percent" ? dval + "% discount applied!" : "Rs." + dval.ToString("N0") + " off applied!";
        ctx.Response.Write(js.Serialize(new { ok = true, disc = disc, msg = msg }));
    }

    public bool IsReusable => false;
}
