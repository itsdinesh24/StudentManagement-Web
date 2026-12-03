using System;
using System.Data;
using System.Data.SqlClient;
using System.Net.Mail;
using System.Text.RegularExpressions;
using StudentManagementWeb.Helpers;

namespace StudentManagementWeb.Students
{
    public partial class EditStudent : AuthenticatedPage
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

                LoadDepartments();
                LoadCourses();
                LoadStudentDetails(id);
            }
        }

        // LOAD DEPARTMENTS
        private void LoadDepartments()
        {
            using (SqlConnection connection = DBConnection.GetConnection())
            {
                connection.Open();

                string query = "SELECT DepartmentID, DepartmentName FROM Departments ORDER BY DepartmentName";

                using (SqlDataAdapter adapter = new SqlDataAdapter(query, connection))
                {
                    DataTable dt = new DataTable();
                    adapter.Fill(dt);

                    ddlDepartment.DataSource = dt;
                    ddlDepartment.DataTextField = "DepartmentName";
                    ddlDepartment.DataValueField = "DepartmentID";
                    ddlDepartment.DataBind();
                }
            }
        }

        // LOAD COURSES
        private void LoadCourses()
        {
            using (SqlConnection connection = DBConnection.GetConnection())
            {
                connection.Open();

                string query = "SELECT CourseID, CourseName FROM Courses ORDER BY CourseName";

                using (SqlDataAdapter adapter = new SqlDataAdapter(query, connection))
                {
                    DataTable dt = new DataTable();
                    adapter.Fill(dt);

                    ddlCourse.DataSource = dt;
                    ddlCourse.DataTextField = "CourseName";
                    ddlCourse.DataValueField = "CourseID";
                    ddlCourse.DataBind();
                }
            }
        }

        // LOAD STUDENT DETAILS
        private void LoadStudentDetails(int studentID)
        {
            using (SqlConnection connection = DBConnection.GetConnection())
            {
                connection.Open();

                string query = "SELECT * FROM Students WHERE StudentID = @StudentID";

                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    command.Parameters.Add("@StudentID", SqlDbType.Int).Value = studentID;

                    using (SqlDataReader reader = command.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            txtStudentCode.Text = reader["StudentCode"].ToString();

                            txtStudentName.Text = reader["StudentName"].ToString();

                            txtDOB.Text = Convert.ToDateTime(
                                reader["DateOfBirth"]).ToString("yyyy-MM-dd");

                            ddlGender.SelectedValue = reader["Gender"].ToString();

                            txtEmail.Text = reader["Email"].ToString();

                            txtPhone.Text = reader["Phone"].ToString();

                            ddlDepartment.SelectedValue =
                                reader["DepartmentID"].ToString();

                            ddlCourse.SelectedValue =
                                reader["CourseID"].ToString();
                        }
                        else
                        {
                            Response.Redirect("ManageStudents.aspx");
                        }
                    }
                }
            }
        }

        // UPDATE STUDENT
        protected void btnUpdateStudent_Click(object sender, EventArgs e)
        {
            string studentIDText = Request.QueryString["StudentID"];

            int studentID;

            if (!int.TryParse(studentIDText, out studentID))
            {
                ShowMessage("Invalid student ID.");
                return;
            }

            string studentName = txtStudentName.Text.Trim();
            string dobText = txtDOB.Text.Trim();
            string gender = ddlGender.SelectedValue;
            string email = txtEmail.Text.Trim();
            string phone = txtPhone.Text.Trim();

            // REQUIRED FIELD VALIDATION

            if (studentName == "" || dobText == "" ||
                gender == "" || email == "" || phone == "" ||
                ddlDepartment.SelectedValue == "" ||
                ddlCourse.SelectedValue == "")
            {
                ShowMessage("Please fill all student details.");
                return;
            }

            // DATE VALIDATION

            DateTime dob;

            if (!DateTime.TryParse(dobText, out dob))
            {
                ShowMessage("Please enter a valid date of birth.");
                return;
            }

            if (dob.Date >= DateTime.Today)
            {
                ShowMessage("Date of birth must be before today.");
                return;
            }

            // PHONE VALIDATION

            if (!Regex.IsMatch(phone, @"^\d{10}$"))
            {
                ShowMessage("Phone number must contain exactly 10 digits.");
                return;
            }

            // EMAIL VALIDATION

            try
            {
                MailAddress emailAddress = new MailAddress(email);

                if (emailAddress.Address != email)
                {
                    ShowMessage("Please enter a valid email address.");
                    return;
                }
            }
            catch
            {
                ShowMessage("Please enter a valid email address.");
                return;
            }

            try
            {
                using (SqlConnection connection = DBConnection.GetConnection())
                {
                    connection.Open();

                    // CHECK DUPLICATE EMAIL AND PHONE

                    string checkQuery = @"
                        SELECT COUNT(*)
                        FROM Students
                        WHERE (Email = @Email OR Phone = @Phone)
                        AND StudentID <> @StudentID";

                    using (SqlCommand checkCommand =
                        new SqlCommand(checkQuery, connection))
                    {
                        checkCommand.Parameters.AddWithValue("@Email", email);
                        checkCommand.Parameters.AddWithValue("@Phone", phone);
                        checkCommand.Parameters.AddWithValue("@StudentID", studentID);

                        int existingCount = Convert.ToInt32(
                            checkCommand.ExecuteScalar());

                        if (existingCount > 0)
                        {
                            ShowMessage("Email or phone number already exists.");
                            return;
                        }
                    }

                    // UPDATE STUDENT RECORD

                    string updateQuery = @"
                        UPDATE Students
                        SET
                            StudentName = @StudentName,
                            DateOfBirth = @DOB,
                            Gender = @Gender,
                            Email = @Email,
                            Phone = @Phone,
                            DepartmentID = @DepartmentID,
                            CourseID = @CourseID
                        WHERE StudentID = @StudentID";

                    using (SqlCommand command =
                        new SqlCommand(updateQuery, connection))
                    {
                        command.Parameters.AddWithValue("@StudentName", studentName);
                        command.Parameters.AddWithValue("@DOB", dob);
                        command.Parameters.AddWithValue("@Gender", gender);
                        command.Parameters.AddWithValue("@Email", email);
                        command.Parameters.AddWithValue("@Phone", phone);

                        command.Parameters.AddWithValue(
                            "@DepartmentID",
                            Convert.ToInt32(ddlDepartment.SelectedValue));

                        command.Parameters.AddWithValue(
                            "@CourseID",
                            Convert.ToInt32(ddlCourse.SelectedValue));

                        command.Parameters.AddWithValue("@StudentID", studentID);

                        int result = command.ExecuteNonQuery();

                        if (result > 0)
                        {
                            Response.Redirect("ManageStudents.aspx");
                        }
                        else
                        {
                            ShowMessage("Student record was not updated.");
                        }
                    }
                }
            }
            catch (SqlException ex)
            {
                if (ex.Number == 2601 || ex.Number == 2627)
                {
                    ShowMessage("Email or phone number already exists.");
                }
                else
                {
                    ShowMessage("Database Error: " + ex.Message);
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
            txtStudentName.Text = "";
            txtDOB.Text = "";
            txtEmail.Text = "";
            txtPhone.Text = "";

            ddlGender.SelectedIndex = 0;
            ddlDepartment.SelectedIndex = 0;
            ddlCourse.SelectedIndex = 0;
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