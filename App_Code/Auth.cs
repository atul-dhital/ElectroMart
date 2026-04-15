using System;
using System.Security.Cryptography;
using System.Text;
using System.Web;

namespace ElectroMart
{
    // C# 5 compatible - no expression bodies, no ?. operator, no ?? on null-conditional
    public static class Auth
    {
        // SHA-256 password hashing
        public static string Hash(string plain)
        {
            using (var sha = SHA256.Create())
            {
                byte[] bytes = sha.ComputeHash(Encoding.UTF8.GetBytes(plain));
                var sb = new StringBuilder();
                foreach (byte b in bytes)
                    sb.Append(b.ToString("X2"));
                return sb.ToString();
            }
        }

        public static bool Verify(string plain, string stored)
        {
            return Hash(plain).Equals(stored, StringComparison.OrdinalIgnoreCase);
        }

        // ── User session ─────────────────────────────────────────
        public static void LoginUser(int id, string name, string email)
        {
            HttpContext.Current.Session["UID"]    = id;
            HttpContext.Current.Session["UName"]  = name;
            HttpContext.Current.Session["UEmail"] = email;
        }

        public static void LogoutUser()
        {
            HttpContext.Current.Session.Remove("UID");
            HttpContext.Current.Session.Remove("UName");
            HttpContext.Current.Session.Remove("UEmail");
        }

        public static bool IsUser
        {
            get { return HttpContext.Current.Session["UID"] != null; }
        }

        public static int UID
        {
            get
            {
                if (HttpContext.Current.Session["UID"] == null) return 0;
                return (int)HttpContext.Current.Session["UID"];
            }
        }

        public static string UName
        {
            get
            {
                object val = HttpContext.Current.Session["UName"];
                return val == null ? "" : val.ToString();
            }
        }

        // ── Admin session ─────────────────────────────────────────
        public static void LoginAdmin(int id, string name)
        {
            HttpContext.Current.Session["AID"]   = id;
            HttpContext.Current.Session["AName"] = name;
        }

        public static void LogoutAdmin()
        {
            HttpContext.Current.Session.Remove("AID");
            HttpContext.Current.Session.Remove("AName");
        }

        public static bool IsAdmin
        {
            get { return HttpContext.Current.Session["AID"] != null; }
        }

        public static int AID
        {
            get
            {
                if (HttpContext.Current.Session["AID"] == null) return 0;
                return (int)HttpContext.Current.Session["AID"];
            }
        }

        public static string AName
        {
            get
            {
                object val = HttpContext.Current.Session["AName"];
                return val == null ? "" : val.ToString();
            }
        }

        // ── XSS protection ───────────────────────────────────────
        public static string Safe(string s)
        {
            if (s == null) return "";
            return HttpUtility.HtmlEncode(s.Trim());
        }
    }
}
