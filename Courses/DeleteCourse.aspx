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
    font-family: 'Segoe UI', Arial, sans-serif;
}

body {
    min-height: 100vh;
    background:
        radial-gradient(circle at 15% 15%, rgba(124, 58, 237, 0.18), transparent 35%),
        radial-gradient(circle at 85% 80%, rgba(6, 182, 212, 0.13), transparent 35%),
        #0b1020;
    color: #e5e7eb;
}

.header {
    background: rgba(17, 24, 45, 0.85);
    border-bottom: 1px solid rgba(139, 92, 246, 0.25);
    padding: 25px 35px;
    box-shadow: 0 8px 30px rgba(0, 0, 0, 0.25);
}

.header h2 {
    font-size: 25px;
    margin-bottom: 6px;
    color: #ffffff;
    letter-spacing: 1px;
}

.header p {
    color: #a5b4fc;
    font-size: 14px;
}

.container {
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 55px 20px;
    min-height: calc(100vh - 95px);
}

.card {
    background: rgba(20, 27, 50, 0.82);
    backdrop-filter: blur(16px);
    -webkit-backdrop-filter: blur(16px);
    width: 100%;
    max-width: 550px;
    padding: 35px;
    border-radius: 18px;
    border: 1px solid rgba(139, 92, 246, 0.3);
    box-shadow: 0 15px 45px rgba(0, 0, 0, 0.35);
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.card:hover {
    transform: translateY(-4px);
    box-shadow: 0 20px 55px rgba(124, 58, 237, 0.18);
}

.warning {
    background: rgba(220, 38, 38, 0.12);
    color: #fca5a5;
    padding: 16px;
    border-radius: 10px;
    margin-bottom: 28px;
    line-height: 1.7;
    border: 1px solid rgba(239, 68, 68, 0.3);
}

.warning strong {
    color: #f87171;
    font-size: 16px;
}

.card h2 {
    color: #ffffff;
    margin-bottom: 22px;
    font-size: 22px;
}

.detail {
    margin-bottom: 18px;
    padding: 14px 15px;
    border-bottom: 1px solid rgba(148, 163, 184, 0.15);
    background: rgba(30, 41, 70, 0.45);
    border-radius: 9px;
    transition: background 0.25s ease;
}

.detail:hover {
    background: rgba(124, 58, 237, 0.12);
}

.detail label {
    display: block;
    color: #9ca3af;
    font-size: 13px;
    margin-bottom: 7px;
}

.detail span {
    font-size: 16px;
    font-weight: 600;
    color: #67e8f9;
    word-break: break-word;
}

.button-section {
    display: flex;
    gap: 14px;
    margin-top: 30px;
}

.delete-btn {
    background: linear-gradient(135deg, #dc2626, #991b1b);
    color: white;
    border: none;
    padding: 13px 22px;
    border-radius: 9px;
    cursor: pointer;
    font-weight: 600;
    font-size: 14px;
    transition: all 0.3s ease;
    box-shadow: 0 5px 15px rgba(220, 38, 38, 0.2);
}

.delete-btn:hover {
    background: linear-gradient(135deg, #ef4444, #b91c1c);
    transform: translateY(-2px);
    box-shadow: 0 8px 22px rgba(220, 38, 38, 0.35);
}

.cancel-btn {
    background: rgba(100, 116, 139, 0.2);
    color: #e2e8f0;
    border: 1px solid rgba(148, 163, 184, 0.3);
    padding: 13px 22px;
    border-radius: 9px;
    cursor: pointer;
    font-weight: 600;
    font-size: 14px;
    transition: all 0.3s ease;
}

.cancel-btn:hover {
    background: rgba(6, 182, 212, 0.15);
    color: #67e8f9;
    border-color: #06b6d4;
    transform: translateY(-2px);
}

@media(max-width: 500px) {
    .header {
        padding: 22px;
    }

    .container {
        padding: 30px 15px;
    }

    .card {
        padding: 22px;
    }

    .button-section {
        flex-direction: column;
    }

    .delete-btn,
    .cancel-btn {
        width: 100%;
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