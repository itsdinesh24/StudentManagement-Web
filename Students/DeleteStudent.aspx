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
    padding: 30px 15px;
    min-height: 100vh;
    background:
        radial-gradient(circle at 10% 10%, rgba(124, 58, 237, 0.20), transparent 35%),
        radial-gradient(circle at 90% 85%, rgba(6, 182, 212, 0.16), transparent 35%),
        #080d1b;
    color: #e5e7eb;
}

/* MAIN CONTAINER */

.container {
    max-width: 650px;
    margin: 40px auto;
    background: rgba(20, 27, 49, 0.82);
    border: 1px solid rgba(148, 163, 184, 0.18);
    border-radius: 18px;
    overflow: hidden;
    box-shadow: 0 15px 45px rgba(0, 0, 0, 0.35);
    backdrop-filter: blur(18px);
    transition: box-shadow 0.3s ease;
}

.container:hover {
    box-shadow: 0 20px 55px rgba(0, 0, 0, 0.42);
}

/* HEADER */

.header {
    background: linear-gradient(135deg, #31205f, #172554);
    color: white;
    padding: 28px 30px;
    border-bottom: 1px solid rgba(148, 163, 184, 0.15);
}

.header h2 {
    margin: 0 0 8px;
    color: #c4b5fd;
    font-size: 24px;
    letter-spacing: 0.5px;
}

.header p {
    margin: 0;
    color: #cbd5e1;
    font-size: 14px;
}

/* CONTENT */

.content {
    padding: 30px;
}

/* WARNING MESSAGE */

.warning {
    background: rgba(220, 38, 38, 0.12);
    color: #fca5a5;
    border: 1px solid rgba(248, 113, 113, 0.35);
    padding: 17px;
    border-radius: 10px;
    margin-bottom: 28px;
    line-height: 1.7;
    font-size: 14px;
}

.warning strong {
    color: #f87171;
    font-size: 16px;
}

/* STUDENT DETAILS */

.student-details {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 22px;
}

.detail {
    background: rgba(15, 23, 42, 0.65);
    border: 1px solid rgba(148, 163, 184, 0.12);
    padding: 15px;
    border-radius: 10px;
    transition: all 0.3s ease;
}

.detail:hover {
    border-color: rgba(139, 92, 246, 0.4);
    transform: translateY(-2px);
}

.detail label {
    display: block;
    color: #94a3b8;
    font-size: 13px;
    margin-bottom: 8px;
}

.detail span {
    display: block;
    color: #e2e8f0;
    font-weight: 600;
    font-size: 15px;
    word-break: break-word;
}

/* BUTTONS */

.buttons {
    display: flex;
    gap: 14px;
    margin-top: 30px;
    flex-wrap: wrap;
}

.delete-btn {
    background: linear-gradient(135deg, #ef4444, #b91c1c);
    color: white;
    border: none;
    padding: 13px 24px;
    border-radius: 9px;
    font-size: 14px;
    font-weight: 700;
    cursor: pointer;
    box-shadow: 0 5px 18px rgba(220, 38, 38, 0.22);
    transition: all 0.3s ease;
}

.delete-btn:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 25px rgba(220, 38, 38, 0.4);
}

.cancel-btn {
    background: rgba(148, 163, 184, 0.12);
    color: #cbd5e1;
    border: 1px solid rgba(148, 163, 184, 0.2);
    padding: 13px 24px;
    border-radius: 9px;
    font-size: 14px;
    font-weight: 600;
    cursor: pointer;
    transition: all 0.3s ease;
}

.cancel-btn:hover {
    background: rgba(148, 163, 184, 0.22);
    transform: translateY(-2px);
}

/* RESPONSIVE */

@media(max-width: 600px) {
    body {
        padding: 10px;
    }

    .container {
        margin: 20px auto;
    }

    .content {
        padding: 22px;
    }

    .student-details {
        grid-template-columns: 1fr;
    }

    .buttons {
        flex-direction: column;
    }

    .delete-btn,
    .cancel-btn {
        width: 100%;
    }

    .header {
        padding: 22px;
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