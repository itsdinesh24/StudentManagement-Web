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
    max-width: 650px;
    margin: 45px auto;
    padding: 0 20px;
}

.card {
    background: rgba(20, 27, 50, 0.82);
    backdrop-filter: blur(16px);
    -webkit-backdrop-filter: blur(16px);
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

.card h3 {
    color: #ffffff;
    font-size: 22px;
    margin-bottom: 25px;
    border-bottom: 1px solid rgba(139, 92, 246, 0.3);
    padding-bottom: 15px;
}

.form-group {
    margin-bottom: 22px;
}

.form-group label {
    display: block;
    margin-bottom: 9px;
    font-weight: 600;
    color: #cbd5e1;
    font-size: 14px;
}

.form-control {
    width: 100%;
    padding: 13px 14px;
    background: rgba(15, 23, 42, 0.85);
    color: #f1f5f9;
    border: 1px solid rgba(148, 163, 184, 0.25);
    border-radius: 9px;
    font-size: 14px;
    outline: none;
    transition: all 0.3s ease;
}

.form-control::placeholder {
    color: #64748b;
}

.form-control:focus {
    border-color: #a78bfa;
    box-shadow: 0 0 0 3px rgba(139, 92, 246, 0.15);
    background: rgba(30, 41, 70, 0.9);
}

.readonly {
    background: rgba(51, 65, 85, 0.35);
    color: #67e8f9;
    cursor: not-allowed;
    border-color: rgba(6, 182, 212, 0.2);
}

.buttons {
    display: flex;
    gap: 12px;
    margin-top: 30px;
    flex-wrap: wrap;
}

.update-btn {
    background: linear-gradient(135deg, #7c3aed, #6d28d9);
    color: white;
    border: none;
    padding: 13px 25px;
    border-radius: 9px;
    cursor: pointer;
    font-weight: 600;
    font-size: 14px;
    transition: all 0.3s ease;
    box-shadow: 0 5px 15px rgba(124, 58, 237, 0.2);
}

.update-btn:hover {
    background: linear-gradient(135deg, #8b5cf6, #7c3aed);
    transform: translateY(-2px);
    box-shadow: 0 8px 22px rgba(124, 58, 237, 0.35);
}

.clear-btn {
    background: rgba(100, 116, 139, 0.2);
    color: #e2e8f0;
    border: 1px solid rgba(148, 163, 184, 0.3);
    padding: 13px 25px;
    border-radius: 9px;
    cursor: pointer;
    font-weight: 600;
    font-size: 14px;
    transition: all 0.3s ease;
}

.clear-btn:hover {
    background: rgba(6, 182, 212, 0.15);
    color: #67e8f9;
    border-color: #06b6d4;
    transform: translateY(-2px);
}

.back-link {
    display: inline-block;
    margin-top: 25px;
    color: #67e8f9;
    text-decoration: none;
    font-weight: 600;
    transition: all 0.3s ease;
}

.back-link:hover {
    color: #a5f3fc;
    transform: translateX(-3px);
}

@media(max-width: 500px) {
    .header {
        padding: 22px;
    }

    .container {
        margin: 30px auto;
    }

    .card {
        padding: 22px;
    }

    .buttons {
        flex-direction: column;
    }

    .update-btn,
    .clear-btn {
        width: 100%;
    }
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