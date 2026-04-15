using System;
using System.Data;
using System.Web.UI.WebControls;
using ElectroMart;

namespace ElectroMart
{
    public partial class AdminCategories : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e) { if (!IsPostBack) Load(); }

        void Load()
        {
            var dt = DB.Query(@"SELECT c.*,COUNT(p.ProductID) AS Cnt
                FROM Categories c LEFT JOIN Products p ON c.CategoryID=p.CategoryID AND p.IsActive=1
                GROUP BY c.CategoryID,c.Name,c.Slug,c.Description,c.IsActive,c.SortOrder,c.CreatedAt
                ORDER BY c.SortOrder,c.Name");
            rptCats.DataSource = dt;
            rptCats.DataBind();
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            string name = txtName.Text.Trim(), slug = txtSlug.Text.Trim();
            if (string.IsNullOrEmpty(name)) return;
            if (string.IsNullOrEmpty(slug)) slug = Helpers.Slug(name);
            int sort = 0;
            int.TryParse(txtSort.Text, out sort);
            int id = Convert.ToInt32(hfID.Value);

            if (id > 0)
                DB.Execute("UPDATE Categories SET Name=@nm,Slug=@sl,Description=@dsc,SortOrder=@so,IsActive=@ac WHERE CategoryID=@id",
                    DB.P("@nm",name), DB.P("@sl",slug), DB.P("@dsc",txtDesc.Text.Trim()),
                    DB.P("@so",sort), DB.P("@ac",chkAct.Checked), DB.P("@id",id));
            else
                DB.Execute("INSERT INTO Categories(Name,Slug,Description,SortOrder,IsActive) VALUES(@nm,@sl,@dsc,@so,@ac)",
                    DB.P("@nm",name), DB.P("@sl",slug), DB.P("@dsc",txtDesc.Text.Trim()),
                    DB.P("@so",sort), DB.P("@ac",chkAct.Checked));

            litOK.Text   = id > 0 ? "Category updated." : "Category added.";
            pnlOK.Visible = true;
            Reset(); Load();
        }

        protected void btnCancel_Click(object sender, EventArgs e) { Reset(); Load(); }

        protected void rptCats_Command(object s, RepeaterCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            if (e.CommandName == "Edit")
            {
                var dt = DB.Query("SELECT * FROM Categories WHERE CategoryID=@id", DB.P("@id", id));
                if (dt.Rows.Count == 0) return;
                var r            = dt.Rows[0];
                hfID.Value       = id.ToString();
                txtName.Text     = r["Name"].ToString();
                txtSlug.Text     = r["Slug"].ToString();
                txtDesc.Text     = r["Description"].ToString();
                txtSort.Text     = r["SortOrder"].ToString();
                chkAct.Checked   = Convert.ToBoolean(r["IsActive"]);
                litFT.Text       = "Edit Category";
                btnCancel.Visible = true;
            }
            else if (e.CommandName == "Del")
            {
                object cnt = DB.Scalar("SELECT COUNT(*) FROM Products WHERE CategoryID=@id AND IsActive=1", DB.P("@id", id));
                if (Convert.ToInt32(cnt) > 0)
                {
                    litOK.Text    = "Cannot delete — has active products.";
                    pnlOK.Visible = true;
                }
                else
                {
                    DB.Execute("DELETE FROM Categories WHERE CategoryID=@id", DB.P("@id", id));
                    litOK.Text    = "Category deleted.";
                    pnlOK.Visible = true;
                }
            }
            Load();
        }

        void Reset()
        {
            hfID.Value   = "0";
            txtName.Text = txtSlug.Text = txtDesc.Text = "";
            txtSort.Text = "0";
            chkAct.Checked  = true;
            litFT.Text      = "Add Category";
            btnCancel.Visible = false;
        }
    }
}
