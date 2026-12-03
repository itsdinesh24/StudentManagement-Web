using System;
using System.Data.SqlClient;
using StudentManagementWeb.Helpers;

namespace StudentManagementWeb.Courses
{
    public partial class AddCourse : AuthenticatedPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        // SAVE COURSE
        protected void btnSaveCourse_Click(object sender, EventArgs e)
        {
            string courseName = txtCourseName.Text.Trim();
            string duration = txtDuration.Text.Trim();

            // VALIDATION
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
                        WHERE CourseName = @CourseName";

                    using (SqlCommand checkCommand =
                        new SqlCommand(checkQuery, connection))
                    {
                        checkCommand.Parameters.AddWithValue(
                            "@CourseName", courseName);

                        int count = Convert.ToInt32(
                            checkCommand.ExecuteScalar());

                        if (count > 0)
                        {
                            ShowMessage("This course already exists.");
                            return;
                        }
                    }

                    // INSERT COURSE
                    string insertQuery = @"
                        INSERT INTO Courses
                        (CourseName, Duration)
                        VALUES
                        (@CourseName, @Duration)";

                    using (SqlCommand command =
                        new SqlCommand(insertQuery, connection))
                    {
                        command.Parameters.AddWithValue(
                            "@CourseName", courseName);

                        command.Parameters.AddWithValue(
                            "@Duration", duration);

                        int result = command.ExecuteNonQuery();

                        if (result > 0)
                        {
                            Response.Redirect("ManageCourses.aspx");
                        }
                        else
                        {
                            ShowMessage("Course was not added.");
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