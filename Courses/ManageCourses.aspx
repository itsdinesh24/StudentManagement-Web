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
            background: #F4F7F6;
            color: #263238;
        }

        /* HEADER */

        .header {
            background: linear-gradient(120deg, #172B27, #23483D);
            color: white;
            padding: 25px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.10);
        }

        .header-left {
            display: flex;
            align-items: center;
            gap: 16px;
        }

        .header-icon {
            width: 55px;
            height: 55px;
            background: rgba(5,150,105,0.25);
            border: 1px solid rgba(255,255,255,0.15);
            border-radius: 14px;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 25px;
            color: #6EE7B7;
        }

        .header h2 {
            font-size: 23px;
            letter-spacing: 0.5px;
            margin-bottom: 5px;
        }

        .header p {
            color: #C5DDD2;
            font-size: 13px;
        }

        .admin-badge {
            background: rgba(255,255,255,0.10);
            border: 1px solid rgba(255,255,255,0.15);
            padding: 10px 16px;
            border-radius: 25px;
            font-size: 13px;
            color: #E5F5EC;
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
            color: #172B27;
            margin-bottom: 7px;
        }

        .page-intro p {
            color: #718078;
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
            color: #84938C;
        }

        .search-box {
            width: 320px;
            padding: 13px 15px 13px 42px;
            border: 1px solid #DCE5E0;
            border-radius: 9px;
            outline: none;
            font-size: 14px;
            background: white;
            transition: 0.3s;
        }

        .search-box:focus {
            border-color: #059669;
            box-shadow: 0 0 0 3px rgba(5,150,105,0.10);
        }

        .search-btn {
            background: #059669;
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
            background: #047857;
            transform: translateY(-1px);
        }

        .clear-btn {
            background: #E8EEEB;
            color: #42534B;
            border: none;
            padding: 13px 20px;
            border-radius: 9px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 600;
            transition: 0.3s;
        }

        .clear-btn:hover {
            background: #DCE5E0;
        }

        .add-btn {
            background: linear-gradient(135deg, #059669, #047857);
            color: white;
            border: none;
            padding: 13px 22px;
            border-radius: 9px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 600;
            box-shadow: 0 4px 10px rgba(5,150,105,0.18);
            transition: 0.3s;
        }

        .add-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(5,150,105,0.25);
        }

        /* COURSE CARD */

        .card {
            background: white;
            padding: 27px;
            border-radius: 14px;
            box-shadow: 0 4px 18px rgba(0,0,0,0.045);
            border: 1px solid #EDF1EF;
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
            color: #172B27;
            font-size: 18px;
        }

        .card-heading p {
            color: #87958E;
            font-size: 13px;
            margin-top: 5px;
        }

        .records-icon {
            width: 42px;
            height: 42px;
            border-radius: 10px;
            background: #E7F7EF;
            color: #059669;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 19px;
        }

        /* TABLE */

        .table-wrapper {
            width: 100%;
            overflow-x: auto;
        }

        .course-table {
            width: 100%;
            border-collapse: collapse;
            min-width: 650px;
        }

        .course-table th {
            background: #EAF6F0;
            color: #23483D;
            padding: 17px 18px;
            text-align: left;
            font-size: 13px;
            font-weight: 700;
            border-bottom: 2px solid #D4E9DE;
            white-space: nowrap;
        }

        .course-table td {
            padding: 17px 18px;
            border-bottom: 1px solid #EDF1EF;
            color: #4B5B53;
            font-size: 14px;
        }

        .course-table tr:hover td {
            background: #F7FBF8;
        }

        .course-table tr:last-child td {
            border-bottom: none;
        }

        /* ACTION BUTTONS */

        .edit-btn {
            display: inline-block;
            background: #E7F7EF;
            color: #047857;
            padding: 8px 13px;
            border-radius: 7px;
            font-size: 12px;
            font-weight: 700;
            text-decoration: none;
            cursor: pointer;
            transition: 0.2s;
        }

        .edit-btn:hover {
            background: #C9F0DC;
            color: #065F46;
        }

        .delete-btn {
            display: inline-block;
            background: #FEECEC;
            color: #DC2626;
            padding: 8px 13px;
            border-radius: 7px;
            font-size: 12px;
            font-weight: 700;
            text-decoration: none;
            cursor: pointer;
            transition: 0.2s;
        }

        .delete-btn:hover {
            background: #FCDADA;
            color: #B91C1C;
        }

        /* BACK LINK */

        .back-link {
            display: inline-flex;
            align-items: center;
            gap: 9px;
            margin-top: 27px;
            color: #059669;
            text-decoration: none;
            font-size: 14px;
            font-weight: 700;
            transition: 0.2s;
        }

        .back-link:hover {
            color: #047857;
            transform: translateX(-3px);
        }

        .footer {
            text-align: center;
            color: #98A49E;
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