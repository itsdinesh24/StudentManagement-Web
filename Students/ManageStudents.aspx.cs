using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
using StudentManagementWeb.Helpers;

namespace StudentManagementWeb.Students
{
    public partial class ManageStudents : AuthenticatedPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadStudents("");
            }
        }

        // LOAD STUDENTS
        private void LoadStudents(string searchText)
        {
            try
            {
                using (SqlConnection connection = DBConnection.GetConnection())
                {
                    connection.Open();

                    string query = @"
                        SELECT
                            s.StudentID,
                            s.StudentCode,
                            s.StudentName,
                            s.Email,
                            s.Phone,
                            d.DepartmentName,
                            c.CourseName
                        FROM Students s

                        INNER JOIN Departments d
                            ON s.DepartmentID = d.DepartmentID

                        INNER JOIN Courses c
                            ON s.CourseID = c.CourseID

                        WHERE
                            s.StudentCode LIKE @Search
                            OR s.StudentName LIKE @Search
                            OR s.Email LIKE @Search
                            OR s.Phone LIKE @Search
                            OR d.DepartmentName LIKE @Search
                            OR c.CourseName LIKE @Search

                        ORDER BY s.StudentID DESC";

                    using (SqlCommand command =
                        new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue(
                            "@Search", "%" + searchText + "%");

                        using (SqlDataAdapter adapter =
                            new SqlDataAdapter(command))
                        {
                            DataTable dt = new DataTable();

                            adapter.Fill(dt);

                            gvStudents.DataSource = dt;

                            gvStudents.DataBind();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                string message =
                    System.Web.HttpUtility.JavaScriptStringEncode(ex.Message);

                ClientScript.RegisterStartupScript(
                    this.GetType(),
                    "error",
                    "alert('Error: " + message + "');",
                    true);
            }
        }

        // SEARCH BUTTON
        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string searchText = txtSearch.Text.Trim();

            LoadStudents(searchText);
        }

        // CLEAR SEARCH BUTTON
        protected void btnClearSearch_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";

            LoadStudents("");
        }

        // ADD STUDENT BUTTON
        protected void btnAddStudent_Click(object sender, EventArgs e)
        {
            Response.Redirect("AddStudent.aspx");
        }

        // EDIT STUDENT BUTTON
        protected void gvStudents_RowCommand(
    object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "EditStudent")
            {
                string studentID = e.CommandArgument.ToString();

                Response.Redirect(
                    "EditStudent.aspx?StudentID=" + studentID);
            }
            else if (e.CommandName == "DeleteStudent")
            {
                string studentID = e.CommandArgument.ToString();

                Response.Redirect(
                    "DeleteStudent.aspx?StudentID=" + studentID);
            }
        }
    }
}