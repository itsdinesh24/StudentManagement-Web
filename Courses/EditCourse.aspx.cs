using System;
using System.Data;
using System.Data.SqlClient;
using StudentManagementWeb.Helpers;

namespace StudentManagementWeb.Courses
{
    public partial class EditCourse : AuthenticatedPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string courseID = Request.QueryString["CourseID"];

                int id;

                if (!int.TryParse(courseID, out id))
                {
                    Response.Redirect("ManageCourses.aspx");
                    return;
                }

                LoadCourseDetails(id);
            }
        }

        // LOAD COURSE DETAILS
        private void LoadCourseDetails(int courseID)
        {
            try
            {
                using (SqlConnection connection = DBConnection.GetConnection())
                {
                    connection.Open();

                    string query = @"
                        SELECT CourseID, CourseName, Duration
                        FROM Courses
                        WHERE CourseID = @CourseID";

                    using (SqlCommand command =
                        new SqlCommand(query, connection))
                    {
                        command.Parameters.Add("@CourseID", SqlDbType.Int).Value =
                            courseID;

                        using (SqlDataReader reader = command.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                txtCourseID.Text = reader["CourseID"].ToString();
                                txtCourseName.Text = reader["CourseName"].ToString();
                                txtDuration.Text = reader["Duration"].ToString();
                            }
                            else
                            {
                                Response.Redirect("ManageCourses.aspx");
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message);
            }
        }

        // UPDATE COURSE
        protected void btnUpdateCourse_Click(object sender, EventArgs e)
        {
            int courseID;

            if (!int.TryParse(Request.QueryString["CourseID"], out courseID))
            {
                ShowMessage("Invalid course ID.");
                return;
            }

            string courseName = txtCourseName.Text.Trim();
            string duration = txtDuration.Text.Trim();

            if (courseName == "" || duration == "")
            {
                ShowMessage("Please enter all course details.");
                return;
            }

            try
            {
                using (SqlConnection connection = DBConnection.GetConnection())
                {
                    connection.Open();

                    // CHECK DUPLICATE COURSE
                    string checkQuery = @"
                        SELECT COUNT(*)
                        FROM Courses
                        WHERE CourseName = @CourseName
                        AND CourseID <> @CourseID";

                    using (SqlCommand checkCommand =
                        new SqlCommand(checkQuery, connection))
                    {
                        checkCommand.Parameters.AddWithValue(
                            "@CourseName", courseName);

                        checkCommand.Parameters.AddWithValue(
                            "@CourseID", courseID);

                        int count = Convert.ToInt32(
                            checkCommand.ExecuteScalar());

                        if (count > 0)
                        {
                            ShowMessage("This course already exists.");
                            return;
                        }
                    }

                    // UPDATE COURSE
                    string updateQuery = @"
                        UPDATE Courses
                        SET
                            CourseName = @CourseName,
                            Duration = @Duration
                        WHERE CourseID = @CourseID";

                    using (SqlCommand command =
                        new SqlCommand(updateQuery, connection))
                    {
                        command.Parameters.AddWithValue(
                            "@CourseName", courseName);

                        command.Parameters.AddWithValue(
                            "@Duration", duration);

                        command.Parameters.AddWithValue(
                            "@CourseID", courseID);

                        int result = command.ExecuteNonQuery();

                        if (result > 0)
                        {
                            Response.Redirect("ManageCourses.aspx");
                        }
                        else
                        {
                            ShowMessage("Course was not updated.");
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message);
            }
        }

        // CLEAR FORM
        protected void btnClear_Click(object sender, EventArgs e)
        {
            txtCourseName.Text = "";
            txtDuration.Text = "";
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