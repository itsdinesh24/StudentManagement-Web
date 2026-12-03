using System;
using System.Data;
using System.Data.SqlClient;
using StudentManagementWeb.Helpers;

namespace StudentManagementWeb
{
    public partial class Dashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // PREVENT BROWSER CACHE
            Response.Cache.SetCacheability(
                System.Web.HttpCacheability.NoCache);

            Response.Cache.SetNoStore();

            Response.Cache.SetExpires(DateTime.UtcNow.AddMinutes(-1));

            // CHECK LOGIN SESSION
            if (Session["Username"] == null)
            {
                Response.Redirect(
                    ResolveUrl("~/Account/Login.aspx"),
                    false);

                Context.ApplicationInstance.CompleteRequest();
                return;
            }

            // LOAD DASHBOARD DATA
            if (!IsPostBack)
            {
                LoadStudentCount();
                LoadCourseCount();
                LoadDepartmentCount();
                LoadRecentStudents();
            }
        }

        // LOAD STUDENT COUNT
        private void LoadStudentCount()
        {
            try
            {
                using (SqlConnection connection = DBConnection.GetConnection())
                {
                    connection.Open();

                    string query = "SELECT COUNT(*) FROM Students";

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        int count = Convert.ToInt32(command.ExecuteScalar());
                        lblTotalStudents.Text = count.ToString();
                    }
                }
            }
            catch (Exception)
            {
                lblTotalStudents.Text = "Error";
            }
        }

        // LOAD COURSE COUNT
        private void LoadCourseCount()
        {
            try
            {
                using (SqlConnection connection = DBConnection.GetConnection())
                {
                    connection.Open();

                    string query = "SELECT COUNT(*) FROM Courses";

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        int count = Convert.ToInt32(command.ExecuteScalar());
                        lblTotalCourses.Text = count.ToString();
                    }
                }
            }
            catch (Exception)
            {
                lblTotalCourses.Text = "Error";
            }
        }

        // LOAD DEPARTMENT COUNT
        private void LoadDepartmentCount()
        {
            try
            {
                using (SqlConnection connection = DBConnection.GetConnection())
                {
                    connection.Open();

                    string query = "SELECT COUNT(*) FROM Departments";

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        int count = Convert.ToInt32(command.ExecuteScalar());
                        lblTotalDepartments.Text = count.ToString();
                    }
                }
            }
            catch (Exception)
            {
                lblTotalDepartments.Text = "Error";
            }
        }

        // LOAD RECENT STUDENTS
        private void LoadRecentStudents()
        {
            try
            {
                using (SqlConnection connection = DBConnection.GetConnection())
                {
                    connection.Open();

                    string query = @"
                        SELECT TOP 5
                            s.StudentCode,
                            s.StudentName,
                            s.Email,
                            d.DepartmentName,
                            c.CourseName
                        FROM Students s
                        INNER JOIN Departments d
                            ON s.DepartmentID = d.DepartmentID
                        INNER JOIN Courses c
                            ON s.CourseID = c.CourseID
                        ORDER BY s.StudentID DESC";

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        using (SqlDataAdapter adapter = new SqlDataAdapter(command))
                        {
                            DataTable dt = new DataTable();

                            adapter.Fill(dt);

                            gvRecentStudents.DataSource = dt;
                            gvRecentStudents.DataBind();
                        }
                    }
                }
            }
            catch (Exception)
            {
                gvRecentStudents.EmptyDataText =
                    "Unable to load recent student records.";
            }
        }
    }
}