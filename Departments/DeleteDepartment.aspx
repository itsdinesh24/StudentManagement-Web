<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="DeleteDepartment.aspx.cs"
    Inherits="StudentManagementWeb.Departments.DeleteDepartment" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Delete Department</title>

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
    margin-bottom: 12px;
    font-size: 23px;
}

/* WARNING MESSAGE */

.warning {
    background: rgba(220, 38, 38, 0.12);
    color: #fca5a5;
    padding: 16px;
    border-radius: 10px;
    margin: 20px 0 25px;
    font-size: 14px;
    line-height: 1.7;
    border: 1px solid rgba(239, 68, 68, 0.3);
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
    background: rgba(51, 65, 85, 0.35);
    color: #67e8f9;
    border: 1px solid rgba(6, 182, 212, 0.2);
    border-radius: 9px;
    font-size: 14px;
    outline: none;
    cursor: not-allowed;
}

/* BUTTONS */

.button-section {
    display: flex;
    gap: 12px;
    margin-top: 30px;
    flex-wrap: wrap;
}

.delete-btn {
    background: linear-gradient(135deg, #dc2626, #991b1b);
    color: white;
    border: none;
    padding: 13px 25px;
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
    padding: 13px 25px;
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
        <h2>DELETE DEPARTMENT</h2>
        <p>Student Management System</p>
    </div>

    <div class="container">

        <div class="form-card">

            <h2>Confirm Department Deletion</h2>

            <div class="warning">
                ⚠ Warning: Are you sure you want to delete this department?
                This action cannot be undone.
            </div>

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
                    ReadOnly="True">
                </asp:TextBox>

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

            <a href="ManageDepartments.aspx" class="back-link">
                ← Back to Departments
            </a>

        </div>

    </div>

</form>

</body>
</html>