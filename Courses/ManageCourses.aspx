<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="ManageCourses.aspx.cs"
    Inherits="StudentManagementWeb.Courses.ManageCourses" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Manage Courses - Student Management System</title>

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
    background:
        radial-gradient(circle at 10% 10%, rgba(124, 58, 237, 0.18), transparent 35%),
        radial-gradient(circle at 90% 85%, rgba(6, 182, 212, 0.13), transparent 35%),
        #080d1b;
    color: #e5e7eb;
}

/* HEADER */

.header {
    background: rgba(17, 24, 45, 0.85);
    color: white;
    padding: 25px 40px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 15px;
    border-bottom: 1px solid rgba(148, 163, 184, 0.15);
    box-shadow: 0 5px 25px rgba(0,0,0,0.25);
    backdrop-filter: blur(15px);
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
    border: 1px solid rgba(167, 139, 250, 0.3);
    border-radius: 14px;
    display: flex;
    justify-content: center;
    align-items: center;
    font-size: 25px;
    color: #a78bfa;
}

.header h2 {
    font-size: 23px;
    letter-spacing: 0.5px;
    margin-bottom: 5px;
    color: #c4b5fd;
}

.header p {
    color: #94a3b8;
    font-size: 13px;
}

.admin-badge {
    background: rgba(6, 182, 212, 0.10);
    border: 1px solid rgba(6, 182, 212, 0.25);
    padding: 10px 16px;
    border-radius: 25px;
    font-size: 13px;
    color: #67e8f9;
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
    color: #f1f5f9;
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
    color: #94a3b8;
}

.search-box {
    width: 320px;
    padding: 13px 15px 13px 42px;
    border: 1px solid rgba(148, 163, 184, 0.22);
    border-radius: 9px;
    outline: none;
    font-size: 14px;
    background: rgba(15, 23, 42, 0.85);
    color: #f1f5f9;
    transition: all 0.3s ease;
}

.search-box::placeholder {
    color: #64748b;
}

.search-box:focus {
    border-color: #8b5cf6;
    box-shadow: 0 0 0 3px rgba(139, 92, 246, 0.15);
}

.search-btn {
    background: linear-gradient(135deg, #7c3aed, #4f46e5);
    color: white;
    border: none;
    padding: 13px 21px;
    border-radius: 9px;
    cursor: pointer;
    font-size: 14px;
    font-weight: 600;
    transition: all 0.3s ease;
}

.search-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 6px 18px rgba(124, 58, 237, 0.35);
}

.clear-btn {
    background: rgba(148, 163, 184, 0.12);
    color: #cbd5e1;
    border: 1px solid rgba(148, 163, 184, 0.18);
    padding: 13px 20px;
    border-radius: 9px;
    cursor: pointer;
    font-size: 14px;
    font-weight: 600;
    transition: 0.3s;
}

.clear-btn:hover {
    background: rgba(148, 163, 184, 0.22);
}

.add-btn {
    background: linear-gradient(135deg, #06b6d4, #0891b2);
    color: white;
    border: none;
    padding: 13px 22px;
    border-radius: 9px;
    cursor: pointer;
    font-size: 14px;
    font-weight: 700;
    box-shadow: 0 4px 15px rgba(6, 182, 212, 0.18);
    transition: all 0.3s ease;
}

.add-btn:hover {
    transform: translateY(-3px);
    box-shadow: 0 7px 22px rgba(6, 182, 212, 0.35);
}

/* COURSE CARD */

.card {
    background: rgba(20, 27, 49, 0.78);
    padding: 27px;
    border-radius: 16px;
    box-shadow: 0 12px 35px rgba(0,0,0,0.28);
    border: 1px solid rgba(148, 163, 184, 0.16);
    backdrop-filter: blur(18px);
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
    color: #e2e8f0;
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

.course-table {
    width: 100%;
    border-collapse: collapse;
    min-width: 650px;
}

.course-table th {
    background: rgba(124, 58, 237, 0.17);
    color: #c4b5fd;
    padding: 17px 18px;
    text-align: left;
    font-size: 13px;
    font-weight: 700;
    border-bottom: 1px solid rgba(167, 139, 250, 0.25);
    white-space: nowrap;
}

.course-table td {
    padding: 17px 18px;
    border-bottom: 1px solid rgba(148, 163, 184, 0.12);
    color: #cbd5e1;
    font-size: 14px;
}

.course-table tr {
    transition: background 0.25s ease;
}

.course-table tr:hover td {
    background: rgba(124, 58, 237, 0.09);
}

.course-table tr:last-child td {
    border-bottom: none;
}

/* ACTION BUTTONS */

.edit-btn {
    display: inline-block;
    background: rgba(6, 182, 212, 0.13);
    color: #67e8f9;
    padding: 8px 13px;
    border: 1px solid rgba(6, 182, 212, 0.20);
    border-radius: 7px;
    font-size: 12px;
    font-weight: 700;
    text-decoration: none;
    cursor: pointer;
    transition: 0.3s;
}

.edit-btn:hover {
    background: rgba(6, 182, 212, 0.25);
    transform: translateY(-2px);
}

.delete-btn {
    display: inline-block;
    background: rgba(239, 68, 68, 0.13);
    color: #fca5a5;
    padding: 8px 13px;
    border: 1px solid rgba(239, 68, 68, 0.20);
    border-radius: 7px;
    font-size: 12px;
    font-weight: 700;
    text-decoration: none;
    cursor: pointer;
    transition: 0.3s;
}

.delete-btn:hover {
    background: rgba(239, 68, 68, 0.25);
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
    transition: 0.3s;
}

.back-link:hover {
    color: #a78bfa;
    transform: translateX(-3px);
}

/* FOOTER */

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

    </style>
</head>

<body>

<form id="form1" runat="server">

    <!-- HEADER -->

    <div class="header">

        <div class="header-left">

            <div class="header-icon">
                <i class="fas fa-book-open"></i>
            </div>

            <div>
                <h2>MANAGE COURSES</h2>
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

            <h3>Course Management</h3>

            <p>
                View, search, add, update and manage all available courses.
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
                        placeholder="Search by course name or duration">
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


            <asp:Button ID="btnAddCourse"
                runat="server"
                Text="+ Add New Course"
                CssClass="add-btn"
                OnClick="btnAddCourse_Click" />

        </div>


        <!-- COURSE RECORDS CARD -->

        <div class="card">

            <div class="card-heading">

                <div>
                    <h4>
                        <i class="fas fa-list-ul"></i>
                        &nbsp; Course Records
                    </h4>

                    <p>All registered courses in the system</p>
                </div>

                <div class="records-icon">
                    <i class="fas fa-book"></i>
                </div>

            </div>


            <div class="table-wrapper">

                <asp:GridView ID="gvCourses"
                    runat="server"
                    AutoGenerateColumns="False"
                    DataKeyNames="CourseID"
                    OnRowCommand="gvCourses_RowCommand"
                    CssClass="course-table"
                    GridLines="None"
                    ShowHeaderWhenEmpty="True"
                    EmptyDataText="No course records found."
                    Width="100%">

                    <Columns>

                        <asp:BoundField
                            DataField="CourseID"
                            HeaderText="Course ID" />

                        <asp:BoundField
                            DataField="CourseName"
                            HeaderText="Course Name" />

                        <asp:BoundField
                            DataField="Duration"
                            HeaderText="Duration" />

                        <asp:TemplateField HeaderText="Actions">

                            <ItemTemplate>

                                <asp:LinkButton ID="btnEdit"
                                    runat="server"
                                    Text="Edit"
                                    CssClass="edit-btn"
                                    CommandName="EditCourse"
                                    CommandArgument='<%# Eval("CourseID") %>'
                                    CausesValidation="False">
                                </asp:LinkButton>

                                &nbsp;

                                <asp:LinkButton ID="btnDelete"
                                    runat="server"
                                    Text="Delete"
                                    CssClass="delete-btn"
                                    CommandName="DeleteCourse"
                                    CommandArgument='<%# Eval("CourseID") %>'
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