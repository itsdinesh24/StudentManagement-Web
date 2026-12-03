using System;
using System.Data;
using System.Data.SqlClient;
using StudentManagementWeb.Helpers;

namespace StudentManagementWeb.Students
{
    public partial class DeleteStudent : AuthenticatedPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string studentID = Request.QueryString["StudentID"];

                int id;

                if (!int.TryParse(studentID, out id))
                {
                    Response.Redirect("ManageStudents.aspx");
                    return;
                }

                LoadStudentDetails(id);
            }
        }

        // LOAD STUDENT DETAILS
        private void LoadStudentDetails(int studentID)
        {
            try
            {
                using (SqlConnection connection = DBConnection.GetConnection())
                {
                    connection.Open();

                    string query = @"
                        SELECT
                            StudentCode,
                            StudentName,
                            DateOfBirth,
                            Gender,
                            Email,
                            Phone
                        FROM Students
                        WHERE StudentID = @StudentID";

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.Add("@StudentID", SqlDbType.Int).Value =
                            studentID;

                        using (SqlDataReader reader = command.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                lblStudentCode.Text = reader["StudentCode"].ToString();

                                lblStudentName.Text = reader["StudentName"].ToString();

                                lblDOB.Text = Convert.ToDateTime(
                                    reader["DateOfBirth"]).ToString("dd-MM-yyyy");

                                lblGender.Text = reader["Gender"].ToString();

                                lblEmail.Text = reader["Email"].ToString();

                                lblPhone.Text = reader["Phone"].ToString();
                            }
                            else
                            {
                                Response.Redirect("ManageStudents.aspx");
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

        // CONFIRM DELETE BUTTON
        protected void btnConfirmDelete_Click(object sender, EventArgs e)
        {
            string studentIDText = Request.QueryString["StudentID"];

            int studentID;

            if (!int.TryParse(studentIDText, out studentID))
            {
                Response.Redirect("ManageStudents.aspx");
                return;
            }

            try
            {
                using (SqlConnection connection = DBConnection.GetConnection())
                {
                    connection.Open();

                    string query = @"
                        DELETE FROM Students
                        WHERE StudentID = @StudentID";

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.Add("@StudentID", SqlDbType.Int).Value =
                            studentID;

                        int result = command.ExecuteNonQuery();

                        if (result > 0)
                        {
                            Response.Redirect("ManageStudents.aspx");
                        }
                        else
                        {
                            ShowMessage("Student record not found.");
                        }
                    }
                }
            }
            catch (SqlException ex)
            {
                ShowMessage("Database Error: " + ex.Message);
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message);
            }
        }

        // CANCEL BUTTON
        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("ManageStudents.aspx");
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