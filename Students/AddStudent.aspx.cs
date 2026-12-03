using System;
using System.Data;
using System.Data.SqlClient;
using System.Net.Mail;
using System.Text.RegularExpressions;
using System.Web.UI.WebControls;
using StudentManagementWeb.Helpers;

namespace StudentManagementWeb.Students
{
    public partial class AddStudent : AuthenticatedPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDepartments();
                LoadCourses();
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

                    ddlDepartment.Items.Insert(
                        0, new ListItem("Select Department", ""));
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

                    ddlCourse.Items.Insert(
                        0, new ListItem("Select Course", ""));
                }
            }
        }

        // SAVE STUDENT
        protected void btnSaveStudent_Click(object sender, EventArgs e)
        {
            string studentName = txtStudentName.Text.Trim();
            string dobText = txtDOB.Text.Trim();
            string gender = ddlGender.SelectedValue;
            string email = txtEmail.Text.Trim();
            string phone = txtPhone.Text.Trim();

            // VALIDATION

            if (studentName == "" || dobText == "" ||
                gender == "" || email == "" || phone == "" ||
                ddlDepartment.SelectedValue == "" ||
                ddlCourse.SelectedValue == "")
            {
                ShowMessage("Please fill all student details.");
                return;
            }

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

            if (!Regex.IsMatch(phone, @"^\d{10}$"))
            {
                ShowMessage("Phone number must contain exactly 10 digits.");
                return;
            }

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
                        WHERE Email = @Email OR Phone = @Phone";

                    using (SqlCommand checkCommand =
                        new SqlCommand(checkQuery, connection))
                    {
                        checkCommand.Parameters.AddWithValue("@Email", email);
                        checkCommand.Parameters.AddWithValue("@Phone", phone);

                        int existingCount = Convert.ToInt32(
                            checkCommand.ExecuteScalar());

                        if (existingCount > 0)
                        {
                            ShowMessage("Email or phone number already exists.");
                            return;
                        }
                    }

                    // INSERT STUDENT AND GENERATE STUDENT CODE

                    using (SqlTransaction transaction =
                        connection.BeginTransaction())
                    {
                        try
                        {
                            string temporaryCode =
                               "T" + Guid.NewGuid().ToString("N").Substring(0, 19);

                            string insertQuery = @"
                                INSERT INTO Students
                                (
                                    StudentCode,
                                    StudentName,
                                    DateOfBirth,
                                    Gender,
                                    Email,
                                    Phone,
                                    DepartmentID,
                                    CourseID
                                )
                                VALUES
                                (
                                    @StudentCode,
                                    @StudentName,
                                    @DOB,
                                    @Gender,
                                    @Email,
                                    @Phone,
                                    @DepartmentID,
                                    @CourseID
                                );

                                SELECT CAST(SCOPE_IDENTITY() AS INT);";

                            int studentID;

                            using (SqlCommand command =
                                new SqlCommand(insertQuery, connection, transaction))
                            {
                                command.Parameters.AddWithValue(
                                    "@StudentCode", temporaryCode);

                                command.Parameters.AddWithValue(
                                    "@StudentName", studentName);

                                command.Parameters.AddWithValue(
                                    "@DOB", dob);

                                command.Parameters.AddWithValue(
                                    "@Gender", gender);

                                command.Parameters.AddWithValue(
                                    "@Email", email);

                                command.Parameters.AddWithValue(
                                    "@Phone", phone);

                                command.Parameters.AddWithValue(
                                    "@DepartmentID",
                                    Convert.ToInt32(ddlDepartment.SelectedValue));

                                command.Parameters.AddWithValue(
                                    "@CourseID",
                                    Convert.ToInt32(ddlCourse.SelectedValue));

                                studentID = Convert.ToInt32(
                                    command.ExecuteScalar());
                            }

                            // GENERATE STUDENT CODE

                            string studentCode =
                                "STU" + studentID.ToString("D3");

                            string updateQuery = @"
                                UPDATE Students
                                SET StudentCode = @StudentCode
                                WHERE StudentID = @StudentID";

                            using (SqlCommand updateCommand =
                                new SqlCommand(updateQuery, connection, transaction))
                            {
                                updateCommand.Parameters.AddWithValue(
                                    "@StudentCode", studentCode);

                                updateCommand.Parameters.AddWithValue(
                                    "@StudentID", studentID);

                                updateCommand.ExecuteNonQuery();
                            }

                            transaction.Commit();

                            Response.Redirect("ManageStudents.aspx", false);
                            Context.ApplicationInstance.CompleteRequest();
                        }
                        catch
                        {
                            transaction.Rollback();
                            throw;
                        }
                    }
                }
            }
            catch (SqlException ex)
            {
                if (ex.Number == 2601 || ex.Number == 2627)
                {
                    ShowMessage("Email, phone or student ID already exists.");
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

            txtStudentCode.Text = "Generated automatically";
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