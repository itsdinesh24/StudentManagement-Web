using System;
using System.Data.SqlClient;
using StudentManagementWeb.Helpers;

namespace StudentManagementWeb.Departments
{
    public partial class AddDepartment : AuthenticatedPage
    {
        protected void btnSaveDepartment_Click(object sender, EventArgs e)
        {
            string departmentName = txtDepartmentName.Text.Trim();

            // VALIDATION
            if (string.IsNullOrWhiteSpace(departmentName))
            {
                ShowMessage("Please enter department name.");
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
                        WHERE DepartmentName = @DepartmentName";

                    using (SqlCommand checkCommand =
                        new SqlCommand(checkQuery, connection))
                    {
                        checkCommand.Parameters.AddWithValue(
                            "@DepartmentName", departmentName);

                        int count = Convert.ToInt32(
                            checkCommand.ExecuteScalar());

                        if (count > 0)
                        {
                            ShowMessage("Department already exists.");
                            return;
                        }
                    }

                    // INSERT DEPARTMENT
                    string insertQuery = @"
                        INSERT INTO Departments (DepartmentName)
                        VALUES (@DepartmentName)";

                    using (SqlCommand command =
                        new SqlCommand(insertQuery, connection))
                    {
                        command.Parameters.AddWithValue(
                            "@DepartmentName", departmentName);

                        command.ExecuteNonQuery();
                    }
                }

                ShowMessage("Department added successfully!");

                Response.AddHeader(
                    "REFRESH",
                    "1;URL=ManageDepartments.aspx");
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message);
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