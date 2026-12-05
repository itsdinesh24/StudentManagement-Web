<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="AddCourse.aspx.cs"
    Inherits="StudentManagementWeb.Courses.AddCourse" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Add Course</title>

   
<style>
:root {
    --bg: #0b1020;
    --purple: #8b5cf6;
    --cyan: #22d3ee;
    --text: #f1f5f9;
    --muted: #94a3b8;
    --border: rgba(255,255,255,.12);
}

* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
    font-family: 'Segoe UI', sans-serif;
}

body {
    min-height: 100vh;
    background:
        radial-gradient(circle at 80% 15%, rgba(139,92,246,.17), transparent 35%),
        radial-gradient(circle at 15% 85%, rgba(34,211,238,.10), transparent 35%),
        var(--bg);
    color: var(--text);
}

/* HEADER */

.header {
    background: rgba(17,26,48,.75);
    backdrop-filter: blur(20px);
    -webkit-backdrop-filter: blur(20px);
    color: white;
    padding: 25px 40px;
    border-bottom: 1px solid var(--border);
    box-shadow: 0 8px 30px rgba(0,0,0,.2);
}

.header h2 {
    font-size: 24px;
    margin-bottom: 7px;
    letter-spacing: 1px;
}

.header p {
    color: var(--muted);
    font-size: 13px;
}

/* CONTAINER */

.container {
    max-width: 700px;
    margin: 55px auto;
    padding: 0 20px;
}

/* GLASS CARD */

.card {
    background: rgba(25,36,62,.62);
    backdrop-filter: blur(22px);
    -webkit-backdrop-filter: blur(22px);
    padding: 40px;
    border-radius: 20px;
    border: 1px solid var(--border);
    box-shadow:
        0 15px 40px rgba(0,0,0,.3),
        inset 0 1px 1px rgba(255,255,255,.07);
    transition: .35s ease;
}

.card:hover {
    border-color: rgba(139,92,246,.35);
    box-shadow:
        0 20px 45px rgba(0,0,0,.35),
        0 0 25px rgba(139,92,246,.08);
}

.card h3 {
    color: white;
    font-size: 23px;
    margin-bottom: 32px;
    padding-bottom: 18px;
    border-bottom: 1px solid var(--border);
}

/* FORM */

.form-group {
    margin-bottom: 25px;
}

.form-group label {
    display: block;
    margin-bottom: 11px;
    font-weight: 600;
    color: #cbd5e1;
    font-size: 13px;
}

.form-control {
    width: 100%;
    padding: 14px 16px;
    border: 1px solid rgba(255,255,255,.13);
    border-radius: 10px;
    font-size: 14px;
    outline: none;
    background: rgba(15,23,42,.65);
    color: white;
    transition: .3s ease;
}

.form-control::placeholder {
    color: #71809a;
}

.form-control:focus {
    border-color: var(--cyan);
    box-shadow: 0 0 0 3px rgba(34,211,238,.12);
    background: rgba(30,41,70,.8);
}

/* BUTTONS */

.buttons {
    display: flex;
    gap: 13px;
    margin-top: 35px;
    flex-wrap: wrap;
}

.save-btn,
.clear-btn {
    padding: 13px 25px;
    border-radius: 9px;
    cursor: pointer;
    font-weight: 600;
    font-size: 13px;
    transition: all .3s ease;
}

.save-btn {
    background: linear-gradient(120deg,#7045d8,#168db9);
    color: white;
    border: none;
    box-shadow: 0 6px 18px rgba(112,69,216,.25);
}

.save-btn:hover {
    transform: translateY(-4px);
    box-shadow: 0 10px 25px rgba(34,211,238,.2);
}

.clear-btn {
    background: rgba(148,163,184,.12);
    color: #cbd5e1;
    border: 1px solid var(--border);
}

.clear-btn:hover {
    background: rgba(148,163,184,.23);
    transform: translateY(-3px);
}

/* BACK LINK */

.back-link {
    display: inline-block;
    margin-top: 30px;
    color: var(--cyan);
    text-decoration: none;
    font-weight: 600;
    font-size: 13px;
    transition: .3s;
}

.back-link:hover {
    color: #c4b5fd;
    transform: translateX(-4px);
}

/* RESPONSIVE */

@media(max-width:600px) {
    .header {
        padding: 22px;
    }

    .container {
        margin: 30px auto;
    }

    .card {
        padding: 25px;
    }

    .buttons {
        flex-direction: column;
    }

    .save-btn,
    .clear-btn {
        width: 100%;
    }
}
    </style>

</head>

<body>

<form id="form1" runat="server">

    <div class="header">
        <h2>ADD COURSE</h2>
        <p>Student Management System</p>
    </div>

    <div class="container">

        <div class="card">

            <h3>Course Details</h3>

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

                <asp:Button ID="btnSaveCourse"
                    runat="server"
                    Text="Save Course"
                    CssClass="save-btn"
                    OnClick="btnSaveCourse_Click" />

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