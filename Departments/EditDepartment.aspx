<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="EditDepartment.aspx.cs"
    Inherits="StudentManagementWeb.Departments.EditDepartment" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Edit Department</title>

    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
        }

        body {
            background: #F5F7F6;
            color: #263238;
        }

        .header {
            background: #172B27;
            color: white;
            padding: 25px 35px;
        }

        .header h2 {
            font-size: 25px;
            margin-bottom: 6px;
        }

        .header p {
            color: #D1E5DC;
            font-size: 14px;
        }

        .container {
            display: flex;
            justify-content: center;
            padding: 50px 20px;
        }

        .form-card {
            background: white;
            width: 100%;
            max-width: 550px;
            padding: 35px;
            border-radius: 12px;
            box-shadow: 0 3px 15px rgba(0,0,0,0.05);
        }

        .form-card h2 {
            color: #172B27;
            margin-bottom: 10px;
        }

        .form-card p {
            color: #64748B;
            margin-bottom: 30px;
            font-size: 14px;
        }

        .form-group {
            margin-bottom: 22px;
        }

        .form-group label {
            display: block;
            margin-bottom: 9px;
            font-weight: 600;
            color: #263238;
        }

        .form-control {
            width: 100%;
            padding: 13px;
            border: 1px solid #D1D5DB;
            border-radius: 6px;
            outline: none;
            font-size: 14px;
        }

        .form-control:focus {
            border-color: #059669;
        }

        .button-section {
            display: flex;
            gap: 12px;
            margin-top: 30px;
        }

        .update-btn {
            background: #059669;
            color: white;
            border: none;
            padding: 13px 25px;
            border-radius: 6px;
            cursor: pointer;
            font-weight: bold;
        }

        .update-btn:hover {
            background: #047857;
        }

        .clear-btn {
            background: #E5E7EB;
            color: #263238;
            border: none;
            padding: 13px 25px;
            border-radius: 6px;
            cursor: pointer;
            font-weight: bold;
        }

        .clear-btn:hover {
            background: #D1D5DB;
        }

        .back-link {
            display: inline-block;
            margin-top: 25px;
            color: #059669;
            text-decoration: none;
            font-weight: bold;
        }

        .back-link:hover {
            text-decoration: underline;
        }

        @media(max-width: 500px) {
            .form-card {
                padding: 22px;
            }

            .button-section {
                flex-direction: column;
            }
        }
    </style>
</head>

<body>

<form id="form1" runat="server">

    <div class="header">
        <h2>EDIT DEPARTMENT</h2>
        <p>Student Management System</p>
    </div>

    <div class="container">

        <div class="form-card">

            <h2>Update Department Details</h2>

            <p>Modify the department information below.</p>

            <div class="form-group">

                <label>Department ID</label>

                <asp:TextBox ID="txtDepartmentID"
                    runat="server"
                    CssClass="form-control"
                    ReadOnly="True">
                </asp:TextBox>

            </div>

            <div class="form-group">

                <label>Department Name</label>

                <asp:TextBox ID="txtDepartmentName"
                    runat="server"
                    CssClass="form-control"
                    placeholder="Enter department name"
                    MaxLength="100">
                </asp:TextBox>

            </div>

            <div class="button-section">

                <asp:Button ID="btnUpdateDepartment"
                    runat="server"
                    Text="Update Department"
                    CssClass="update-btn"
                    OnClick="btnUpdateDepartment_Click" />

                <asp:Button ID="btnClear"
                    runat="server"
                    Text="Clear"
                    CssClass="clear-btn"
                    CausesValidation="False"
                    OnClick="btnClear_Click" />

            </div>

            <a href="ManageDepartments.aspx" class="back-link">
                ← Back to Departments
            </a>

        </div>

    </div>

</form>

</body>
</html>