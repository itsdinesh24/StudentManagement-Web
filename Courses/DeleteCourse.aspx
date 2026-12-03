<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="DeleteCourse.aspx.cs"
    Inherits="StudentManagementWeb.Courses.DeleteCourse" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Delete Course</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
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

        .card {
            background: white;
            width: 100%;
            max-width: 550px;
            padding: 35px;
            border-radius: 12px;
            box-shadow: 0 3px 15px rgba(0,0,0,0.07);
        }

        .warning {
            background: #FEF2F2;
            color: #B91C1C;
            padding: 15px;
            border-radius: 7px;
            margin-bottom: 25px;
            line-height: 1.6;
        }

        .card h2 {
            color: #172B27;
            margin-bottom: 20px;
        }

        .detail {
            margin-bottom: 18px;
            padding-bottom: 12px;
            border-bottom: 1px solid #E5E7EB;
        }

        .detail label {
            display: block;
            color: #64748B;
            font-size: 13px;
            margin-bottom: 6px;
        }

        .detail span {
            font-size: 16px;
            font-weight: 600;
            color: #263238;
        }

        .button-section {
            display: flex;
            gap: 12px;
            margin-top: 30px;
        }

        .delete-btn {
            background: #DC2626;
            color: white;
            border: none;
            padding: 13px 22px;
            border-radius: 6px;
            cursor: pointer;
            font-weight: bold;
        }

        .delete-btn:hover {
            background: #B91C1C;
        }

        .cancel-btn {
            background: #E5E7EB;
            color: #263238;
            border: none;
            padding: 13px 22px;
            border-radius: 6px;
            cursor: pointer;
            font-weight: bold;
        }

        .cancel-btn:hover {
            background: #D1D5DB;
        }

        @media(max-width: 500px) {
            .card {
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
        <h2>DELETE COURSE</h2>
        <p>Student Management System</p>
    </div>

    <div class="container">

        <div class="card">

            <div class="warning">
                <strong>Warning!</strong>
                <br />
                Are you sure you want to delete this course?
                This action cannot be undone.
            </div>

            <h2>Course Details</h2>

            <div class="detail">
                <label>Course ID</label>
                <span>
                    <asp:Label ID="lblCourseID"
                        runat="server"></asp:Label>
                </span>
            </div>

            <div class="detail">
                <label>Course Name</label>
                <span>
                    <asp:Label ID="lblCourseName"
                        runat="server"></asp:Label>
                </span>
            </div>

            <div class="detail">
                <label>Duration</label>
                <span>
                    <asp:Label ID="lblDuration"
                        runat="server"></asp:Label>
                </span>
            </div>

            <div class="button-section">

                <asp:Button ID="btnConfirmDelete"
                    runat="server"
                    Text="Confirm Delete"
                    CssClass="delete-btn"
                    OnClick="btnConfirmDelete_Click" />

                <asp:Button ID="btnCancel"
                    runat="server"
                    Text="Cancel"
                    CssClass="cancel-btn"
                    CausesValidation="False"
                    OnClick="btnCancel_Click" />

            </div>

        </div>

    </div>

</form>

</body>
</html>