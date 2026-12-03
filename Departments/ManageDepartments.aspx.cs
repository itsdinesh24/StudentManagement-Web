using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
using StudentManagementWeb.Helpers;

namespace StudentManagementWeb.Departments
{
    public partial class ManageDepartments : AuthenticatedPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDepartments("");
            }
        }

        // LOAD DEPARTMENTS
        private void LoadDepartments(string searchText)
        {
            try
            {
                using (SqlConnection connection = DBConnection.GetConnection())
                {
                    connection.Open();

                    string query = @"
                        SELECT DepartmentID, DepartmentName
                        FROM Departments
                        WHERE DepartmentName LIKE @Search
                        ORDER BY DepartmentID DESC";

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue(
                            "@Search", "%" + searchText + "%");

                        using (SqlDataAdapter adapter =
                            new SqlDataAdapter(command))
                        {
                            DataTable dt = new DataTable();

                            adapter.Fill(dt);

                            gvDepartments.DataSource = dt;
                            gvDepartments.DataBind();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Error loading departments: " + ex.Message);
            }
        }

        // SEARCH DEPARTMENTS
        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadDepartments(txtSearch.Text.Trim());
        }

        // CLEAR SEARCH
        protected void btnClearSearch_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            LoadDepartments("");
        }

        // ADD DEPARTMENT
        protected void btnAddDepartment_Click(object sender, EventArgs e)
        {
            Response.Redirect("AddDepartment.aspx");
        }

        // EDIT DEPARTMENT
        // EDIT AND DELETE DEPARTMENT
        protected void gvDepartments_RowCommand(
            object sender, GridViewCommandEventArgs e)
        {
            string departmentID = e.CommandArgument.ToString();

            if (e.CommandName == "EditDepartment")
            {
                Response.Redirect(
                    "EditDepartment.aspx?DepartmentID=" + departmentID);
            }
            else if (e.CommandName == "DeleteDepartment")
            {
                Response.Redirect(
                    "DeleteDepartment.aspx?DepartmentID=" + departmentID);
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