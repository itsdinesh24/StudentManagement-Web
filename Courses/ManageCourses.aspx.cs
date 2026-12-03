using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
using StudentManagementWeb.Helpers;

namespace StudentManagementWeb.Courses
{
    public partial class ManageCourses : AuthenticatedPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCourses("");
            }
        }

        // LOAD COURSES
        private void LoadCourses(string searchText)
        {
            try
            {
                using (SqlConnection connection = DBConnection.GetConnection())
                {
                    connection.Open();

                    string query = @"
                        SELECT CourseID, CourseName, Duration
                        FROM Courses
                        WHERE CourseName LIKE @Search
                            OR Duration LIKE @Search
                        ORDER BY CourseID DESC";

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue(
                            "@Search", "%" + searchText + "%");

                        using (SqlDataAdapter adapter =
                            new SqlDataAdapter(command))
                        {
                            DataTable dt = new DataTable();

                            adapter.Fill(dt);

                            gvCourses.DataSource = dt;
                            gvCourses.DataBind();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message);
            }
        }

        // SEARCH COURSES
        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadCourses(txtSearch.Text.Trim());
        }

        // CLEAR SEARCH
        protected void btnClearSearch_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            LoadCourses("");
        }

        // ADD COURSE
        protected void btnAddCourse_Click(object sender, EventArgs e)
        {
            Response.Redirect("AddCourse.aspx");
        }

        // EDIT COURSE
        protected void gvCourses_RowCommand(
    object sender, GridViewCommandEventArgs e)
        {
            string courseID = e.CommandArgument.ToString();

            if (e.CommandName == "EditCourse")
            {
                Response.Redirect("EditCourse.aspx?CourseID=" + courseID);
            }
            else if (e.CommandName == "DeleteCourse")
            {
                Response.Redirect("DeleteCourse.aspx?CourseID=" + courseID);
            }
        }

        // DISPLAY MESSAGE
        private void ShowMessage(string message)
        {
            string safeMessage =
                System.Web.HttpUtility.JavaScriptStringEncode(message);

            ClientScript.RegisterStartupScript(
                this.GetType(),
                "alert",
                "alert('" + safeMessage + "');",
                true);
        }
    }
}