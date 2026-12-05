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

/* FORM CONTAINER */

.form-container {
    max-width: 750px;
    margin: 20px auto;
    background: rgba(20, 27, 49, 0.82);
    border: 1px solid rgba(148, 163, 184, 0.18);
    border-radius: 18px;
    overflow: hidden;
    box-shadow: 0 15px 45px rgba(0, 0, 0, 0.35);
    backdrop-filter: blur(18px);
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

/* FORM BODY */

.form-body {
    padding: 30px;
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
    margin-bottom: 9px;
    color: #cbd5e1;
}

/* INPUTS AND DROPDOWNS */

.form-control {
    padding: 13px 14px;
    border: 1px solid rgba(148, 163, 184, 0.22);
    border-radius: 9px;
    font-size: 14px;
    width: 100%;
    outline: none;
    background: rgba(15, 23, 42, 0.85);
    color: #f1f5f9;
    transition: all 0.3s ease;
}

.form-control:focus {
    border-color: #8b5cf6;
    box-shadow: 0 0 0 3px rgba(139, 92, 246, 0.15),
                0 0 15px rgba(139, 92, 246, 0.12);
}

.form-control:read-only {
    background: rgba(6, 182, 212, 0.10);
    color: #67e8f9;
    border-color: rgba(6, 182, 212, 0.30);
    font-weight: 600;
}

input[type="date"] {
    color-scheme: dark;
}

select.form-control option {
    background: #141b31;
    color: #f1f5f9;
}

/* BUTTONS */

.buttons {
    grid-column: 1 / 3;
    display: flex;
    gap: 14px;
    margin-top: 10px;
    flex-wrap: wrap;
}

.update-btn {
    background: linear-gradient(135deg, #7c3aed, #4f46e5);
    color: white;
    border: none;
    padding: 13px 28px;
    border-radius: 9px;
    cursor: pointer;
    font-size: 14px;
    font-weight: 700;
    box-shadow: 0 5px 18px rgba(124, 58, 237, 0.25);
    transition: all 0.3s ease;
}

.update-btn:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 25px rgba(124, 58, 237, 0.4);
}

.clear-btn {
    background: rgba(148, 163, 184, 0.12);
    color: #cbd5e1;
    border: 1px solid rgba(148, 163, 184, 0.2);
    padding: 13px 28px;
    border-radius: 9px;
    cursor: pointer;
    font-size: 14px;
    font-weight: 600;
    transition: all 0.3s ease;
}

.clear-btn:hover {
    background: rgba(148, 163, 184, 0.22);
    transform: translateY(-2px);
}

/* BACK LINK */

.back-link {
    display: inline-block;
    margin: 0 30px 25px;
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

@media(max-width: 600px) {
    .form-body {
        grid-template-columns: 1fr;
        padding: 22px;
    }

    .buttons {
        grid-column: 1;
        flex-direction: column;
    }

    .update-btn,
    .clear-btn {
        width: 100%;
    }

    body {
        padding: 10px;
    }

    .header {
        padding: 22px;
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