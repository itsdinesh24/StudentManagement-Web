using System;
using System.Data.SqlClient;
using StudentManagementWeb.Helpers;

namespace StudentManagementWeb.Courses
{
    public partial class DeleteCourse : AuthenticatedPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCourseDetails();
            }
        }

        // LOAD COURSE DETAILS
        private void LoadCourseDetails()
        {
            if (!int.TryParse(Request.QueryString["CourseID"], out int courseID))
            {
                Response.Redirect("ManageCourses.aspx");
                return;
            }

            try
            {
                using (SqlConnection connection = DBConnection.GetConnection())
                {
                    connection.Open();

                    string query = @"
                        SELECT CourseID, CourseName, Duration
                        FROM Courses
                        WHERE CourseID = @CourseID";

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue("@CourseID", courseID);

                        using (SqlDataReader reader = command.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                lblCourseID.Text = reader["CourseID"].ToString();
                                lblCourseName.Text = reader["CourseName"].ToString();
                                lblDuration.Text = reader["Duration"].ToString();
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
                ShowMessage("Error loading course: " + ex.Message);
            }
        }

        // CONFIRM DELETE
        protected void btnConfirmDelete_Click(object sender, EventArgs e)
        {
            if (!int.TryParse(Request.QueryString["CourseID"], out int courseID))
            {
                Response.Redirect("ManageCourses.aspx");
                return;
            }

            try
            {
                using (SqlConnection connection = DBConnection.GetConnection())
                {
                    connection.Open();

                    string query = "DELETE FROM Courses WHERE CourseID = @CourseID";

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue("@CourseID", courseID);

                        int rowsAffected = command.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            Response.Redirect("ManageCourses.aspx");
                        }
                        else
                        {
                            ShowMessage("Course not found.");
                        }
                    }
                }
            }
            catch (SqlException ex)
            {
                if (ex.Number == 547)
                {
                    ShowMessage(
                        "This course cannot be deleted because students are enrolled in it. " +
                        "Please reassign those students to another course first.");
                }
                else
                {
                    ShowMessage("Database error: " + ex.Message);
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message);
            }
        }

        // CANCEL DELETE
        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("ManageCourses.aspx");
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