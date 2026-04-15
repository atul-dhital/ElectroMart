using System;
using System.Configuration;
using System.Text.RegularExpressions;

namespace ElectroMart
{
    // C# 5 compatible - no expression-bodied members, no string interpolation
    public static class Helpers
    {
        public static string Currency
        {
            get
            {
                string c = ConfigurationManager.AppSettings["Currency"];
                return c == null ? "Rs. " : c;
            }
        }

        public static string FormatPrice(decimal amt)
        {
            return Currency + amt.ToString("N0");
        }

        public static decimal DeliveryFee(decimal subtotal)
        {
            string freeStr = ConfigurationManager.AppSettings["FreeDelivery"];
            string feeStr  = ConfigurationManager.AppSettings["DeliveryFee"];
            decimal free   = freeStr == null ? 5000 : decimal.Parse(freeStr);
            decimal fee    = feeStr  == null ? 150  : decimal.Parse(feeStr);
            return subtotal >= free ? 0 : fee;
        }

        public static string Slug(string name)
        {
            if (string.IsNullOrEmpty(name)) return "";
            string lower = name.ToLower().Trim();
            string slug  = Regex.Replace(lower, @"[^a-z0-9]+", "-");
            return slug.Trim('-');
        }

        public static string OrderCode()
        {
            object cnt = DB.Scalar("SELECT COUNT(*) FROM Orders");
            int count  = cnt == null ? 0 : Convert.ToInt32(cnt);
            return "EM-" + (count + 1).ToString("D5");
        }

        public static int CartCount(int uid)
        {
            object r = DB.Scalar(
                "SELECT ISNULL(SUM(Quantity),0) FROM Cart WHERE UserID=@u",
                DB.P("@u", uid));
            return r == null ? 0 : Convert.ToInt32(r);
        }
    }
}
