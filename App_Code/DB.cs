using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace ElectroMart
{
    // C# 5 compatible - no expression-bodied members
    public static class DB
    {
        private static string GetConn()
        {
            var connection = Environment.GetEnvironmentVariable("ELECTROMART_DB_CONNECTION_STRING");
            if (String.IsNullOrWhiteSpace(connection))
            {
                var configured = ConfigurationManager.ConnectionStrings["ElectroMartDB"];
                connection = configured == null ? null : configured.ConnectionString;
            }
            if (String.IsNullOrWhiteSpace(connection))
                throw new ConfigurationErrorsException("ElectroMart database connection is not configured.");
            return connection;
        }

        public static DataTable Query(string sql, params SqlParameter[] p)
        {
            using (var con = new SqlConnection(GetConn()))
            using (var cmd = new SqlCommand(sql, con))
            {
                if (p != null) cmd.Parameters.AddRange(p);
                var dt = new DataTable();
                con.Open();
                new SqlDataAdapter(cmd).Fill(dt);
                return dt;
            }
        }

        public static int Execute(string sql, params SqlParameter[] p)
        {
            using (var con = new SqlConnection(GetConn()))
            using (var cmd = new SqlCommand(sql, con))
            {
                if (p != null) cmd.Parameters.AddRange(p);
                con.Open();
                return cmd.ExecuteNonQuery();
            }
        }

        public static object Scalar(string sql, params SqlParameter[] p)
        {
            using (var con = new SqlConnection(GetConn()))
            using (var cmd = new SqlCommand(sql, con))
            {
                if (p != null) cmd.Parameters.AddRange(p);
                con.Open();
                return cmd.ExecuteScalar();
            }
        }

        public static int Insert(string sql, params SqlParameter[] p)
        {
            object result = Scalar(sql + "; SELECT SCOPE_IDENTITY();", p);
            if (result == null || result == DBNull.Value) return -1;
            return Convert.ToInt32(result);
        }

        public static SqlParameter P(string name, object value)
        {
            if (value == null)
                return new SqlParameter(name, DBNull.Value);
            return new SqlParameter(name, value);
        }
    }
}
