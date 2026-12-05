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
:root {
    --bg: #0b1020;
    --sidebar: #10172b;
    --surface: #151e35;
    --surface-light: #1b2742;
    --purple: #8b5cf6;
    --cyan: #22d3ee;
    --text: #f1f5f9;
    --muted: #94a3b8;
    --border: rgba(148, 163, 184, 0.14);
}

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', sans-serif;
}

body {
    background: var(--bg);
    color: var(--text);
}

.main-container {
    display: flex;
    min-height: 100vh;
    background:
        radial-gradient(circle at 80% 10%, rgba(139,92,246,0.09), transparent 30%),
        radial-gradient(circle at 20% 90%, rgba(34,211,238,0.06), transparent 30%),
        var(--bg);
}

/* SIDEBAR */

.sidebar {
    width: 260px;
    min-height: 100vh;
    background: linear-gradient(180deg, #111a30, #0b1223);
    color: white;
    padding: 25px 16px;
    flex-shrink: 0;
    border-right: 1px solid var(--border);
    box-shadow: 5px 0 25px rgba(0,0,0,0.2);
}

.logo {
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 12px 10px 30px;
    border-bottom: 1px solid var(--border);
}

.logo-icon {
    width: 45px;
    height: 45px;
    background: linear-gradient(135deg, var(--purple), var(--cyan));
    border-radius: 13px;
    display: flex;
    justify-content: center;
    align-items: center;
    font-size: 21px;
    box-shadow: 0 5px 20px rgba(139,92,246,0.3);
}

.logo h2 {
    font-size: 17px;
    line-height: 1.4;
}

.logo span {
    display: block;
    font-size: 11px;
    color: var(--muted);
    font-weight: normal;
}

.menu-title {
    color: #71809d;
    font-size: 11px;
    letter-spacing: 1.5px;
    margin: 32px 12px 15px;
    text-transform: uppercase;
    font-weight: bold;
}

.menu a {
    display: flex;
    align-items: center;
    gap: 14px;
    text-decoration: none;
    color: #b8c4d9;
    padding: 14px 15px;
    margin-bottom: 8px;
    border-radius: 10px;
    font-size: 14px;
    transition: all 0.3s ease;
}

.menu a i {
    width: 20px;
    font-size: 16px;
}

.menu a:hover,
.menu a.active {
    background: linear-gradient(100deg, #7045d8, #326acb);
    color: white;
    transform: translateX(5px);
    box-shadow: 0 5px 20px rgba(112,69,216,0.3);
}

.sidebar-footer {
    margin-top: 100px;
    padding: 15px;
    background: rgba(255,255,255,0.05);
    border: 1px solid var(--border);
    border-radius: 12px;
}

.sidebar-footer p {
    color: var(--muted);
    font-size: 12px;
}

.sidebar-footer h4 {
    margin-top: 8px;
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
    font-size: 25px;
    color: #f8fafc;
}

.topbar p {
    font-size: 13px;
    color: var(--muted);
    margin-top: 6px;
}

.user-info {
    display: flex;
    align-items: center;
    gap: 12px;
    background: var(--surface);
    padding: 10px 17px;
    border-radius: 12px;
    border: 1px solid var(--border);
    box-shadow: 0 5px 20px rgba(0,0,0,0.15);
}

.user-avatar {
    width: 38px;
    height: 38px;
    border-radius: 50%;
    background: linear-gradient(135deg, var(--purple), var(--cyan));
    color: white;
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
    color: var(--muted);
}

/* WELCOME BANNER */

.welcome-banner {
    background: linear-gradient(115deg, #392477, #5733a8, #126c91);
    border: 1px solid rgba(255,255,255,0.12);
    border-radius: 18px;
    padding: 38px;
    color: white;
    display: flex;
    justify-content: space-between;
    align-items: center;
    position: relative;
    overflow: hidden;
    margin-bottom: 35px;
    box-shadow: 0 12px 35px rgba(94,53,177,0.25);
}

.welcome-banner::after {
    content: "";
    position: absolute;
    width: 250px;
    height: 250px;
    border-radius: 50%;
    background: rgba(255,255,255,0.07);
    right: 80px;
    top: -110px;
}

.welcome-banner::before {
    content: "";
    position: absolute;
    width: 180px;
    height: 180px;
    border-radius: 50%;
    background: rgba(34,211,238,0.13);
    right: -30px;
    bottom: -110px;
}

.welcome-text {
    position: relative;
    z-index: 1;
}

.welcome-text h1 {
    font-size: 27px;
    margin-bottom: 12px;
}

.welcome-text p {
    font-size: 14px;
    color: #e0e7ff;
    line-height: 1.8;
}

.welcome-icon {
    font-size: 80px;
    color: rgba(255,255,255,0.25);
    margin-right: 35px;
    position: relative;
    z-index: 1;
    animation: floatIcon 4s ease-in-out infinite;
}

@keyframes floatIcon {
    0%, 100% {
        transform: translateY(0);
    }
    50% {
        transform: translateY(-12px);
    }
}

/* SECTION HEADINGS */

.section-heading {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 20px;
}

.section-heading h2 {
    font-size: 19px;
    color: #f1f5f9;
}

.section-heading p {
    font-size: 12px;
    color: var(--muted);
    margin-top: 6px;
}

/* STATISTICS CARDS */

.cards {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 22px;
    margin-bottom: 35px;
}

.card {
    background: linear-gradient(145deg, #1b2742, #141d33);
    padding: 25px;
    border-radius: 16px;
    border: 1px solid var(--border);
    box-shadow: 0 8px 25px rgba(0,0,0,0.2);
    transition: all 0.35s ease;
    transform-style: preserve-3d;
    position: relative;
    overflow: hidden;
}

.card::before {
    content: "";
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 3px;
    background: linear-gradient(90deg, var(--purple), var(--cyan));
}

.card:hover {
    transform: perspective(1000px) translateY(-9px) rotateX(3deg) rotateY(-2deg);
    border-color: rgba(139,92,246,0.6);
    box-shadow: 0 18px 35px rgba(0,0,0,0.35),
                0 0 20px rgba(139,92,246,0.12);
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
    border-radius: 13px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 20px;
    box-shadow: 0 5px 15px rgba(0,0,0,0.2);
}

.student-icon {
    background: rgba(34,211,238,0.15);
    color: var(--cyan);
}

.course-icon {
    background: rgba(139,92,246,0.18);
    color: #b69aff;
}

.department-icon {
    background: rgba(245,158,11,0.15);
    color: #fbbf24;
}

.card-label {
    font-size: 14px;
    color: #b8c4d9;
    font-weight: 500;
}

.card h1 {
    font-size: 34px;
    color: white;
    margin-bottom: 8px;
}

.card-description {
    color: var(--muted);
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
    background: var(--surface);
    padding: 20px;
    border-radius: 14px;
    display: flex;
    align-items: center;
    gap: 15px;
    text-decoration: none;
    color: var(--text);
    border: 1px solid var(--border);
    transition: all 0.3s ease;
}

.action-card:hover {
    border-color: var(--purple);
    transform: translateY(-6px);
    box-shadow: 0 10px 25px rgba(139,92,246,0.16);
    background: var(--surface-light);
}

.action-icon {
    width: 45px;
    height: 45px;
    border-radius: 12px;
    background: linear-gradient(135deg, rgba(139,92,246,0.25), rgba(34,211,238,0.2));
    color: var(--cyan);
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
    color: var(--muted);
}

/* RECENT STUDENTS */

.recent-section {
    background: var(--surface);
    padding: 25px;
    border-radius: 15px;
    border: 1px solid var(--border);
    box-shadow: 0 8px 25px rgba(0,0,0,0.18);
}

.recent-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 20px;
}

.recent-header h3 {
    font-size: 18px;
    color: #f1f5f9;
}

.recent-header h3 i {
    color: var(--cyan) !important;
}

.view-all {
    color: var(--cyan);
    font-size: 13px;
    text-decoration: none;
    font-weight: 600;
}

.view-all:hover {
    color: #c4b5fd;
}

.empty-state {
    text-align: center;
    padding: 35px 15px;
    background: #1b2742;
    border-radius: 10px;
}

.empty-state i {
    font-size: 35px;
    color: var(--cyan);
    margin-bottom: 12px;
}

.empty-state h4 {
    color: #e2e8f0;
    margin-bottom: 7px;
}

.empty-state p {
    color: var(--muted);
    font-size: 13px;
}

/* RECENT STUDENTS TABLE */

.recent-table {
    width: 100%;
    border-collapse: collapse;
    font-size: 13px;
    overflow: hidden;
}

.recent-table th {
    background: #263455;
    color: #a5b4fc;
    padding: 15px;
    text-align: left;
    font-weight: 600;
}

.recent-table td {
    padding: 15px;
    border-bottom: 1px solid var(--border);
    color: #cbd5e1;
}

.recent-table tr:hover td {
    background: #202d49;
}

.recent-table tr:last-child td {
    border-bottom: none;
}

/* FOOTER */

.footer {
    text-align: center;
    padding: 25px 10px 10px;
    color: #64748b;
    font-size: 12px;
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

    .recent-section {
        overflow-x: auto;
    }
}
/* =====================================
   PREMIUM GLASSMORPHISM EFFECTS
===================================== */

/* Main glass cards */
.card,
.action-card,
.user-info,
.sidebar-footer,
.recent-section {
    background: rgba(30, 41, 70, 0.48);
    backdrop-filter: blur(18px);
    -webkit-backdrop-filter: blur(18px);
    border: 1px solid rgba(255, 255, 255, 0.12);
    box-shadow:
        0 8px 32px rgba(0, 0, 0, 0.25),
        inset 0 1px 1px rgba(255, 255, 255, 0.06);
}

/* Sidebar glass appearance */
.sidebar {
    background: rgba(17, 26, 48, 0.88);
    backdrop-filter: blur(20px);
    -webkit-backdrop-filter: blur(20px);
}

/* Statistic card glass hover */
.card {
    transition: all 0.4s ease;
}

.card:hover {
    transform: perspective(1000px)
               translateY(-10px)
               rotateX(4deg)
               rotateY(-3deg);

    background: rgba(55, 65, 100, 0.65);

    border-color: rgba(139, 92, 246, 0.65);

    box-shadow:
        0 20px 40px rgba(0, 0, 0, 0.35),
        0 0 25px rgba(139, 92, 246, 0.18),
        inset 0 1px 1px rgba(255,255,255,0.15);
}

/* Quick action glass hover */
.action-card:hover {
    background: rgba(80, 65, 140, 0.35);
    border-color: rgba(34, 211, 238, 0.5);

    transform: translateY(-7px) scale(1.02);

    box-shadow:
        0 12px 30px rgba(34, 211, 238, 0.12),
        inset 0 1px 1px rgba(255,255,255,0.12);
}

/* Admin profile glass */
.user-info {
    border-radius: 15px;
    transition: 0.3s ease;
}

.user-info:hover {
    border-color: rgba(34, 211, 238, 0.5);
    transform: translateY(-3px);
}

/* Recent students glass */
.recent-section {
    border-radius: 18px;
}

/* Welcome banner glass border */
.welcome-banner {
    border: 1px solid rgba(255,255,255,0.2);

    box-shadow:
        0 15px 40px rgba(91, 55, 180, 0.22),
        inset 0 1px 1px rgba(255,255,255,0.2);
}

/* Sidebar footer */
.sidebar-footer {
    border-radius: 14px;
}

/* Smooth icon animations */
.card-icon,
.action-icon,
.logo-icon {
    transition: all 0.35s ease;
}

.card:hover .card-icon {
    transform: scale(1.12) rotate(5deg);
    box-shadow: 0 0 20px rgba(34, 211, 238, 0.2);
}

/* Navigation glow */
.menu a:hover,
.menu a.active {
    box-shadow:
        0 5px 20px rgba(139, 92, 246, 0.25);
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