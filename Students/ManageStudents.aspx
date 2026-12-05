<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="ManageStudents.aspx.cs"
    Inherits="StudentManagementWeb.Students.ManageStudents" %>

<!DOCTYPE html>
<html>
<head runat="server">

    <title>Manage Students | Student Management System</title>

    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    <link rel="stylesheet"
        href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" />

    <style>

       /* ==========================================
   STUDENT MANAGEMENT - PREMIUM GLASS THEME
========================================== */

:root {
    --bg: #0b1020;
    --surface: rgba(25, 36, 62, 0.72);
    --surface-light: rgba(38, 52, 85, 0.75);
    --purple: #8b5cf6;
    --cyan: #22d3ee;
    --text: #f1f5f9;
    --muted: #94a3b8;
    --border: rgba(255,255,255,0.12);
}

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', sans-serif;
}

body {
    min-height: 100vh;
    background:
        radial-gradient(circle at 85% 10%, rgba(139,92,246,.13), transparent 30%),
        radial-gradient(circle at 10% 85%, rgba(34,211,238,.08), transparent 30%),
        var(--bg);
    color: var(--text);
}

/* HEADER */

.header {
    background: rgba(17,26,48,.78);
    backdrop-filter: blur(20px);
    -webkit-backdrop-filter: blur(20px);
    padding: 24px 40px;
    color: white;
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 15px;
    border-bottom: 1px solid var(--border);
    box-shadow: 0 8px 30px rgba(0,0,0,.18);
}

.header-left {
    display: flex;
    align-items: center;
    gap: 16px;
}

.header-icon {
    width: 52px;
    height: 52px;
    background: linear-gradient(135deg,var(--purple),var(--cyan));
    border-radius: 15px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 22px;
    box-shadow: 0 5px 22px rgba(139,92,246,.35);
}

.header h1 {
    font-size: 23px;
    margin-bottom: 5px;
}

.header p {
    color: var(--muted);
    font-size: 13px;
}

.header-badge {
    background: rgba(139,92,246,.14);
    color: #c4b5fd;
    padding: 11px 18px;
    border: 1px solid rgba(139,92,246,.3);
    border-radius: 10px;
    font-size: 12px;
    font-weight: 600;
}

/* MAIN CONTAINER */

.container {
    padding: 35px 40px;
    max-width: 1600px;
    margin: auto;
}

/* PAGE INTRODUCTION */

.page-intro {
    margin-bottom: 28px;
}

.page-intro h2 {
    font-size: 24px;
    color: #f8fafc;
    margin-bottom: 7px;
}

.page-intro p {
    color: var(--muted);
    font-size: 13px;
}

/* TOP BAR */

.top-bar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 15px;
    flex-wrap: wrap;
    margin-bottom: 25px;
}

.search-section {
    display: flex;
    align-items: center;
    gap: 10px;
    flex-wrap: wrap;
}

.search-wrapper {
    position: relative;
}

.search-icon {
    position: absolute;
    left: 15px;
    top: 50%;
    transform: translateY(-50%);
    color: var(--cyan);
}

.search-box {
    width: 310px;
    height: 46px;
    padding: 10px 15px 10px 42px;
    border: 1px solid var(--border);
    border-radius: 10px;
    outline: none;
    background: rgba(30,42,70,.65);
    backdrop-filter: blur(15px);
    color: white;
    font-size: 13px;
    transition: .3s;
}

.search-box::placeholder {
    color: #8291ad;
}

.search-box:focus {
    border-color: var(--cyan);
    box-shadow: 0 0 0 3px rgba(34,211,238,.12);
}

/* BUTTONS */

.search-btn,
.clear-btn,
.add-btn {
    height: 46px;
    padding: 0 20px;
    border: 1px solid var(--border);
    border-radius: 9px;
    font-size: 13px;
    font-weight: 600;
    cursor: pointer;
    transition: all .3s ease;
}

.search-btn {
    background: linear-gradient(120deg,#7045d8,#426bd4);
    color: white;
    box-shadow: 0 5px 15px rgba(112,69,216,.2);
}

.search-btn:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 22px rgba(112,69,216,.35);
}

.clear-btn {
    background: rgba(148,163,184,.12);
    color: #cbd5e1;
}

.clear-btn:hover {
    background: rgba(148,163,184,.24);
    transform: translateY(-2px);
}

.add-btn {
    background: linear-gradient(120deg,#7045d8,#168db9);
    color: white;
    border: none;
    box-shadow: 0 5px 18px rgba(112,69,216,.3);
}

.add-btn:hover {
    transform: translateY(-3px);
    box-shadow: 0 9px 25px rgba(34,211,238,.2);
}

/* TABLE CARD - GLASSMORPHISM */

.table-card {
    background: rgba(25,36,62,.58);
    backdrop-filter: blur(22px);
    -webkit-backdrop-filter: blur(22px);
    padding: 28px;
    border-radius: 18px;
    border: 1px solid var(--border);
    box-shadow:
        0 12px 35px rgba(0,0,0,.25),
        inset 0 1px 1px rgba(255,255,255,.06);
    overflow-x: auto;
    transition: .3s;
}

.table-card:hover {
    border-color: rgba(139,92,246,.3);
}

.table-heading {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 25px;
}

.table-heading h2 {
    font-size: 19px;
    color: #f8fafc;
}

.table-heading p {
    color: var(--muted);
    font-size: 12px;
    margin-top: 6px;
}

.table-heading i {
    color: var(--cyan);
    margin-right: 8px;
}

/* GRIDVIEW TABLE */

.student-table {
    width: 100%;
    border-collapse: separate;
    border-spacing: 0;
    min-width: 850px;
}

.student-table th {
    background: rgba(112,69,216,.2);
    color: #c4b5fd;
    padding: 17px 15px;
    text-align: left;
    font-size: 12px;
    font-weight: 700;
    white-space: nowrap;
    border-top: 1px solid rgba(139,92,246,.25);
    border-bottom: 1px solid rgba(139,92,246,.25);
}

.student-table th:first-child {
    border-radius: 9px 0 0 0;
}

.student-table th:last-child {
    border-radius: 0 9px 0 0;
}

.student-table td {
    padding: 17px 15px;
    border-bottom: 1px solid rgba(255,255,255,.07);
    color: #cbd5e1;
    font-size: 13px;
    transition: .25s;
}

.student-table tr:hover td {
    background: rgba(139,92,246,.09);
    color: white;
}

/* EDIT BUTTON */

.edit-btn {
    display: inline-block;
    background: rgba(34,211,238,.12);
    color: #67e8f9;
    padding: 8px 13px;
    border: 1px solid rgba(34,211,238,.2);
    border-radius: 7px;
    font-size: 12px;
    font-weight: 600;
    text-decoration: none;
    cursor: pointer;
    transition: .3s;
}

.edit-btn:hover {
    background: rgba(34,211,238,.25);
    color: white;
    transform: translateY(-2px);
    box-shadow: 0 5px 15px rgba(34,211,238,.15);
}

/* DELETE BUTTON */

.delete-btn {
    display: inline-block;
    background: rgba(248,113,113,.1);
    color: #fca5a5;
    padding: 8px 13px;
    border: 1px solid rgba(248,113,113,.2);
    border-radius: 7px;
    font-size: 12px;
    font-weight: 600;
    text-decoration: none;
    cursor: pointer;
    transition: .3s;
}

.delete-btn:hover {
    background: rgba(248,113,113,.22);
    color: white;
    transform: translateY(-2px);
    box-shadow: 0 5px 15px rgba(248,113,113,.12);
}

/* BACK BUTTON */

.back-link {
    display: inline-flex;
    align-items: center;
    gap: 9px;
    margin-top: 27px;
    color: var(--cyan);
    text-decoration: none;
    font-size: 13px;
    font-weight: 600;
    transition: .3s;
}

.back-link:hover {
    color: #c4b5fd;
    transform: translateX(-4px);
}

/* FOOTER */

.footer {
    text-align: center;
    padding: 30px 10px 10px;
    color: #64748b;
    font-size: 12px;
}

/* RESPONSIVE */

@media(max-width:750px) {
    .header {
        padding: 22px;
    }

    .container {
        padding: 25px 18px;
    }

    .top-bar {
        align-items: stretch;
        flex-direction: column;
    }

    .search-section {
        width: 100%;
    }

    .search-wrapper {
        flex: 1;
    }

    .search-box {
        width: 100%;
    }

    .add-btn {
        width: 100%;
    }

    .table-card {
        padding: 18px;
    }
}

@media(max-width:480px) {
    .search-section {
        flex-direction: column;
        align-items: stretch;
    }

    .search-btn,
    .clear-btn {
        width: 100%;
    }

    .header h1 {
        font-size: 19px;
    }

    .header-badge {
        display: none;
    }
}

/* REDUCED MOTION ACCESSIBILITY */

@media(prefers-reduced-motion: reduce) {
    *,
    *::before,
    *::after {
        transition-duration: .01ms !important;
        animation-duration: .01ms !important;
    }
}

    </style>

</head>

<body>

<form id="form1" runat="server">

    <!-- HEADER -->

    <div class="header">

        <div class="header-left">

            <div class="header-icon">
                <i class="fas fa-user-graduate"></i>
            </div>

            <div>
                <h1>Manage Students</h1>
                <p>Student Management System / Students</p>
            </div>

        </div>

        <div class="header-badge">
            <i class="fas fa-shield-halved"></i>
            ADMIN PANEL
        </div>

    </div>


    <div class="container">

        <!-- PAGE INTRODUCTION -->

        <div class="page-intro">

            <h2>Student Management</h2>

            <p>
                View, search, add, update and manage all student records.
            </p>

        </div>


        <!-- SEARCH AND ADD -->

        <div class="top-bar">

            <div class="search-section">

                <div class="search-wrapper">

                    <i class="fas fa-search search-icon"></i>

                    <asp:TextBox ID="txtSearch"
                        runat="server"
                        CssClass="search-box"
                        placeholder="Search students...">
                    </asp:TextBox>

                </div>

                <asp:Button ID="btnSearch"
                    runat="server"
                    Text="Search"
                    CssClass="search-btn"
                    OnClick="btnSearch_Click" />

                <asp:Button ID="btnClearSearch"
                    runat="server"
                    Text="Clear"
                    CssClass="clear-btn"
                    CausesValidation="False"
                    OnClick="btnClearSearch_Click" />

            </div>


            <asp:Button ID="btnAddStudent"
                runat="server"
                Text="+ Add Student"
                CssClass="add-btn"
                OnClick="btnAddStudent_Click" />

        </div>


        <!-- STUDENT RECORDS -->

        <div class="table-card">

            <div class="table-heading">

                <div>
                    <h2>
                        <i class="fas fa-users"></i>
                        Student Records
                    </h2>

                    <p>Registered students and their academic details</p>
                </div>

            </div>


            <asp:GridView ID="gvStudents"
                runat="server"
                AutoGenerateColumns="False"
                DataKeyNames="StudentID"
                OnRowCommand="gvStudents_RowCommand"
                ShowHeaderWhenEmpty="True"
                CssClass="student-table"
                GridLines="None"
                EmptyDataText="No student records found."
                Width="100%">

                <Columns>

                    <asp:BoundField
                        DataField="StudentCode"
                        HeaderText="Student ID" />

                    <asp:BoundField
                        DataField="StudentName"
                        HeaderText="Student Name" />

                    <asp:BoundField
                        DataField="Email"
                        HeaderText="Email" />

                    <asp:BoundField
                        DataField="Phone"
                        HeaderText="Phone" />

                    <asp:BoundField
                        DataField="DepartmentName"
                        HeaderText="Department" />

                    <asp:BoundField
                        DataField="CourseName"
                        HeaderText="Course" />

                    <asp:TemplateField HeaderText="Actions">

                        <ItemTemplate>

                            <asp:LinkButton ID="btnEdit"
                                runat="server"
                                Text="Edit"
                                CssClass="edit-btn"
                                CommandName="EditStudent"
                                CommandArgument='<%# Eval("StudentID") %>'
                                CausesValidation="False">
                            </asp:LinkButton>

                            &nbsp;

                            <asp:LinkButton ID="btnDelete"
                                runat="server"
                                Text="Delete"
                                CssClass="delete-btn"
                                CommandName="DeleteStudent"
                                CommandArgument='<%# Eval("StudentID") %>'
                                CausesValidation="False">
                            </asp:LinkButton>

                        </ItemTemplate>

                    </asp:TemplateField>

                </Columns>

            </asp:GridView>

        </div>


        <!-- BACK TO DASHBOARD -->

        <a href="../Dashboard.aspx" class="back-link">
            <i class="fas fa-arrow-left"></i>
            Back to Dashboard
        </a>


        <!-- FOOTER -->

        <div class="footer">
            Student Management System &nbsp; | &nbsp; © 2026
        </div>

    </div>

</form>

</body>
</html>