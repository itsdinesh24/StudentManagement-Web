<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="ManageDepartments.aspx.cs"
    Inherits="StudentManagementWeb.Departments.ManageDepartments" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Manage Departments - Student Management System</title>

    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    <link rel="stylesheet"
        href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" />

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

/* HEADER */

.header {
    background: rgba(17, 24, 45, 0.88);
    border-bottom: 1px solid rgba(139, 92, 246, 0.25);
    color: white;
    padding: 25px 40px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 15px;
    box-shadow: 0 8px 30px rgba(0, 0, 0, 0.25);
}

.header-left {
    display: flex;
    align-items: center;
    gap: 16px;
}

.header-icon {
    width: 55px;
    height: 55px;
    background: rgba(124, 58, 237, 0.18);
    border: 1px solid rgba(167, 139, 250, 0.35);
    border-radius: 14px;
    display: flex;
    justify-content: center;
    align-items: center;
    font-size: 25px;
    color: #a78bfa;
    box-shadow: 0 5px 20px rgba(124, 58, 237, 0.15);
}

.header h2 {
    font-size: 23px;
    letter-spacing: 0.5px;
    margin-bottom: 5px;
    color: #ffffff;
}

.header p {
    color: #a5b4fc;
    font-size: 13px;
}

.admin-badge {
    background: rgba(139, 92, 246, 0.12);
    border: 1px solid rgba(167, 139, 250, 0.3);
    padding: 10px 16px;
    border-radius: 25px;
    font-size: 13px;
    color: #c4b5fd;
}

/* MAIN CONTAINER */

.container {
    max-width: 1400px;
    margin: auto;
    padding: 35px 40px;
}

.page-intro {
    margin-bottom: 28px;
}

.page-intro h3 {
    font-size: 25px;
    color: #ffffff;
    margin-bottom: 7px;
}

.page-intro p {
    color: #94a3b8;
    font-size: 14px;
}

/* SEARCH AND ADD SECTION */

.top-section {
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 18px;
    margin-bottom: 22px;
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
    color: #94a3b8;
}

.search-box {
    width: 320px;
    padding: 13px 15px 13px 42px;
    border: 1px solid rgba(148, 163, 184, 0.25);
    border-radius: 9px;
    outline: none;
    font-size: 14px;
    background: rgba(20, 27, 50, 0.85);
    color: #f1f5f9;
    transition: 0.3s;
}

.search-box::placeholder {
    color: #64748b;
}

.search-box:focus {
    border-color: #a78bfa;
    box-shadow: 0 0 0 3px rgba(139, 92, 246, 0.15);
}

.search-btn {
    background: linear-gradient(135deg, #7c3aed, #6d28d9);
    color: white;
    border: none;
    padding: 13px 21px;
    border-radius: 9px;
    cursor: pointer;
    font-size: 14px;
    font-weight: 600;
    transition: 0.3s;
}

.search-btn:hover {
    background: linear-gradient(135deg, #8b5cf6, #7c3aed);
    transform: translateY(-2px);
    box-shadow: 0 6px 18px rgba(124, 58, 237, 0.3);
}

.clear-btn {
    background: rgba(100, 116, 139, 0.2);
    color: #cbd5e1;
    border: 1px solid rgba(148, 163, 184, 0.2);
    padding: 13px 20px;
    border-radius: 9px;
    cursor: pointer;
    font-size: 14px;
    font-weight: 600;
    transition: 0.3s;
}

.clear-btn:hover {
    background: rgba(6, 182, 212, 0.15);
    color: #67e8f9;
    border-color: #06b6d4;
}

.add-btn {
    background: linear-gradient(135deg, #0891b2, #0e7490);
    color: white;
    border: none;
    padding: 13px 22px;
    border-radius: 9px;
    cursor: pointer;
    font-size: 14px;
    font-weight: 600;
    box-shadow: 0 4px 15px rgba(6, 182, 212, 0.15);
    transition: 0.3s;
}

.add-btn:hover {
    background: linear-gradient(135deg, #06b6d4, #0891b2);
    transform: translateY(-2px);
    box-shadow: 0 7px 20px rgba(6, 182, 212, 0.3);
}

/* DEPARTMENT CARD */

.card {
    background: rgba(20, 27, 50, 0.82);
    backdrop-filter: blur(16px);
    -webkit-backdrop-filter: blur(16px);
    padding: 27px;
    border-radius: 16px;
    border: 1px solid rgba(139, 92, 246, 0.25);
    box-shadow: 0 15px 40px rgba(0, 0, 0, 0.25);
    transition: box-shadow 0.3s ease;
}

.card:hover {
    box-shadow: 0 18px 45px rgba(124, 58, 237, 0.12);
}

.card-heading {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 22px;
    flex-wrap: wrap;
    gap: 10px;
}

.card-heading h4 {
    color: #ffffff;
    font-size: 18px;
}

.card-heading p {
    color: #94a3b8;
    font-size: 13px;
    margin-top: 5px;
}

.records-icon {
    width: 42px;
    height: 42px;
    border-radius: 10px;
    background: rgba(124, 58, 237, 0.15);
    color: #a78bfa;
    border: 1px solid rgba(139, 92, 246, 0.25);
    display: flex;
    justify-content: center;
    align-items: center;
    font-size: 19px;
}

/* TABLE */

.table-wrapper {
    width: 100%;
    overflow-x: auto;
    border-radius: 10px;
}

.department-table {
    width: 100%;
    border-collapse: collapse;
    min-width: 600px;
    background: transparent;
}

.department-table th {
    background: rgba(124, 58, 237, 0.18);
    color: #c4b5fd;
    padding: 17px 18px;
    text-align: left;
    font-size: 13px;
    font-weight: 700;
    border-bottom: 1px solid rgba(139, 92, 246, 0.3);
    white-space: nowrap;
}

.department-table td {
    padding: 17px 18px;
    border-bottom: 1px solid rgba(148, 163, 184, 0.12);
    color: #cbd5e1;
    font-size: 14px;
}

.department-table tr {
    transition: background 0.25s ease;
}

.department-table tr:hover td {
    background: rgba(6, 182, 212, 0.07);
}

.department-table tr:last-child td {
    border-bottom: none;
}

/* ACTION BUTTONS */

.edit-btn {
    display: inline-block;
    background: rgba(6, 182, 212, 0.13);
    color: #67e8f9;
    padding: 8px 13px;
    border: 1px solid rgba(6, 182, 212, 0.2);
    border-radius: 7px;
    font-size: 12px;
    font-weight: 700;
    text-decoration: none;
    cursor: pointer;
    transition: 0.25s;
}

.edit-btn:hover {
    background: rgba(6, 182, 212, 0.25);
    color: #a5f3fc;
    transform: translateY(-2px);
}

.delete-btn {
    display: inline-block;
    background: rgba(220, 38, 38, 0.13);
    color: #fca5a5;
    padding: 8px 13px;
    border: 1px solid rgba(239, 68, 68, 0.2);
    border-radius: 7px;
    font-size: 12px;
    font-weight: 700;
    text-decoration: none;
    cursor: pointer;
    transition: 0.25s;
}

.delete-btn:hover {
    background: rgba(220, 38, 38, 0.25);
    color: #fecaca;
    transform: translateY(-2px);
}

/* BACK LINK */

.back-link {
    display: inline-flex;
    align-items: center;
    gap: 9px;
    margin-top: 27px;
    color: #67e8f9;
    text-decoration: none;
    font-size: 14px;
    font-weight: 700;
    transition: 0.2s;
}

.back-link:hover {
    color: #a5f3fc;
    transform: translateX(-3px);
}

.footer {
    text-align: center;
    color: #64748b;
    font-size: 12px;
    padding: 20px;
    margin-top: 20px;
}

/* RESPONSIVE DESIGN */

@media (max-width: 768px) {

    .header {
        padding: 22px;
    }

    .container {
        padding: 25px 18px;
    }

    .top-section {
        align-items: stretch;
        flex-direction: column;
    }

    .search-section {
        width: 100%;
    }

    .search-wrapper {
        width: 100%;
    }

    .search-box {
        width: 100%;
    }

    .search-btn,
    .clear-btn {
        flex: 1;
    }

    .add-btn {
        width: 100%;
    }

    .card {
        padding: 18px;
    }

    .admin-badge {
        display: none;
    }
}

@media (max-width: 480px) {

    .header-left {
        gap: 12px;
    }

    .header-icon {
        width: 45px;
        height: 45px;
        font-size: 20px;
    }

    .header h2 {
        font-size: 18px;
    }

    .page-intro h3 {
        font-size: 21px;
    }

    .search-section {
        gap: 8px;
    }

    .search-btn,
    .clear-btn {
        padding: 12px 14px;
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
                <i class="fas fa-building"></i>
            </div>

            <div>
                <h2>MANAGE DEPARTMENTS</h2>
                <p>Student Management System</p>
            </div>

        </div>

        <div class="admin-badge">
            <i class="fas fa-user-shield"></i>
            Admin Panel
        </div>

    </div>


    <div class="container">

        <!-- PAGE INTRODUCTION -->

        <div class="page-intro">

            <h3>Department Management</h3>

            <p>
                View, search, add, update and manage all available departments.
            </p>

        </div>


        <!-- SEARCH AND ADD SECTION -->

        <div class="top-section">

            <div class="search-section">

                <div class="search-wrapper">

                    <i class="fas fa-search search-icon"></i>

                    <asp:TextBox ID="txtSearch"
                        runat="server"
                        CssClass="search-box"
                        placeholder="Search department name">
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


            <asp:Button ID="btnAddDepartment"
                runat="server"
                Text="+ Add New Department"
                CssClass="add-btn"
                OnClick="btnAddDepartment_Click" />

        </div>


        <!-- DEPARTMENT RECORDS CARD -->

        <div class="card">

            <div class="card-heading">

                <div>
                    <h4>
                        <i class="fas fa-list-ul"></i>
                        &nbsp; Department Records
                    </h4>

                    <p>All registered departments in the system</p>
                </div>

                <div class="records-icon">
                    <i class="fas fa-building"></i>
                </div>

            </div>


            <div class="table-wrapper">

                <asp:GridView ID="gvDepartments"
                    runat="server"
                    AutoGenerateColumns="False"
                    CssClass="department-table"
                    GridLines="None"
                    DataKeyNames="DepartmentID"
                    OnRowCommand="gvDepartments_RowCommand"
                    ShowHeaderWhenEmpty="True"
                    EmptyDataText="No department records found."
                    Width="100%">

                    <Columns>

                        <asp:BoundField
                            DataField="DepartmentID"
                            HeaderText="Department ID" />

                        <asp:BoundField
                            DataField="DepartmentName"
                            HeaderText="Department Name" />

                        <asp:TemplateField HeaderText="Actions">

                            <ItemTemplate>

                                <asp:LinkButton ID="btnEdit"
                                    runat="server"
                                    Text="Edit"
                                    CssClass="edit-btn"
                                    CommandName="EditDepartment"
                                    CommandArgument='<%# Eval("DepartmentID") %>'
                                    CausesValidation="False">
                                </asp:LinkButton>

                                &nbsp;

                                <asp:LinkButton ID="btnDelete"
                                    runat="server"
                                    Text="Delete"
                                    CssClass="delete-btn"
                                    CommandName="DeleteDepartment"
                                    CommandArgument='<%# Eval("DepartmentID") %>'
                                    CausesValidation="False">
                                </asp:LinkButton>

                            </ItemTemplate>

                        </asp:TemplateField>

                    </Columns>

                </asp:GridView>

            </div>

        </div>


        <!-- BACK TO DASHBOARD -->

        <a href="../Dashboard.aspx" class="back-link">
            <i class="fas fa-arrow-left"></i>
            Back to Dashboard
        </a>


        <div class="footer">
            Student Management System &copy; 2026. All Rights Reserved.
        </div>

    </div>

</form>

</body>
</html>