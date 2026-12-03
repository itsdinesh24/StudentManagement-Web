<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Dashboard.aspx.cs"
    Inherits="StudentManagementWeb.Dashboard" %>

<!DOCTYPE html>
<html>
<head runat="server">

    <title>Dashboard | Student Management System</title>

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

        .main-container {
            display: flex;
            min-height: 100vh;
        }

        /* SIDEBAR */

        .sidebar {
            width: 260px;
            min-height: 100vh;
            background: #172B27;
            color: white;
            padding: 25px 16px;
            flex-shrink: 0;
        }

        .logo {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 12px 10px 30px;
            border-bottom: 1px solid #344B43;
        }

        .logo-icon {
            width: 45px;
            height: 45px;
            background: #059669;
            border-radius: 12px;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 21px;
        }

        .logo h2 {
            font-size: 17px;
            line-height: 1.4;
        }

        .logo span {
            display: block;
            font-size: 11px;
            color: #A7B8B0;
            font-weight: normal;
        }

        .menu-title {
            color: #8FA59B;
            font-size: 11px;
            letter-spacing: 1.2px;
            margin: 32px 12px 15px;
            text-transform: uppercase;
            font-weight: bold;
        }

        .menu a {
            display: flex;
            align-items: center;
            gap: 14px;
            text-decoration: none;
            color: #C9D5CF;
            padding: 14px 15px;
            margin-bottom: 8px;
            border-radius: 9px;
            font-size: 14px;
            transition: 0.3s;
        }

        .menu a i {
            width: 20px;
            font-size: 16px;
        }

        .menu a:hover,
        .menu a.active {
            background: #059669;
            color: white;
            transform: translateX(4px);
        }

        .sidebar-footer {
            margin-top: 100px;
            padding: 15px;
            background: #203A32;
            border-radius: 10px;
        }

        .sidebar-footer p {
            color: #A7B8B0;
            font-size: 12px;
        }

        .sidebar-footer h4 {
            margin-top: 6px;
            font-size: 14px;
        }

        /* MAIN CONTENT */

        .content {
            flex: 1;
            padding: 30px 35px;
            min-width: 0;
        }

        /* TOPBAR */

        .topbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }

        .topbar h2 {
            font-size: 24px;
            color: #172B27;
        }

        .topbar p {
            font-size: 13px;
            color: #84918B;
            margin-top: 5px;
        }

        .user-info {
            display: flex;
            align-items: center;
            gap: 12px;
            background: white;
            padding: 10px 17px;
            border-radius: 10px;
            box-shadow: 0 3px 12px rgba(0,0,0,0.04);
        }

        .user-avatar {
            width: 38px;
            height: 38px;
            border-radius: 50%;
            background: #D1FAE5;
            color: #047857;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
        }

        .user-info h4 {
            font-size: 13px;
        }

        .user-info span {
            font-size: 11px;
            color: #84918B;
        }

        /* WELCOME BANNER */

        .welcome-banner {
            background: linear-gradient(120deg, #047857, #059669, #10B981);
            border-radius: 16px;
            padding: 35px;
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: relative;
            overflow: hidden;
            margin-bottom: 32px;
            box-shadow: 0 8px 25px rgba(5,150,105,0.18);
        }

        .welcome-banner::after {
            content: "";
            position: absolute;
            width: 230px;
            height: 230px;
            border-radius: 50%;
            background: rgba(255,255,255,0.08);
            right: 80px;
            top: -100px;
        }

        .welcome-banner::before {
            content: "";
            position: absolute;
            width: 170px;
            height: 170px;
            border-radius: 50%;
            background: rgba(255,255,255,0.08);
            right: -30px;
            bottom: -100px;
        }

        .welcome-text {
            position: relative;
            z-index: 1;
        }

        .welcome-text h1 {
            font-size: 27px;
            margin-bottom: 10px;
        }

        .welcome-text p {
            font-size: 14px;
            color: #D1FAE5;
            line-height: 1.7;
        }

        .welcome-icon {
            font-size: 75px;
            color: rgba(255,255,255,0.25);
            margin-right: 35px;
            position: relative;
            z-index: 1;
        }

        /* SECTION HEADING */

        .section-heading {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .section-heading h2 {
            font-size: 19px;
            color: #172B27;
        }

        .section-heading p {
            font-size: 12px;
            color: #84918B;
            margin-top: 5px;
        }

        /* STATISTICS CARDS */

        .cards {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 22px;
            margin-bottom: 35px;
        }

        .card {
            background: white;
            padding: 24px;
            border-radius: 13px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.035);
            transition: 0.3s;
            border: 1px solid #EDF1EF;
        }

        .card:hover {
            transform: translateY(-6px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.07);
        }

        .card-top {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .card-icon {
            width: 48px;
            height: 48px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
        }

        .student-icon {
            background: #D1FAE5;
            color: #059669;
        }

        .course-icon {
            background: #DBEAFE;
            color: #2563EB;
        }

        .department-icon {
            background: #FEF3C7;
            color: #D97706;
        }

        .card-label {
            font-size: 14px;
            color: #84918B;
            font-weight: 500;
        }

        .card h1 {
            font-size: 32px;
            color: #172B27;
            margin-bottom: 8px;
        }

        .card-description {
            color: #9CA3AF;
            font-size: 12px;
        }

        /* QUICK ACTIONS */

        .quick-actions {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 18px;
            margin-bottom: 35px;
        }

        .action-card {
            background: white;
            padding: 20px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            gap: 15px;
            text-decoration: none;
            color: #263238;
            border: 1px solid #EDF1EF;
            transition: 0.3s;
        }

        .action-card:hover {
            border-color: #059669;
            transform: translateY(-4px);
            box-shadow: 0 7px 18px rgba(0,0,0,0.05);
        }

        .action-icon {
            width: 43px;
            height: 43px;
            border-radius: 10px;
            background: #E8F5EF;
            color: #059669;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 18px;
        }

        .action-card h4 {
            font-size: 13px;
            margin-bottom: 5px;
        }

        .action-card p {
            font-size: 11px;
            color: #9CA3AF;
        }

        /* RECENT STUDENTS */

        .recent-section {
            background: white;
            padding: 25px;
            border-radius: 13px;
            border: 1px solid #EDF1EF;
            box-shadow: 0 4px 15px rgba(0,0,0,0.035);
        }

        .recent-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .recent-header h3 {
            font-size: 18px;
            color: #172B27;
        }

        .view-all {
            color: #059669;
            font-size: 13px;
            text-decoration: none;
            font-weight: 600;
        }

        .view-all:hover {
            text-decoration: underline;
        }

        .empty-state {
            text-align: center;
            padding: 35px 15px;
            background: #F8FAF9;
            border-radius: 10px;
        }

        .empty-state i {
            font-size: 35px;
            color: #A7B8B0;
            margin-bottom: 12px;
        }

        .empty-state h4 {
            color: #475569;
            margin-bottom: 7px;
        }

        .empty-state p {
            color: #9CA3AF;
            font-size: 13px;
        }

        /* FOOTER */

        .footer {
            text-align: center;
            padding: 25px 10px 10px;
            color: #9CA3AF;
            font-size: 12px;
        }
        .recent-table {
    width: 100%;
    border-collapse: collapse;
    font-size: 13px;
}

.recent-table th {
    background: #E8F5EF;
    color: #047857;
    padding: 15px;
    text-align: left;
    font-weight: 600;
}

.recent-table td {
    padding: 15px;
    border-bottom: 1px solid #EDF1EF;
    color: #475569;
}

.recent-table tr:hover td {
    background: #F8FAF9;
}

.recent-table tr:last-child td {
    border-bottom: none;
}

        /* RESPONSIVE */

        @media(max-width: 1100px) {

            .cards {
                grid-template-columns: repeat(2, 1fr);
            }

            .quick-actions {
                grid-template-columns: 1fr;
            }

        }

        @media(max-width: 750px) {

            .main-container {
                flex-direction: column;
            }

            .sidebar {
                width: 100%;
                min-height: auto;
            }

            .sidebar-footer {
                margin-top: 20px;
            }

            .content {
                padding: 22px;
            }

            .cards {
                grid-template-columns: 1fr;
            }

            .welcome-banner {
                padding: 25px;
            }

            .welcome-text h1 {
                font-size: 21px;
            }

            .welcome-icon {
                font-size: 45px;
                margin-right: 5px;
            }

        }

        @media(max-width: 480px) {

            .topbar {
                align-items: flex-start;
                flex-direction: column;
                gap: 15px;
            }

            .welcome-icon {
                display: none;
            }

            .content {
                padding: 15px;
            }

        }

    </style>

</head>

<body>

<form id="form1" runat="server">

    <div class="main-container">

        <!-- SIDEBAR -->

        <aside class="sidebar">

            <div class="logo">

                <div class="logo-icon">
                    <i class="fas fa-graduation-cap"></i>
                </div>

                <h2>
                    Student Management
                    <span>ADMIN PANEL</span>
                </h2>

            </div>

            <div class="menu-title">Main Menu</div>

            <div class="menu">

                <a href="Dashboard.aspx" class="active">
                    <i class="fas fa-house"></i>
                    Dashboard
                </a>

                <a href="Students/ManageStudents.aspx">
                    <i class="fas fa-user-graduate"></i>
                    Manage Students
                </a>

                <a href="Courses/ManageCourses.aspx">
                    <i class="fas fa-book-open"></i>
                    Manage Courses
                </a>

                <a href="Departments/ManageDepartments.aspx">
                    <i class="fas fa-building"></i>
                    Manage Departments
                </a>

                <a href="Account/Logout.aspx">
                    <i class="fas fa-right-from-bracket"></i>
                    Logout
                </a>

            </div>

            <div class="sidebar-footer">

                <p>Logged in as</p>

                <h4>
                    <i class="fas fa-user-shield"></i>
                    Administrator
                </h4>

            </div>

        </aside>


        <!-- MAIN CONTENT -->

        <main class="content">

            <!-- TOPBAR -->

            <div class="topbar">

                <div>
                    <h2>Dashboard Overview</h2>
                    <p>Welcome back! Here's what's happening today.</p>
                </div>

                <div class="user-info">

                    <div class="user-avatar">
                        A
                    </div>

                    <div>
                        <h4>Admin</h4>
                        <span>Administrator</span>
                    </div>

                </div>

            </div>


            <!-- WELCOME BANNER -->

            <div class="welcome-banner">

                <div class="welcome-text">

                    <h1>Welcome to Student Management! 👋</h1>

                    <p>
                        Manage your students, courses and departments
                        efficiently from one place.
                        <br />
                        Your academic administration starts here.
                    </p>

                </div>

                <div class="welcome-icon">
                    <i class="fas fa-graduation-cap"></i>
                </div>

            </div>


            <!-- STATISTICS -->

            <div class="section-heading">

                <div>
                    <h2>Overview Statistics</h2>
                    <p>A quick summary of your academic records.</p>
                </div>

            </div>


            <div class="cards">

                <!-- STUDENTS -->

                <div class="card">

                    <div class="card-top">

                        <span class="card-label">
                            Total Students
                        </span>

                        <div class="card-icon student-icon">
                            <i class="fas fa-user-graduate"></i>
                        </div>

                    </div>

                    <h1>
                        <asp:Label
                            ID="lblTotalStudents"
                            runat="server"
                            Text="0">
                        </asp:Label>
                    </h1>

                    <p class="card-description">
                        Registered student records
                    </p>

                </div>


                <!-- COURSES -->

                <div class="card">

                    <div class="card-top">

                        <span class="card-label">
                            Total Courses
                        </span>

                        <div class="card-icon course-icon">
                            <i class="fas fa-book-open"></i>
                        </div>

                    </div>

                    <h1>
                        <asp:Label
                            ID="lblTotalCourses"
                            runat="server"
                            Text="0">
                        </asp:Label>
                    </h1>

                    <p class="card-description">
                        Available academic courses
                    </p>

                </div>


                <!-- DEPARTMENTS -->

                <div class="card">

                    <div class="card-top">

                        <span class="card-label">
                            Total Departments
                        </span>

                        <div class="card-icon department-icon">
                            <i class="fas fa-building"></i>
                        </div>

                    </div>

                    <h1>
                        <asp:Label
                            ID="lblTotalDepartments"
                            runat="server"
                            Text="0">
                        </asp:Label>
                    </h1>

                    <p class="card-description">
                        Active academic departments
                    </p>

                </div>

            </div>


            <!-- QUICK ACTIONS -->

            <div class="section-heading">

                <div>
                    <h2>Quick Actions</h2>
                    <p>Quickly access your management modules.</p>
                </div>

            </div>


            <div class="quick-actions">

                <a href="Students/ManageStudents.aspx"
                    class="action-card">

                    <div class="action-icon">
                        <i class="fas fa-user-plus"></i>
                    </div>

                    <div>
                        <h4>Manage Students</h4>
                        <p>Add, edit and manage student records</p>
                    </div>

                </a>


                <a href="Courses/ManageCourses.aspx"
                    class="action-card">

                    <div class="action-icon">
                        <i class="fas fa-book"></i>
                    </div>

                    <div>
                        <h4>Manage Courses</h4>
                        <p>View and organize academic courses</p>
                    </div>

                </a>


                <a href="Departments/ManageDepartments.aspx"
                    class="action-card">

                    <div class="action-icon">
                        <i class="fas fa-building"></i>
                    </div>

                    <div>
                        <h4>Manage Departments</h4>
                        <p>Organize academic departments</p>
                    </div>

                </a>

            </div>


            <!-- RECENT STUDENTS -->

            <div class="recent-section">

                <div class="recent-header">

                    <h3>
                        <i class="fas fa-clock"
                            style="color:#059669;margin-right:8px;">
                        </i>
                        Recent Students
                    </h3>

                    <a href="Students/ManageStudents.aspx"
                        class="view-all">
                        View All →
                    </a>

                </div>

                <asp:GridView ID="gvRecentStudents"
    runat="server"
    AutoGenerateColumns="False"
    CssClass="recent-table"
    GridLines="None"
    EmptyDataText="No student records available yet.">

    <Columns>

        <asp:BoundField
            DataField="StudentCode"
            HeaderText="Student ID" />

        <asp:BoundField
            DataField="StudentName"
            HeaderText="Student Name" />

        <asp:BoundField
            DataField="Email"
            HeaderText="Email Address" />

        <asp:BoundField
            DataField="DepartmentName"
            HeaderText="Department" />

        <asp:BoundField
            DataField="CourseName"
            HeaderText="Course" />

    </Columns>

</asp:GridView>

            </div>


            <!-- FOOTER -->

            <div class="footer">

                Student Management System
                &nbsp; | &nbsp;
                Admin Dashboard
                &nbsp; | &nbsp;
                © 2026

            </div>

        </main>

    </div>

</form>

</body>
</html>