using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Data.SqlClient;
using System.Web.UI;
using ElectroMart;

namespace ElectroMart
{
    public partial class AdminProductForm : Page
    {
        int editId = 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            int.TryParse(Request.QueryString["id"], out editId);
            if (!IsPostBack) { LoadCats(); if (editId > 0) LoadProduct(); }
        }

        void LoadCats()
        {
            var dt = DB.Query("SELECT CategoryID,Name FROM Categories WHERE IsActive=1 ORDER BY SortOrder");
            ddlCat.DataSource    = dt;
            ddlCat.DataTextField  = "Name";
            ddlCat.DataValueField = "CategoryID";
            ddlCat.DataBind();
            ddlCat.Items.Insert(0, new System.Web.UI.WebControls.ListItem("-- Select --", ""));
        }

        void LoadProduct()
        {
            litT.Text = litT2.Text = "Edit Product";
            var dt = DB.Query("SELECT * FROM Products WHERE ProductID=@id", DB.P("@id", editId));
            if (dt.Rows.Count == 0) { Response.Redirect("/Admin/Products.aspx"); return; }
            var r = dt.Rows[0];
            txtName.Text  = r["Name"].ToString();
            txtBrand.Text = r["Brand"].ToString();
            txtDesc.Text  = r["Description"].ToString();
            txtPrice.Text = r["Price"].ToString();
            txtDisc.Text  = r["DiscountPrice"] == DBNull.Value ? "" : r["DiscountPrice"].ToString();
            txtStock.Text = r["Stock"].ToString();
            txtSKU.Text   = r["SKU"].ToString();
            txtSlug.Text  = r["Slug"].ToString();
            chkActive.Checked = Convert.ToBoolean(r["IsActive"]);
            chkFeat.Checked   = Convert.ToBoolean(r["IsFeatured"]);
            try { ddlCat.SelectedValue = r["CategoryID"].ToString(); } catch { }

            string img = r["MainImage"].ToString();
            if (!string.IsNullOrEmpty(img))
            {
                pnlCurImg.Visible = true;
                litCurImg.Text    = img;
                // No string interpolation - use concatenation
                Page.ClientScript.RegisterStartupScript(GetType(), "pi",
                    "document.getElementById('imgPreview').src='/Assets/images/products/" + img + "';", true);
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            string name = txtName.Text.Trim(), slug = txtSlug.Text.Trim();
            if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(ddlCat.SelectedValue))
            {
                pnlErr.Visible = true;
                litErr.Text    = "Name and category are required.";
                return;
            }
            if (string.IsNullOrEmpty(slug)) slug = Helpers.Slug(name);

            decimal price = 0, disc = 0;
            decimal.TryParse(txtPrice.Text, out price);
            decimal.TryParse(txtDisc.Text, out disc);
            int stock = 0;
            int.TryParse(txtStock.Text, out stock);

            string img = "";
            if (fuImg.HasFile)
            {
                string ext = Path.GetExtension(fuImg.FileName).ToLower();
                img = "prod_" + DateTime.Now.Ticks + ext;
                Directory.CreateDirectory(Server.MapPath("/Assets/images/products/"));
                fuImg.SaveAs(Server.MapPath("/Assets/images/products/" + img));
            }

            object discVal = disc > 0 ? (object)disc : DBNull.Value;

            if (editId > 0)
            {
                string sql = "UPDATE Products SET CategoryID=@cat,Name=@nm,Slug=@sl,Description=@dsc," +
                             "Price=@pr,DiscountPrice=@dp,Stock=@stk,SKU=@sku,Brand=@br,IsActive=@ac,IsFeatured=@ft";
                var pl = new List<SqlParameter>
                {
                    DB.P("@cat", ddlCat.SelectedValue), DB.P("@nm", name),
                    DB.P("@sl", slug),    DB.P("@dsc", txtDesc.Text.Trim()),
                    DB.P("@pr", price),   DB.P("@dp", discVal),
                    DB.P("@stk", stock),  DB.P("@sku", txtSKU.Text.Trim()),
                    DB.P("@br", txtBrand.Text.Trim()),
                    DB.P("@ac", chkActive.Checked), DB.P("@ft", chkFeat.Checked)
                };
                if (!string.IsNullOrEmpty(img)) { sql += ",MainImage=@img"; pl.Add(DB.P("@img", img)); }
                sql += " WHERE ProductID=@id";
                pl.Add(DB.P("@id", editId));
                DB.Execute(sql, pl.ToArray());
            }
            else
            {
                DB.Insert(
                    "INSERT INTO Products(CategoryID,Name,Slug,Description,Price,DiscountPrice,Stock,SKU,Brand,MainImage,IsActive,IsFeatured)" +
                    " VALUES(@cat,@nm,@sl,@dsc,@pr,@dp,@stk,@sku,@br,@img,@ac,@ft)",
                    DB.P("@cat", ddlCat.SelectedValue), DB.P("@nm", name),
                    DB.P("@sl", slug),   DB.P("@dsc", txtDesc.Text.Trim()),
                    DB.P("@pr", price),  DB.P("@dp", discVal),
                    DB.P("@stk", stock), DB.P("@sku", txtSKU.Text.Trim()),
                    DB.P("@br", txtBrand.Text.Trim()), DB.P("@img", img),
                    DB.P("@ac", chkActive.Checked), DB.P("@ft", chkFeat.Checked));
            }
            Response.Redirect("/Admin/Products.aspx");
        }
    }
}
