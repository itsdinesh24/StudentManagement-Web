<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Login.aspx.cs"
    Inherits="StudentManagementWeb.Account.Login" %>

<!DOCTYPE html>
<html>
<head runat="server">

    <title>Login | Student Management System</title>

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
            min-height: 100vh;
            background: #F4F7F6;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 25px;
        }

        /* MAIN CONTAINER */

        .login-container {
            width: 100%;
            max-width: 1050px;
            min-height: 620px;
            display: flex;
            background: white;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 15px 50px rgba(23,43,39,0.12);
        }

        /* LEFT PANEL */

        .login-left {
            width: 48%;
            background: linear-gradient(
                145deg,
                #172B27,
                #203A32,
                #047857
            );
            color: white;
            padding: 55px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            position: relative;
            overflow: hidden;
        }

        .login-left::before {
            content: "";
            position: absolute;
            width: 350px;
            height: 350px;
            border-radius: 50%;
            background: rgba(16,185,129,0.12);
            top: -120px;
            right: -120px;
        }

        .login-left::after {
            content: "";
            position: absolute;
            width: 280px;
            height: 280px;
            border-radius: 50%;
            background: rgba(255,255,255,0.06);
            bottom: -100px;
            left: -100px;
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 13px;
            position: relative;
            z-index: 2;
        }

        .brand-icon {
            width: 48px;
            height: 48px;
            background: #059669;
            border-radius: 13px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 23px;
        }

        .brand h3 {
            font-size: 17px;
        }

        .brand span {
            display: block;
            font-size: 10px;
            color: #A7B8B0;
            letter-spacing: 1.5px;
            margin-top: 4px;
        }

        .left-content {
            position: relative;
            z-index: 2;
            margin-top: 35px;
        }

        .illustration {
            width: 125px;
            height: 125px;
            background: rgba(255,255,255,0.12);
            border: 1px solid rgba(255,255,255,0.15);
            border-radius: 30px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 60px;
            color: #A7F3D0;
            margin-bottom: 35px;
            transform: rotate(-5deg);
        }

        .left-content h1 {
            font-size: 34px;
            line-height: 1.35;
            margin-bottom: 18px;
        }

        .left-content h1 span {
            color: #6EE7B7;
        }

        .left-content p {
            font-size: 14px;
            line-height: 1.9;
            color: #D1D5DB;
            max-width: 350px;
        }

        .feature-list {
            margin-top: 30px;
        }

        .feature {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 15px;
            font-size: 13px;
            color: #E5F5EC;
        }

        .feature i {
            color: #6EE7B7;
            font-size: 15px;
        }

        .left-footer {
            position: relative;
            z-index: 2;
            color: #A7B8B0;
            font-size: 12px;
            margin-top: 45px;
        }

        /* RIGHT PANEL */

        .login-right {
            width: 52%;
            padding: 65px 75px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .welcome-label {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            color: #059669;
            background: #E8F5EF;
            padding: 8px 13px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            width: fit-content;
            margin-bottom: 22px;
        }

        .login-right h2 {
            color: #172B27;
            font-size: 31px;
            margin-bottom: 10px;
        }

        .subtitle {
            color: #84918B;
            font-size: 14px;
            margin-bottom: 38px;
            line-height: 1.6;
        }

        /* INPUT FIELDS */

        .input-label {
            display: block;
            color: #263238;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 10px;
        }

        .input-wrapper {
            position: relative;
            margin-bottom: 25px;
        }

        .input-icon {
            position: absolute;
            left: 16px;
            top: 50%;
            transform: translateY(-50%);
            color: #9CA3AF;
            font-size: 15px;
            z-index: 1;
        }

        .input-box {
            width: 100%;
            height: 52px;
            padding: 12px 15px 12px 45px;
            border: 1px solid #E2E8E5;
            border-radius: 9px;
            background: #FAFCFB;
            color: #263238;
            font-size: 14px;
            outline: none;
            transition: 0.3s;
        }

        .input-box:focus {
            border-color: #059669;
            background: white;
            box-shadow: 0 0 0 3px rgba(5,150,105,0.09);
        }

        .input-box::placeholder {
            color: #A7B8B0;
        }

        /* PASSWORD */

        .password-wrapper {
            position: relative;
        }

        .password-wrapper .input-box {
            padding-right: 48px;
        }

        .toggle-password {
            position: absolute;
            right: 16px;
            top: 50%;
            transform: translateY(-50%);
            border: none;
            background: transparent;
            color: #84918B;
            cursor: pointer;
            font-size: 15px;
        }

        .toggle-password:hover {
            color: #059669;
        }

        /* LOGIN BUTTON */

        .login-button {
            width: 100%;
            height: 52px;
            background: linear-gradient(120deg,#047857,#059669);
            color: white;
            border: none;
            border-radius: 9px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            margin-top: 8px;
            box-shadow: 0 5px 15px rgba(5,150,105,0.20);
            transition: 0.3s;
        }

        .login-button:hover {
            background: linear-gradient(120deg,#065F46,#047857);
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(5,150,105,0.25);
        }

        .login-button i {
            margin-left: 8px;
        }

        /* FOOTER */

        .security-note {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            color: #84918B;
            font-size: 12px;
            margin-top: 30px;
        }

        .security-note i {
            color: #059669;
        }

        .footer-text {
            text-align: center;
            color: #A7B8B0;
            font-size: 11px;
            margin-top: 45px;
        }

        /* RESPONSIVE */

        @media(max-width: 850px) {

            .login-container {
                max-width: 550px;
                flex-direction: column;
            }

            .login-left,
            .login-right {
                width: 100%;
            }

            .login-left {
                padding: 35px;
            }

            .left-content {
                margin-top: 45px;
            }

            .illustration {
                width: 85px;
                height: 85px;
                font-size: 40px;
                margin-bottom: 22px;
            }

            .left-content h1 {
                font-size: 27px;
            }

            .feature-list {
                margin-top: 20px;
            }

            .left-footer {
                margin-top: 30px;
            }

            .login-right {
                padding: 45px 40px;
            }

        }

        @media(max-width: 480px) {

            body {
                padding: 12px;
            }

            .login-left {
                padding: 28px;
            }

            .login-right {
                padding: 35px 25px;
            }

            .left-content h1 {
                font-size: 24px;
            }

            .login-right h2 {
                font-size: 26px;
            }

        }

    </style>

</head>

<body>

<form id="form1" runat="server">

    <div class="login-container">

        <!-- LEFT BRANDING PANEL -->

        <div class="login-left">

            <div class="brand">

                <div class="brand-icon">
                    <i class="fas fa-graduation-cap"></i>
                </div>

                <div>
                    <h3>Student Management</h3>
                    <span>ADMINISTRATION PORTAL</span>
                </div>

            </div>


            <div class="left-content">

                <div class="illustration">
                    <i class="fas fa-user-graduate"></i>
                </div>

                <h1>
                    Manage Your
                    <br />
                    Academic World
                    <br />
                    <span>Smarter & Better.</span>
                </h1>

                <p>
                    A centralized platform to manage student
                    information, academic courses and departments
                    efficiently.
                </p>

                <div class="feature-list">

                    <div class="feature">
                        <i class="fas fa-circle-check"></i>
                        Student Record Management
                    </div>

                    <div class="feature">
                        <i class="fas fa-circle-check"></i>
                        Course Management
                    </div>

                    <div class="feature">
                        <i class="fas fa-circle-check"></i>
                        Department Management
                    </div>

                </div>

            </div>


            <div class="left-footer">
                © 2026 Student Management System
            </div>

        </div>


        <!-- RIGHT LOGIN PANEL -->

        <div class="login-right">

            <div class="welcome-label">
                <i class="fas fa-shield-halved"></i>
                ADMIN LOGIN
            </div>

            <h2>Welcome Back! 👋</h2>

            <p class="subtitle">
                Sign in to access your administration dashboard.
            </p>


            <!-- USERNAME -->

            <label class="input-label">
                Username
            </label>

            <div class="input-wrapper">

                <i class="fas fa-user input-icon"></i>

                <asp:TextBox
                    ID="txtUsername"
                    runat="server"
                    CssClass="input-box"
                    placeholder="Enter your username">
                </asp:TextBox>

            </div>


            <!-- PASSWORD -->

            <label class="input-label">
                Password
            </label>

            <div class="input-wrapper password-wrapper">

                <i class="fas fa-lock input-icon"></i>

                <asp:TextBox
                    ID="txtPassword"
                    runat="server"
                    TextMode="Password"
                    CssClass="input-box"
                    placeholder="Enter your password">
                </asp:TextBox>

                <button type="button"
                    class="toggle-password"
                    onclick="togglePassword()">

                    <i id="eyeIcon" class="fas fa-eye"></i>

                </button>

            </div>


            <!-- LOGIN BUTTON -->

            <asp:Button
                ID="btnLogin"
                runat="server"
                Text="Sign In"
                CssClass="login-button"
                OnClick="btnLogin_Click_New" />


            <div class="security-note">

                <i class="fas fa-lock"></i>

                Secure Administrator Access

            </div>


            <p class="footer-text">
                Student Management System | © 2026
            </p>

        </div>

    </div>

</form>


<script>

    function togglePassword() {

        var password = document.getElementById('<%= txtPassword.ClientID %>');
        var icon = document.getElementById('eyeIcon');

        if (password.type === "password") {

            password.type = "text";
            icon.classList.remove("fa-eye");
            icon.classList.add("fa-eye-slash");

        }
        else {

            password.type = "password";
            icon.classList.remove("fa-eye-slash");
            icon.classList.add("fa-eye");

        }

    }

</script>

</body>
</html>