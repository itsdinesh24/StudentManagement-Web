using System;
using System.Data.SqlClient;
using StudentManagementWeb.Helpers;

namespace StudentManagementWeb
{
    public partial class TestConnection : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection connection = DBConnection.GetConnection())
                {
                    connection.Open();

                    Response.Write("Database Connected Successfully!");
                }
            }
            catch (Exception ex)
            {
                Response.Write("Database Connection Failed: " + ex.Message);
            }
        }
    }
}