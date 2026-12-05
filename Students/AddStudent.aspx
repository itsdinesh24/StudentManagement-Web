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
    min-height: 100vh;
    background:
        radial-gradient(circle at 10% 10%, rgba(124, 58, 237, 0.20), transparent 35%),
        radial-gradient(circle at 90% 85%, rgba(6, 182, 212, 0.16), transparent 35%),
        #080d1b;
    color: #e5e7eb;
}

/* HEADER */

.header {
    background: rgba(17, 24, 45, 0.75);
    padding: 25px 35px;
    border-bottom: 1px solid rgba(148, 163, 184, 0.15);
    backdrop-filter: blur(15px);
}

.header h1 {
    color: #a78bfa;
    font-size: 28px;
    font-weight: 700;
    letter-spacing: 0.5px;
}

.header p {
    color: #94a3b8;
    margin-top: 7px;
    font-size: 14px;
}

/* MAIN CONTAINER */

.container {
    padding: 35px;
    max-width: 1100px;
    margin: auto;
}

/* FORM CARD */

.form-card {
    background: rgba(20, 27, 49, 0.78);
    padding: 35px;
    border-radius: 18px;
    border: 1px solid rgba(148, 163, 184, 0.18);
    box-shadow:
        0 15px 45px rgba(0, 0, 0, 0.35),
        inset 0 1px 0 rgba(255, 255, 255, 0.04);
    backdrop-filter: blur(18px);
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.form-card:hover {
    box-shadow:
        0 20px 55px rgba(0, 0, 0, 0.42),
        0 0 25px rgba(124, 58, 237, 0.10);
}

.form-card h2 {
    font-size: 22px;
    margin-bottom: 28px;
    color: #f1f5f9;
    padding-bottom: 15px;
    border-bottom: 1px solid rgba(148, 163, 184, 0.15);
}

/* FORM GRID */

.form-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 25px;
}

.form-group {
    display: flex;
    flex-direction: column;
}

.form-group label {
    font-size: 14px;
    font-weight: 600;
    margin-bottom: 9px;
    color: #cbd5e1;
}

/* INPUTS AND DROPDOWNS */

.form-control {
    width: 100%;
    padding: 13px 15px;
    border: 1px solid rgba(148, 163, 184, 0.22);
    border-radius: 9px;
    font-size: 14px;
    outline: none;
    background: rgba(15, 23, 42, 0.85);
    color: #f1f5f9;
    transition: all 0.3s ease;
}

.form-control::placeholder {
    color: #64748b;
}

.form-control:focus {
    border-color: #8b5cf6;
    box-shadow: 0 0 0 3px rgba(139, 92, 246, 0.15),
                0 0 15px rgba(139, 92, 246, 0.12);
    background: rgba(20, 27, 49, 0.95);
}

/* STUDENT ID */

.student-code {
    background: rgba(6, 182, 212, 0.10);
    color: #67e8f9;
    font-weight: 700;
    border-color: rgba(6, 182, 212, 0.30);
}

/* DATE INPUT */

input[type="date"] {
    color-scheme: dark;
}

/* DROPDOWN OPTIONS */

select.form-control option {
    background: #141b31;
    color: #f1f5f9;
}

/* BUTTONS */

.button-group {
    display: flex;
    gap: 14px;
    margin-top: 32px;
    flex-wrap: wrap;
}

.save-btn {
    background: linear-gradient(135deg, #7c3aed, #4f46e5);
    color: white;
    border: none;
    padding: 13px 28px;
    border-radius: 9px;
    font-size: 14px;
    font-weight: 700;
    cursor: pointer;
    box-shadow: 0 5px 18px rgba(124, 58, 237, 0.25);
    transition: all 0.3s ease;
}

.save-btn:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 25px rgba(124, 58, 237, 0.4);
}

.clear-btn {
    background: rgba(148, 163, 184, 0.12);
    color: #cbd5e1;
    border: 1px solid rgba(148, 163, 184, 0.2);
    padding: 13px 28px;
    border-radius: 9px;
    font-size: 14px;
    font-weight: 600;
    cursor: pointer;
    transition: all 0.3s ease;
}

.clear-btn:hover {
    background: rgba(148, 163, 184, 0.22);
    transform: translateY(-2px);
}

/* BACK LINK */

.back-link {
    display: inline-block;
    margin-top: 25px;
    color: #67e8f9;
    text-decoration: none;
    font-weight: 600;
    font-size: 14px;
    transition: all 0.3s ease;
}

.back-link:hover {
    color: #a78bfa;
    transform: translateX(-4px);
}

/* RESPONSIVE */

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

    .form-card {
        padding: 22px;
    }

    .button-group {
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