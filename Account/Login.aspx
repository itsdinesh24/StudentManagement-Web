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
    background:
        radial-gradient(circle at 10% 15%, rgba(124, 58, 237, 0.25), transparent 35%),
        radial-gradient(circle at 90% 85%, rgba(6, 182, 212, 0.18), transparent 35%),
        #080d1b;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 30px;
    overflow-x: hidden;
    perspective: 1400px;
}

/* MAIN LOGIN CONTAINER */

.login-container {
    width: 100%;
    max-width: 1150px;
    min-height: 680px;
    display: flex;
    background: rgba(17, 24, 45, 0.88);
    border: 1px solid rgba(167, 139, 250, 0.25);
    border-radius: 24px;
    overflow: hidden;
    box-shadow:
        0 30px 90px rgba(0, 0, 0, 0.55),
        0 0 45px rgba(124, 58, 237, 0.12);
    transform-style: preserve-3d;
    animation: loginAppear 0.9s ease both;
    transition: box-shadow 0.4s ease;
}

.login-container:hover {
    box-shadow:
        0 35px 100px rgba(0, 0, 0, 0.65),
        0 0 55px rgba(124, 58, 237, 0.2);
}

@keyframes loginAppear {
    from {
        opacity: 0;
        transform: translateY(35px) rotateX(5deg);
    }

    to {
        opacity: 1;
        transform: translateY(0) rotateX(0);
    }
}

/* LEFT PANEL */

.login-left {
    width: 48%;
    background:
        linear-gradient(
            145deg,
            rgba(8, 13, 30, 0.94),
            rgba(37, 24, 76, 0.88),
            rgba(8, 75, 103, 0.82)
        ),
        url('https://images.unsplash.com/photo-1523050854058-8df90110c9f1?auto=format&fit=crop&w=1200&q=85');

    background-size: cover;
    background-position: center;
    color: white;
    padding: 55px;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    position: relative;
    overflow: hidden;
    isolation: isolate;
}

/* GLOWING ORBS */

.login-left::before {
    content: "";
    position: absolute;
    width: 330px;
    height: 330px;
    border-radius: 50%;
    background: rgba(139, 92, 246, 0.25);
    filter: blur(65px);
    top: -100px;
    right: -100px;
    animation: floatOrb 7s ease-in-out infinite alternate;
    z-index: -1;
}

.login-left::after {
    content: "";
    position: absolute;
    width: 280px;
    height: 280px;
    border-radius: 50%;
    background: rgba(6, 182, 212, 0.22);
    filter: blur(65px);
    bottom: -100px;
    left: -100px;
    animation: floatOrb 6s ease-in-out infinite alternate-reverse;
    z-index: -1;
}

@keyframes floatOrb {
    from {
        transform: translate3d(0, 0, 0) scale(1);
    }

    to {
        transform: translate3d(35px, -25px, 0) scale(1.2);
    }
}

/* BRAND */

.brand {
    display: flex;
    align-items: center;
    gap: 13px;
    position: relative;
    z-index: 2;
}

.brand-icon {
    width: 52px;
    height: 52px;
    background: linear-gradient(135deg, #8b5cf6, #06b6d4);
    border-radius: 15px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 24px;
    box-shadow:
        0 8px 25px rgba(124, 58, 237, 0.4),
        inset 0 1px 5px rgba(255, 255, 255, 0.3);
    transform: translateZ(30px);
}

.brand h3 {
    font-size: 18px;
    color: #ffffff;
    letter-spacing: 0.3px;
}

.brand span {
    display: block;
    font-size: 10px;
    color: #a5b4fc;
    letter-spacing: 2px;
    margin-top: 5px;
}

/* LEFT CONTENT */

.left-content {
    position: relative;
    z-index: 2;
    margin-top: 35px;
    transform: translateZ(25px);
}

.illustration {
    width: 125px;
    height: 125px;
    background: rgba(255, 255, 255, 0.12);
    backdrop-filter: blur(15px);
    -webkit-backdrop-filter: blur(15px);
    border: 1px solid rgba(255, 255, 255, 0.25);
    border-radius: 30px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 60px;
    color: #67e8f9;
    margin-bottom: 35px;
    transform: rotate(-7deg) translateZ(45px);
    box-shadow:
        15px 20px 45px rgba(0, 0, 0, 0.3),
        inset 0 0 25px rgba(255, 255, 255, 0.08);
    animation: floatingIcon 4s ease-in-out infinite;
}

@keyframes floatingIcon {
    0%, 100% {
        transform: rotate(-7deg) translateY(0) translateZ(45px);
    }

    50% {
        transform: rotate(3deg) translateY(-12px) translateZ(65px);
    }
}

.left-content h1 {
    font-size: 36px;
    line-height: 1.35;
    margin-bottom: 18px;
    color: #ffffff;
    text-shadow: 0 5px 25px rgba(0, 0, 0, 0.4);
}

.left-content h1 span {
    background: linear-gradient(90deg, #a78bfa, #67e8f9);
    -webkit-background-clip: text;
    background-clip: text;
    color: transparent;
}

.left-content p {
    font-size: 14px;
    line-height: 1.9;
    color: #cbd5e1;
    max-width: 360px;
}

/* FEATURES */

.feature-list {
    margin-top: 30px;
}

.feature {
    display: flex;
    align-items: center;
    gap: 12px;
    margin-bottom: 16px;
    font-size: 13px;
    color: #e2e8f0;
    transition: all 0.3s ease;
}

.feature:hover {
    transform: translateX(7px);
    color: #67e8f9;
}

.feature i {
    color: #67e8f9;
    font-size: 16px;
    text-shadow: 0 0 12px rgba(6, 182, 212, 0.7);
}

.left-footer {
    position: relative;
    z-index: 2;
    color: #a5b4fc;
    font-size: 12px;
    margin-top: 45px;
}

/* RIGHT PANEL */

.login-right {
    width: 52%;
    padding: 65px 75px;
    background:
        radial-gradient(circle at 100% 0%, rgba(124, 58, 237, 0.12), transparent 40%),
        rgba(17, 24, 45, 0.95);
    display: flex;
    flex-direction: column;
    justify-content: center;
    position: relative;
}

/* WELCOME BADGE */

.welcome-label {
    display: inline-flex;
    align-items: center;
    gap: 9px;
    color: #c4b5fd;
    background: rgba(124, 58, 237, 0.15);
    border: 1px solid rgba(167, 139, 250, 0.3);
    padding: 9px 15px;
    border-radius: 30px;
    font-size: 12px;
    font-weight: 700;
    width: fit-content;
    margin-bottom: 23px;
    letter-spacing: 1px;
    box-shadow: 0 0 20px rgba(124, 58, 237, 0.1);
}

.login-right h2 {
    color: #ffffff;
    font-size: 33px;
    margin-bottom: 12px;
    letter-spacing: -0.5px;
}

.subtitle {
    color: #94a3b8;
    font-size: 14px;
    margin-bottom: 38px;
    line-height: 1.7;
}

/* INPUT LABELS */

.input-label {
    display: block;
    color: #cbd5e1;
    font-size: 13px;
    font-weight: 600;
    margin-bottom: 11px;
    letter-spacing: 0.3px;
}

/* INPUT FIELDS */

.input-wrapper {
    position: relative;
    margin-bottom: 25px;
}

.input-icon {
    position: absolute;
    left: 17px;
    top: 50%;
    transform: translateY(-50%);
    color: #8b5cf6;
    font-size: 15px;
    z-index: 1;
    transition: 0.3s;
}

.input-box {
    width: 100%;
    height: 55px;
    padding: 12px 15px 12px 47px;
    border: 1px solid rgba(148, 163, 184, 0.22);
    border-radius: 11px;
    background: rgba(15, 23, 42, 0.85);
    color: #ffffff;
    font-size: 14px;
    outline: none;
    transition: all 0.3s ease;
}

.input-box:focus {
    border-color: #8b5cf6;
    background: rgba(30, 41, 70, 0.95);
    box-shadow:
        0 0 0 3px rgba(139, 92, 246, 0.12),
        0 0 22px rgba(124, 58, 237, 0.12);
}

.input-wrapper:focus-within .input-icon {
    color: #67e8f9;
}

.input-box::placeholder {
    color: #64748b;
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
    color: #94a3b8;
    cursor: pointer;
    font-size: 15px;
    transition: 0.3s;
}

.toggle-password:hover {
    color: #67e8f9;
    transform: translateY(-50%) scale(1.15);
}

/* LOGIN BUTTON */

.login-button {
    width: 100%;
    height: 55px;
    background: linear-gradient(120deg, #7c3aed, #6d28d9, #0891b2);
    background-size: 200% 200%;
    color: white;
    border: none;
    border-radius: 11px;
    font-size: 15px;
    font-weight: 700;
    letter-spacing: 0.5px;
    cursor: pointer;
    margin-top: 8px;
    box-shadow:
        0 8px 22px rgba(124, 58, 237, 0.25),
        inset 0 1px 0 rgba(255, 255, 255, 0.2);
    transition: all 0.35s ease;
}

.login-button:hover {
    background-position: 100% 50%;
    transform: translateY(-3px);
    box-shadow:
        0 12px 30px rgba(124, 58, 237, 0.4),
        0 0 20px rgba(6, 182, 212, 0.15);
}

.login-button:active {
    transform: translateY(0) scale(0.99);
}

.login-button i {
    margin-left: 8px;
}

/* SECURITY NOTE */

.security-note {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 9px;
    color: #94a3b8;
    font-size: 12px;
    margin-top: 30px;
}

.security-note i {
    color: #67e8f9;
}

/* FOOTER */

.footer-text {
    text-align: center;
    color: #64748b;
    font-size: 11px;
    margin-top: 45px;
}

/* RESPONSIVE */

@media(max-width: 950px) {

    body {
        padding: 20px;
    }

    .login-container {
        max-width: 600px;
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
        width: 90px;
        height: 90px;
        font-size: 43px;
        margin-bottom: 25px;
    }

    .left-content h1 {
        font-size: 29px;
    }

    .feature-list {
        margin-top: 22px;
    }

    .left-footer {
        margin-top: 30px;
    }

    .login-right {
        padding: 45px;
    }
}

@media(max-width: 480px) {

    body {
        padding: 12px;
    }

    .login-container {
        border-radius: 17px;
    }

    .login-left {
        padding: 28px;
    }

    .login-right {
        padding: 35px 25px;
    }

    .left-content h1 {
        font-size: 25px;
    }

    .login-right h2 {
        font-size: 27px;
    }

    .illustration {
        width: 75px;
        height: 75px;
        font-size: 35px;
    }

    .footer-text {
        margin-top: 30px;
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