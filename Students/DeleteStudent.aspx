<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="DeleteStudent.aspx.cs"
    Inherits="StudentManagementWeb.Students.DeleteStudent" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Delete Student</title>

    <style>
        * {
            box-sizing: border-box;
            font-family: 'Segoe UI', sans-serif;
        }

        body {
            margin: 0;
            padding: 30px;
            background: #F5F7F6;
            color: #263238;
        }

        .container {
            max-width: 650px;
            margin: 40px auto;
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
        }

        .header {
            background: #172B27;
            color: white;
            padding: 25px 30px;
        }

        .header h2 {
            margin-bottom: 8px;
        }

        .header p {
            color: #D1D5DB;
        }

        .content {
            padding: 30px;
        }

        .warning {
            background: #FEF2F2;
            color: #B91C1C;
            border: 1px solid #FECACA;
            padding: 15px;
            border-radius: 7px;
            margin-bottom: 25px;
            line-height: 1.6;
        }

        .student-details {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .detail label {
            display: block;
            color: #777;
            font-size: 13px;
            margin-bottom: 6px;
        }

        .detail span {
            font-weight: 600;
            font-size: 15px;
            word-break: break-word;
        }

        .buttons {
            display: flex;
            gap: 12px;
            margin-top: 30px;
        }

        .delete-btn {
            background: #DC2626;
            color: white;
            border: none;
            padding: 12px 22px;
            border-radius: 6px;
            font-weight: 600;
            cursor: pointer;
        }

        .delete-btn:hover {
            background: #B91C1C;
        }

        .cancel-btn {
            background: #E5E7EB;
            color: #263238;
            border: none;
            padding: 12px 22px;
            border-radius: 6px;
            font-weight: 600;
            cursor: pointer;
        }

        @media(max-width: 600px) {
            .student-details {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>

<body>

    <form id="form1" runat="server">

        <div class="container">

            <div class="header">
                <h2>DELETE STUDENT</h2>
                <p>Student Management System</p>
            </div>

            <div class="content">

                <div class="warning">
                    <strong>Warning!</strong>
                    <br />
                    Are you sure you want to delete this student?
                    This action cannot be undone.
                </div>

                <div class="student-details">

                    <div class="detail">
                        <label>Student ID</label>
                        <asp:Label ID="lblStudentCode"
                            runat="server">
                        </asp:Label>
                    </div>

                    <div class="detail">
                        <label>Student Name</label>
                        <asp:Label ID="lblStudentName"
                            runat="server">
                        </asp:Label>
                    </div>

                    <div class="detail">
                        <label>Date of Birth</label>
                        <asp:Label ID="lblDOB"
                            runat="server">
                        </asp:Label>
                    </div>

                    <div class="detail">
                        <label>Gender</label>
                        <asp:Label ID="lblGender"
                            runat="server">
                        </asp:Label>
                    </div>

                    <div class="detail">
                        <label>Email</label>
                        <asp:Label ID="lblEmail"
                            runat="server">
                        </asp:Label>
                    </div>

                    <div class="detail">
                        <label>Phone</label>
                        <asp:Label ID="lblPhone"
                            runat="server">
                        </asp:Label>
                    </div>

                </div>

                <div class="buttons">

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