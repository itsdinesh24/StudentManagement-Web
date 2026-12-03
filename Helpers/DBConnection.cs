using System;
using System.Configuration;
using System.Data.SqlClient;

namespace StudentManagementWeb.Helpers
{
    public class DBConnection
    {
        private static string connectionString =
            ConfigurationManager.ConnectionStrings["StudentDBConnection"].ConnectionString;

        public static SqlConnection GetConnection()
        {
            return new SqlConnection(connectionString);
        }
    }
}