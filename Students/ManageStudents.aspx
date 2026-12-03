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

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', sans-serif;
        }

        body {
            background: #F4F7F6;
            color: #263238;
        }

        /* HEADER */

        .header {
            background: #172B27;
            padding: 25px 40px;
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }

        .header-left {
            display: flex;
            align-items: center;
            gap: 16px;
        }

        .header-icon {
            width: 52px;
            height: 52px;
            background: #059669;
            border-radius: 13px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
        }

        .header h1 {
            font-size: 23px;
            margin-bottom: 5px;
        }

        .header p {
            color: #A7B8B0;
            font-size: 13px;
        }

        .header-badge {
            background: #203A32;
            color: #6EE7B7;
            padding: 10px 17px;
            border-radius: 8px;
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
            font-size: 23px;
            color: #172B27;
            margin-bottom: 7px;
        }

        .page-intro p {
            color: #84918B;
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
            color: #9CA3AF;
        }

        .search-box {
            width: 310px;
            height: 46px;
            padding: 10px 15px 10px 42px;
            border: 1px solid #E2E8E5;
            border-radius: 9px;
            outline: none;
            background: white;
            font-size: 13px;
        }

        .search-box:focus {
            border-color: #059669;
            box-shadow: 0 0 0 3px rgba(5,150,105,0.08);
        }

        /* BUTTONS */

        .search-btn,
        .clear-btn,
        .add-btn {
            height: 46px;
            padding: 0 20px;
            border: none;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.3s;
        }

        .search-btn {
            background: #E8F5EF;
            color: #047857;
        }

        .search-btn:hover {
            background: #D1FAE5;
        }

        .clear-btn {
            background: #E5E7EB;
            color: #475569;
        }

        .clear-btn:hover {
            background: #D1D5DB;
        }

        .add-btn {
            background: linear-gradient(120deg,#047857,#059669);
            color: white;
            box-shadow: 0 4px 12px rgba(5,150,105,0.16);
        }

        .add-btn:hover {
            background: #047857;
            transform: translateY(-2px);
        }

        /* TABLE CARD */

        .table-card {
            background: white;
            padding: 28px;
            border-radius: 14px;
            border: 1px solid #EDF1EF;
            box-shadow: 0 4px 18px rgba(0,0,0,0.035);
            overflow-x: auto;
        }

        .table-heading {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
        }

        .table-heading h2 {
            font-size: 18px;
            color: #172B27;
        }

        .table-heading p {
            color: #9CA3AF;
            font-size: 12px;
            margin-top: 5px;
        }

        .table-heading i {
            color: #059669;
            margin-right: 8px;
        }

        /* GRIDVIEW */

        .student-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
            min-width: 850px;
        }

        .student-table th {
            background: #E8F5EF;
            color: #047857;
            padding: 17px 15px;
            text-align: left;
            font-size: 12px;
            font-weight: 700;
            white-space: nowrap;
        }

        .student-table th:first-child {
            border-radius: 8px 0 0 0;
        }

        .student-table th:last-child {
            border-radius: 0 8px 0 0;
        }

        .student-table td {
            padding: 17px 15px;
            border-bottom: 1px solid #EDF1EF;
            color: #475569;
            font-size: 13px;
        }

        .student-table tr:hover td {
            background: #F8FAF9;
        }

        /* EDIT BUTTON */

        .edit-btn {
            display: inline-block;
            background: #E8F5EF;
            color: #047857;
            padding: 7px 12px;
            border-radius: 6px;
            font-size: 12px;
            font-weight: 600;
            text-decoration: none;
            cursor: pointer;
            transition: 0.3s;
        }

        .edit-btn:hover {
            background: #D1FAE5;
            color: #065F46;
        }

        /* DELETE BUTTON */

        .delete-btn {
            display: inline-block;
            background: #FEF2F2;
            color: #DC2626;
            padding: 7px 12px;
            border-radius: 6px;
            font-size: 12px;
            font-weight: 600;
            text-decoration: none;
            cursor: pointer;
            transition: 0.3s;
        }

        .delete-btn:hover {
            background: #FEE2E2;
            color: #B91C1C;
        }

        /* BACK BUTTON */

        .back-link {
            display: inline-flex;
            align-items: center;
            gap: 9px;
            margin-top: 27px;
            color: #059669;
            text-decoration: none;
            font-size: 13px;
            font-weight: 600;
            transition: 0.3s;
        }

        .back-link:hover {
            color: #047857;
            transform: translateX(-3px);
        }

        /* FOOTER */

        .footer {
            text-align: center;
            padding: 30px 10px 10px;
            color: #9CA3AF;
            font-size: 12px;
        }

        /* RESPONSIVE */

        @media(max-width: 750px) {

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

        @media(max-width: 480px) {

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