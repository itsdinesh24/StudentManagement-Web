using System;
using System.Data.SqlClient;
using StudentManagementWeb.Helpers;

namespace StudentManagementWeb.Departments
{
    public partial class DeleteDepartment : AuthenticatedPage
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
                using (SqlConnection connection =
                    DBConnection.GetConnection())
                {
                    connection.Open();

                    string query = @"
                        SELECT DepartmentName
                        FROM Departments
                        WHERE DepartmentID = @DepartmentID";

                    using (SqlCommand command =
                        new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue(
                            "@DepartmentID",
                            txtDepartmentID.Text);

                        object result = command.ExecuteScalar();

                        if (result != null)
                        {
                            txtDepartmentName.Text =
                                result.ToString();
                        }
                        else
                        {
                            ShowMessage("Department not found.");

                            Response.AddHeader(
                                "REFRESH",
                                "1;URL=ManageDepartments.aspx");
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage(
                    "Error loading department: " + ex.Message);
            }
        }

        // CONFIRM DELETE
        protected void btnConfirmDelete_Click(
            object sender, EventArgs e)
        {
            int departmentID;

            if (!int.TryParse(
                txtDepartmentID.Text, out departmentID))
            {
                ShowMessage("Invalid department ID.");
                return;
            }

            try
            {
                using (SqlConnection connection =
                    DBConnection.GetConnection())
                {
                    connection.Open();

                    string query = @"
                        DELETE FROM Departments
                        WHERE DepartmentID = @DepartmentID";

                    using (SqlCommand command =
                        new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue(
                            "@DepartmentID", departmentID);

                        int rows = command.ExecuteNonQuery();

                        if (rows > 0)
                        {
                            string script =
                                "alert('Department deleted successfully!');" +
                                "window.location='ManageDepartments.aspx';";

                            ClientScript.RegisterStartupScript(
                                this.GetType(),
                                "DeleteSuccess",
                                script,
                                true);
                        }
                        else
                        {
                            ShowMessage("Department not found.");
                        }
                    }
                }
            }
            catch (SqlException ex)
            {
                if (ex.Number == 547)
                {
                    ShowMessage(
                        "Cannot delete this department because students are assigned to it. Please reassign those students first.");
                }
                else
                {
                    ShowMessage(
                        "Database error: " + ex.Message);
                }
            }
            catch (Exception ex)
            {
                ShowMessage(
                    "Error deleting department: " + ex.Message);
            }
        }

        // CANCEL BUTTON
        protected void btnCancel_Click(
            object sender, EventArgs e)
        {
            Response.Redirect("ManageDepartments.aspx");
        }

        // DISPLAY MESSAGE
        private void ShowMessage(string message)
        {
            string safeMessage =
                System.Web.HttpUtility.JavaScriptStringEncode(
                    message);

            ClientScript.RegisterStartupScript(
                this.GetType(),
                "alert",
                "alert('" + safeMessage + "');",
                true);
        }
    }
}