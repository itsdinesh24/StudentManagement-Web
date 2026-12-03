<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="AddStudent.aspx.cs"
    Inherits="StudentManagementWeb.Students.AddStudent" %>

<!DOCTYPE html>
<html>
<head runat="server">

    <title>Add Student</title>

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', sans-serif;
        }

        body {
            background: #F5F7F6;
            color: #263238;
        }

        .header {
            background: white;
            padding: 22px 35px;
            border-bottom: 1px solid #E5E7EB;
        }

        .header h1 {
            color: #059669;
            font-size: 26px;
        }

        .header p {
            color: #777;
            margin-top: 5px;
        }

        .container {
            padding: 30px 35px;
            max-width: 1100px;
            margin: auto;
        }

        .form-card {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 3px 12px rgba(0,0,0,0.05);
        }

        .form-card h2 {
            font-size: 21px;
            margin-bottom: 25px;
        }

        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 22px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
        }

        .form-group label {
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 8px;
        }

        .form-control {
            width: 100%;
            padding: 12px 14px;
            border: 1px solid #D1D5DB;
            border-radius: 6px;
            font-size: 14px;
            outline: none;
            background: white;
        }

        .form-control:focus {
            border-color: #059669;
        }

        .student-code {
            background: #F0FDF4;
            color: #047857;
            font-weight: 600;
        }

        .button-group {
            display: flex;
            gap: 12px;
            margin-top: 30px;
            flex-wrap: wrap;
        }

        .save-btn {
            background: #059669;
            color: white;
            border: none;
            padding: 12px 25px;
            border-radius: 6px;
            font-weight: 600;
            cursor: pointer;
        }

        .save-btn:hover {
            background: #047857;
        }

        .clear-btn {
            background: #E5E7EB;
            color: #263238;
            border: none;
            padding: 12px 25px;
            border-radius: 6px;
            font-weight: 600;
            cursor: pointer;
        }

        .back-link {
            display: inline-block;
            margin-top: 25px;
            color: #059669;
            text-decoration: none;
            font-weight: 600;
        }

        @media(max-width: 650px) {

            .form-grid {
                grid-template-columns: 1fr;
            }

            .container {
                padding: 20px 15px;
            }

            .header {
                padding: 20px 15px;
            }

        }

    </style>

</head>

<body>

    <form id="form1" runat="server">

        <div class="header">

            <h1>Add Student</h1>

            <p>Enter student details to register a new student</p>

        </div>

        <div class="container">

            <div class="form-card">

                <h2>Student Information</h2>

                <div class="form-grid">

                    <!-- STUDENT ID -->

                    <div class="form-group">

                        <label>Student ID</label>

                        <asp:TextBox ID="txtStudentCode"
                            runat="server"
                            CssClass="form-control student-code"
                            ReadOnly="True"
                            Text="Generated automatically">
                        </asp:TextBox>

                    </div>

                    <!-- STUDENT NAME -->

                    <div class="form-group">

                        <label>Student Name</label>

                        <asp:TextBox ID="txtStudentName"
                            runat="server"
                            CssClass="form-control"
                            placeholder="Enter student name">
                        </asp:TextBox>

                    </div>

                    <!-- DATE OF BIRTH -->

                    <div class="form-group">

                        <label>Date of Birth</label>

                        <asp:TextBox ID="txtDOB"
                            runat="server"
                            TextMode="Date"
                            CssClass="form-control">
                        </asp:TextBox>

                    </div>

                    <!-- GENDER -->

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

                    <!-- EMAIL -->

                    <div class="form-group">

                        <label>Email Address</label>

                        <asp:TextBox ID="txtEmail"
                            runat="server"
                            CssClass="form-control"
                            TextMode="Email"
                            placeholder="Enter email address">
                        </asp:TextBox>

                    </div>

                    <!-- PHONE -->

                    <div class="form-group">

                        <label>Phone Number</label>

                        <asp:TextBox ID="txtPhone"
                            runat="server"
                            CssClass="form-control"
                            MaxLength="10"
                            placeholder="Enter 10-digit phone number">
                        </asp:TextBox>

                    </div>

                    <!-- DEPARTMENT -->

                    <div class="form-group">

                        <label>Department</label>

                        <asp:DropDownList ID="ddlDepartment"
                            runat="server"
                            CssClass="form-control">

                            <asp:ListItem Text="Select Department" Value="" />

                        </asp:DropDownList>

                    </div>

                    <!-- COURSE -->

                    <div class="form-group">

                        <label>Course</label>

                        <asp:DropDownList ID="ddlCourse"
                            runat="server"
                            CssClass="form-control">

                            <asp:ListItem Text="Select Course" Value="" />

                        </asp:DropDownList>

                    </div>

                </div>

                <!-- BUTTONS -->

                <div class="button-group">

                   <asp:Button ID="btnSaveStudent"
                           runat="server"
                          Text="Save Student"
                          CssClass="save-btn"
                          OnClick="btnSaveStudent_Click" />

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