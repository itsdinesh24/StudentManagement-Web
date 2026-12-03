# Student Management System – ASP.NET Web Forms

A web-based Student Management System developed using ASP.NET Web Forms, C#, ADO.NET and Microsoft SQL Server.

The application helps manage student records, courses and departments through a clean and user-friendly interface.

## Features

- User Login and Logout
- Dashboard
- Student Management
  - Add Students
  - View Student Records
  - Edit Student Details
  - Delete Students
- Course Management
  - Add Courses
  - View Courses
  - Edit Courses
  - Delete Courses
- Department Management
  - Add Departments
  - View Departments
  - Edit Departments
  - Delete Departments
- Search functionality
- Form validation
- Session-based authentication
- Secure password hashing using PBKDF2

## Technologies Used

- ASP.NET Web Forms
- C#
- .NET Framework 4.7.2
- ADO.NET
- Microsoft SQL Server
- HTML5
- CSS3
- Bootstrap 5
- JavaScript

## Database

The application uses Microsoft SQL Server for storing and managing student, course, department and user information.

Update the database connection string in `Web.config` to match your local SQL Server configuration.

## Installation and Setup

1. Clone this repository:

   `git clone https://github.com/itsdinesh24/StudentManagement-Web.git`

2. Open StudentManagementWeb.csproj in Visual Studio.

3. Create and configure the required SQL Server database and tables.

4. Copy `Web.config.example` and rename the copy to `Web.config`.

5. Update the connection string with your local SQL Server details.

6. Build the project.

7. Run the application using Visual Studio.

## Security

- Passwords are hashed using PBKDF2.
- Session-based authentication is implemented.
- Local database configuration is excluded from GitHub.

## Project Screenshots

### Screenshot 1
![Student Management System Screenshot 1](Screenshot%202026-11-30%20154048.png)

### Screenshot 2
![Student Management System Screenshot 2](Screenshot%202026-11-30%20154149.png)

### Screenshot 3
![Student Management System Screenshot 3](Screenshot%202026-11-30%20154209.png)

## Developer

**Dinesh**

GitHub: https://github.com/itsdinesh24
