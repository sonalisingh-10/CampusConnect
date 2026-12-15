<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    // FIX 1: redirect logic page ke top par
    if (session.getAttribute("role") != null) {
        String r = (String) session.getAttribute("role");
        if ("student".equals(r)) {
            response.sendRedirect("student_dash.jsp");
            return;
        } else if ("recruiter".equals(r)) {
            response.sendRedirect("recruiter_dash.jsp");
            return;
        } else if ("college".equals(r)) {
            response.sendRedirect("college_dash.jsp");
            return;
        } else if ("admin".equals(r)) {
            response.sendRedirect("admin_dash.jsp");
            return;
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Login | CollegeConnect</title>

    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">

    <style>
        body {
            background: #f0f2f5;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', sans-serif;
        }
        .login-box {
            width: 100%;
            max-width: 400px;
            background: #fff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }
        .btn-success {
            background-color: #28a745;
            border: none;
            font-weight: 600;
        }
        .brand-name {
            color: #28a745;
            font-weight: 800;
            text-align: center;
            margin-bottom: 20px;
            font-size: 1.5rem;
        }
    </style>
</head>

<body>

<div class="login-box">

    <div class="brand-name">
        COLLEGE <span style="color:#333;">CONNECT</span>
    </div>

    <h5 class="text-center mb-4">Login to Your Account</h5>

    <!-- LOGIN FORM -->
    <form action="loginCheck.jsp" method="post">

        <!-- ROLE -->
        <div class="form-group">
            <label class="small font-weight-bold">Login As</label>
            <select class="form-control" name="role" required>
                <option value="">Select Role</option>
                <option value="student">Student</option>
                <option value="recruiter">Company / HR</option>
                <option value="college">College</option>
                <option value="admin">Admin</option>
            </select>
        </div>

        <!-- EMAIL -->
        <div class="form-group">
            <input type="email" class="form-control"
                   name="email"
                   placeholder="Email Address" required>
        </div>

        <!-- PASSWORD -->
        <div class="form-group">
            <input type="password" class="form-control"
                   name="password"
                   placeholder="Password" required>
        </div>

        <!-- LINKS -->
        <div class="mb-3 d-flex justify-content-between">
            <div class="form-check">
                <input type="checkbox" class="form-check-input" id="rem">
                <label class="form-check-label small" for="rem">
                    Remember me
                </label>
            </div>
            <a href="forgot_password.jsp" class="small text-primary">
                Forgot Password?
            </a>
        </div>

        <!-- SUBMIT -->
        <button type="submit"
                class="btn btn-success btn-block py-2">
            LOG IN
        </button>

        <div class="text-center mt-3">
            <span class="small">
                New user?
                <a href="signup.jsp" class="text-success font-weight-bold">
                    Create an account
                </a>
            </span>
        </div>

    </form>
</div>

</body>
</html>
