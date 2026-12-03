<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="EditCourse.aspx.cs"
    Inherits="StudentManagementWeb.Courses.EditCourse" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Edit Course</title>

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
            max-width: 650px;
            margin: 45px auto;
            padding: 0 20px;
        }

        .card {
            background: white;
            padding: 35px;
            border-radius: 10px;
            box-shadow: 0 3px 15px rgba(0,0,0,0.06);
        }

        .card h3 {
            color: #172B27;
            font-size: 22px;
            margin-bottom: 25px;
            border-bottom: 2px solid #E5E7EB;
            padding-bottom: 15px;
        }

        .form-group {
            margin-bottom: 22px;
        }

        .form-group label {
            display: block;
            margin-bottom: 9px;
            font-weight: bold;
            color: #374151;
        }

        .form-control {
            width: 100%;
            padding: 12px;
            border: 1px solid #D1D5DB;
            border-radius: 6px;
            font-size: 14px;
            outline: none;
        }

        .form-control:focus {
            border-color: #059669;
            box-shadow: 0 0 0 2px rgba(5,150,105,0.1);
        }

        .readonly {
            background: #F3F4F6;
            color: #64748B;
            cursor: not-allowed;
        }

        .buttons {
            display: flex;
            gap: 12px;
            margin-top: 30px;
            flex-wrap: wrap;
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
            background: #64748B;
            color: white;
            border: none;
            padding: 12px 25px;
            border-radius: 6px;
            cursor: pointer;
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
    </style>
</head>

<body>

<form id="form1" runat="server">

    <div class="header">
        <h2>EDIT COURSE</h2>
        <p>Student Management System</p>
    </div>

    <div class="container">

        <div class="card">

            <h3>Course Details</h3>

            <div class="form-group">

                <label>Course ID</label>

                <asp:TextBox ID="txtCourseID"
                    runat="server"
                    CssClass="form-control readonly"
                    ReadOnly="True">
                </asp:TextBox>

            </div>

            <div class="form-group">

                <label>Course Name</label>

                <asp:TextBox ID="txtCourseName"
                    runat="server"
                    CssClass="form-control"
                    placeholder="Enter course name">
                </asp:TextBox>

            </div>

            <div class="form-group">

                <label>Duration</label>

                <asp:TextBox ID="txtDuration"
                    runat="server"
                    CssClass="form-control"
                    placeholder="Example: 3 Years">
                </asp:TextBox>

            </div>

            <div class="buttons">

                <asp:Button ID="btnUpdateCourse"
                    runat="server"
                    Text="Update Course"
                    CssClass="update-btn"
                    OnClick="btnUpdateCourse_Click" />

                <asp:Button ID="btnClear"
                    runat="server"
                    Text="Clear"
                    CssClass="clear-btn"
                    CausesValidation="False"
                    OnClick="btnClear_Click" />

            </div>

            <a href="ManageCourses.aspx" class="back-link">
                ← Back to Manage Courses
            </a>

        </div>

    </div>

</form>

</body>
</html>