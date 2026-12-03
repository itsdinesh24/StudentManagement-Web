<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="EditStudent.aspx.cs"
    Inherits="StudentManagementWeb.Students.EditStudent" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Update Student</title>

    <style>
        * {
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            margin: 0;
            padding: 30px;
            background: #F5F7F6;
            color: #263238;
        }

        .form-container {
            max-width: 750px;
            margin: 20px auto;
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
        }

        .header {
            background: #059669;
            color: white;
            padding: 25px 30px;
        }

        .header h2 {
            margin: 0 0 8px;
        }

        .header p {
            margin: 0;
            opacity: 0.9;
        }

        .form-body {
            padding: 30px;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
        }

        .form-group label {
            font-weight: bold;
            margin-bottom: 8px;
        }

        .form-control {
            padding: 12px;
            border: 1px solid #D5DDDA;
            border-radius: 6px;
            font-size: 14px;
            width: 100%;
        }

        .form-control:focus {
            outline: none;
            border-color: #059669;
        }

        .buttons {
            grid-column: 1 / 3;
            display: flex;
            gap: 12px;
            margin-top: 10px;
        }

        .update-btn {
            background: #059669;
            color: white;
            border: none;
            padding: 12px 25px;
            border-radius: 6px;
            cursor: pointer;
            font-weight: bold;
        }

        .clear-btn {
            background: #E5E7EB;
            color: #263238;
            border: none;
            padding: 12px 25px;
            border-radius: 6px;
            cursor: pointer;
            font-weight: bold;
        }

        .back-link {
            display: inline-block;
            margin: 0 30px 25px;
            color: #059669;
            text-decoration: none;
            font-weight: bold;
        }

        @media(max-width: 600px) {
            .form-body {
                grid-template-columns: 1fr;
            }

            .buttons {
                grid-column: 1;
            }
        }
    </style>
</head>

<body>

    <form id="form1" runat="server">

        <div class="form-container">

            <div class="header">
                <h2>UPDATE STUDENT</h2>
                <p>Modify the student's information below.</p>
            </div>

            <div class="form-body">

                <div class="form-group">
                    <label>Student ID</label>
                    <asp:TextBox ID="txtStudentCode"
                        runat="server"
                        CssClass="form-control"
                        ReadOnly="true">
                    </asp:TextBox>
                </div>

                <div class="form-group">
                    <label>Student Name</label>
                    <asp:TextBox ID="txtStudentName"
                        runat="server"
                        CssClass="form-control">
                    </asp:TextBox>
                </div>

                <div class="form-group">
                    <label>Date of Birth</label>
                    <asp:TextBox ID="txtDOB"
                        runat="server"
                        TextMode="Date"
                        CssClass="form-control">
                    </asp:TextBox>
                </div>

                <div class="form-group">
                    <label>Gender</label>
                    <asp:DropDownList ID="ddlGender"
                        runat="server"
                        CssClass="form-control">

                        <asp:ListItem Text="Select Gender" Value="" />
                        <asp:ListItem Text="Male" Value="Male" />
                        <asp:ListItem Text="Female" Value="Female" />
                        <asp:ListItem Text="Other" Value="Other" />

                    </asp:DropDownList>
                </div>

                <div class="form-group">
                    <label>Email</label>
                    <asp:TextBox ID="txtEmail"
                        runat="server"
                        TextMode="Email"
                        CssClass="form-control">
                    </asp:TextBox>
                </div>

                <div class="form-group">
                    <label>Phone</label>
                    <asp:TextBox ID="txtPhone"
                        runat="server"
                        MaxLength="10"
                        CssClass="form-control">
                    </asp:TextBox>
                </div>

                <div class="form-group">
                    <label>Department</label>
                    <asp:DropDownList ID="ddlDepartment"
                        runat="server"
                        CssClass="form-control">
                    </asp:DropDownList>
                </div>

                <div class="form-group">
                    <label>Course</label>
                    <asp:DropDownList ID="ddlCourse"
                        runat="server"
                        CssClass="form-control">
                    </asp:DropDownList>
                </div>

                <div class="buttons">

                    <asp:Button ID="btnUpdateStudent"
                        runat="server"
                        Text="Update Student"
                        CssClass="update-btn"
                        OnClick="btnUpdateStudent_Click" />

                    <asp:Button ID="btnClear"
                        runat="server"
                        Text="Clear"
                        CssClass="clear-btn"
                        CausesValidation="False"
                        OnClick="btnClear_Click" />

                </div>

            </div>

            <a href="ManageStudents.aspx" class="back-link">
                ← Back to Manage Students
            </a>

        </div>

    </form>

</body>
</html>