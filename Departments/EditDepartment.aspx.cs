using System;
using System.Data.SqlClient;
using StudentManagementWeb.Helpers;

namespace StudentManagementWeb.Departments
{
    public partial class EditDepartment : AuthenticatedPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["DepartmentID"] != null)
                {
                    txtDepartmentID.Text =
                        Request.QueryString["DepartmentID"];

                    LoadDepartment();
                }
                else
                {
                    Response.Redirect("ManageDepartments.aspx");
                }
            }
        }

        // LOAD DEPARTMENT DETAILS
        private void LoadDepartment()
        {
            try
            {
                using (SqlConnection connection = DBConnection.GetConnection())
                {
                    connection.Open();

                    string query = @"
                        SELECT DepartmentName
                        FROM Departments
                        WHERE DepartmentID = @DepartmentID";

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue(
                            "@DepartmentID", txtDepartmentID.Text);

                        object result = command.ExecuteScalar();

                        if (result != null)
                        {
                            txtDepartmentName.Text = result.ToString();
                        }
                        else
                        {
                            ShowMessage("Department not found.");

                            Response.Redirect("ManageDepartments.aspx");
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading department: " + ex.Message);
            }
        }

        // UPDATE DEPARTMENT
        protected void btnUpdateDepartment_Click(object sender, EventArgs e)
        {
            string departmentName = txtDepartmentName.Text.Trim();

            if (string.IsNullOrWhiteSpace(departmentName))
            {
                ShowMessage("Please enter department name.");
                return;
            }

            int departmentID;

            if (!int.TryParse(txtDepartmentID.Text, out departmentID))
            {
                ShowMessage("Invalid department ID.");
                return;
            }

            try
            {
                using (SqlConnection connection = DBConnection.GetConnection())
                {
                    connection.Open();

                    // CHECK DUPLICATE DEPARTMENT
                    string checkQuery = @"
                        SELECT COUNT(*)
                        FROM Departments
                        WHERE DepartmentName = @DepartmentName
                        AND DepartmentID <> @DepartmentID";

                    using (SqlCommand checkCommand =
                        new SqlCommand(checkQuery, connection))
                    {
                        checkCommand.Parameters.AddWithValue(
                            "@DepartmentName", departmentName);

                        checkCommand.Parameters.AddWithValue(
                            "@DepartmentID", departmentID);

                        int count = Convert.ToInt32(
                            checkCommand.ExecuteScalar());

                        if (count > 0)
                        {
                            ShowMessage("Department name already exists.");
                            return;
                        }
                    }

                    // UPDATE DEPARTMENT
                    string updateQuery = @"
                        UPDATE Departments
                        SET DepartmentName = @DepartmentName
                        WHERE DepartmentID = @DepartmentID";

                    using (SqlCommand command =
                        new SqlCommand(updateQuery, connection))
                    {
                        command.Parameters.AddWithValue(
                            "@DepartmentName", departmentName);

                        command.Parameters.AddWithValue(
                            "@DepartmentID", departmentID);

                        int rows = command.ExecuteNonQuery();

                        if (rows > 0)
                        {
                            ShowMessage("Department updated successfully!");

                            Response.AddHeader(
                                "REFRESH",
                                "1;URL=ManageDepartments.aspx");
                        }
                        else
                        {
                            ShowMessage("Department not found.");
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error updating department: " + ex.Message);
            }
        }

        // CLEAR BUTTON
        protected void btnClear_Click(object sender, EventArgs e)
        {
            txtDepartmentName.Text = "";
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