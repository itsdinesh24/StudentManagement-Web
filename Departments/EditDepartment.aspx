<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="EditDepartment.aspx.cs"
    Inherits="StudentManagementWeb.Departments.EditDepartment" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Edit Department</title>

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

/* HEADER */

.header {
    background: rgba(17, 24, 45, 0.88);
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

/* MAIN CONTAINER */

.container {
    display: flex;
    justify-content: center;
    padding: 50px 20px;
}

/* FORM CARD */

.form-card {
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

.form-card:hover {
    transform: translateY(-4px);
    box-shadow: 0 20px 55px rgba(124, 58, 237, 0.18);
}

.form-card h2 {
    color: #ffffff;
    margin-bottom: 10px;
    font-size: 23px;
}

.form-card p {
    color: #94a3b8;
    margin-bottom: 30px;
    font-size: 14px;
    line-height: 1.6;
}

/* FORM FIELDS */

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
    padding: 13px;
    background: rgba(15, 23, 42, 0.85);
    color: #f1f5f9;
    border: 1px solid rgba(148, 163, 184, 0.25);
    border-radius: 9px;
    outline: none;
    font-size: 14px;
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

/* BUTTONS */

.button-section {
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

/* BACK LINK */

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

/* RESPONSIVE */

@media(max-width: 500px) {
    .header {
        padding: 22px;
    }

    .container {
        padding: 30px 15px;
    }

    .form-card {
        padding: 22px;
    }

    .button-section {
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
        <h2>EDIT DEPARTMENT</h2>
        <p>Student Management System</p>
    </div>

    <div class="container">

        <div class="form-card">

            <h2>Update Department Details</h2>

            <p>Modify the department information below.</p>

            <div class="form-group">

                <label>Department ID</label>

                <asp:TextBox ID="txtDepartmentID"
                    runat="server"
                    CssClass="form-control"
                    ReadOnly="True">
                </asp:TextBox>

            </div>

            <div class="form-group">

                <label>Department Name</label>

                <asp:TextBox ID="txtDepartmentName"
                    runat="server"
                    CssClass="form-control"
                    placeholder="Enter department name"
                    MaxLength="100">
                </asp:TextBox>

            </div>

            <div class="button-section">

                <asp:Button ID="btnUpdateDepartment"
                    runat="server"
                    Text="Update Department"
                    CssClass="update-btn"
                    OnClick="btnUpdateDepartment_Click" />

                <asp:Button ID="btnClear"
                    runat="server"
                    Text="Clear"
                    CssClass="clear-btn"
                    CausesValidation="False"
                    OnClick="btnClear_Click" />

            </div>

            <a href="ManageDepartments.aspx" class="back-link">
                ← Back to Departments
            </a>

        </div>

    </div>

</form>

</body>
</html>