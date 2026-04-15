using System;
using ElectroMart;
namespace ElectroMart
{
    public partial class RegisterPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e) { if (Auth.IsUser) Response.Redirect("/Default.aspx"); }
        protected void btnReg_Click(object sender, EventArgs e)
        {
            string first=txtFirst.Text.Trim(), last=txtLast.Text.Trim(), email=txtEmail.Text.Trim().ToLower(), pwd=txtPwd.Text;
            if (string.IsNullOrEmpty(first)||string.IsNullOrEmpty(last)||string.IsNullOrEmpty(email)||string.IsNullOrEmpty(pwd)) { ShowErr("Fill all required fields."); return; }
            if (pwd.Length<6) { ShowErr("Password must be at least 6 characters."); return; }
            if (pwd!=txtPwd2.Text) { ShowErr("Passwords do not match."); return; }
            var dup = DB.Scalar("SELECT COUNT(*) FROM Users WHERE Email=@e", DB.P("@e", email));
            if (Convert.ToInt32(dup)>0) { ShowErr("Email already registered."); return; }
            int id = DB.Insert("INSERT INTO Users(FirstName,LastName,Email,Phone,PasswordHash,City) VALUES(@fn,@ln,@em,@ph,@pw,@ci)",
                DB.P("@fn",first), DB.P("@ln",last), DB.P("@em",email),
                DB.P("@ph",txtPhone.Text.Trim()), DB.P("@pw",Auth.Hash(pwd)), DB.P("@ci",ddlCity.SelectedValue));
            if (id>0) { Auth.LoginUser(id, first+" "+last, email); Response.Redirect("/Default.aspx"); }
            else ShowErr("Registration failed. Try again.");
        }
        void ShowErr(string m) { pnlErr.Visible=true; litErr.Text=Auth.Safe(m); }
    }
}
