using System;
using System.Data.SqlClient;
using StudentManagementWeb.Helpers;

namespace StudentManagementWeb.Account
{
    public partial class Login : System.Web.UI.Page
    {
        protected void btnLogin_Click_New(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text.Trim();

            if (string.IsNullOrEmpty(username) ||
                string.IsNullOrEmpty(password))
            {
                Response.Write("<script>alert('Please enter username and password');</script>");
                return;
            }

            try
            {
                using (SqlConnection connection = DBConnection.GetConnection())
                {
                    connection.Open();

                    string query = @"SELECT Password
                                     FROM Users
                                     WHERE Username = @Username";

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue("@Username", username);

                        object result = command.ExecuteScalar();

                        if (result == null || result == DBNull.Value)
                        {
                            Response.Write("<script>alert('Invalid username or password');</script>");
                            return;
                        }

                        string storedPassword = result.ToString();

                        bool isValidPassword = false;

                        string[] passwordParts = storedPassword.Split('.');

                        if (passwordParts.Length == 3)
                        {
                            isValidPassword = PasswordHelper.VerifyPassword(
                                password, storedPassword);
                        }
                        else if (storedPassword == password)
                        {
                            isValidPassword = true;

                            string hashedPassword =
                                PasswordHelper.HashPassword(password);

                            string updateQuery = @"
                                UPDATE Users
                                SET Password = @Password
                                WHERE Username = @Username";

                            using (SqlCommand updateCommand =
                                new SqlCommand(updateQuery, connection))
                            {
                                updateCommand.Parameters.AddWithValue(
                                    "@Password", hashedPassword);

                                updateCommand.Parameters.AddWithValue(
                                    "@Username", username);

                                updateCommand.ExecuteNonQuery();
                            }
                        }

                        if (isValidPassword)
                        {
                            Session["Username"] = username;

                            Response.Redirect("~/Dashboard.aspx", false);

                            Context.ApplicationInstance.CompleteRequest();
                        }
                        else
                        {
                            Response.Write("<script>alert('Invalid username or password');</script>");
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Login Error: " +
                    ex.Message.Replace("'", "") + "');</script>");
            }
        }
    }
}