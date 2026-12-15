<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Sign Up | CollegeConnect</title>

    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">

    <style>
        html, body {
            height: 100%;
            margin: 0;
        }
        body {
            background: #f0f2f5;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', sans-serif;
        }
        .signup-box {
            width: 100%;
            max-width: 450px;
            background: #fff;
            padding: 35px;
            border-radius: 12px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
        }
        .brand {
            text-align: center;
            font-weight: 800;
            color: #28a745;
            margin-bottom: 20px;
        }
        .btn-success {
            font-weight: 600;
            padding: 12px;
        }
    </style>
</head>

<body>

<div class="signup-box">

    <div class="brand">
        <h3>COLLEGE CONNECT</h3>
    </div>

    <h5 class="text-center text-secondary mb-4">
        Create Your Account
    </h5>

    <!-- SIGN UP FORM -->
    <form action="RegisterServlet" method="post">

        <!-- ROLE -->
        <div class="form-group">
            <label class="small font-weight-bold">Register As</label>
            <select name="role" class="form-control" required>
                <option value="">Select Role</option>
                <option value="student">Student</option>
                <option value="recruiter">Recruiter</option>
                <option value="college">College</option>
            </select>
        </div>

        <!-- NAME -->
        <div class="form-group">
            <input type="text" name="name"
                   class="form-control"
                   placeholder="Full Name" required>
        </div>

        <!-- EMAIL -->
        <div class="form-group">
            <input type="email" name="email"
                   class="form-control"
                   placeholder="Email Address" required>
        </div>

        <!-- PASSWORD -->
        <div class="form-group">
            <input type="password" name="password"
                   class="form-control"
                   placeholder="Password" required>
        </div>

        <!-- PHONE (FIXED TYPE) -->
        <div class="form-group">
            <input type="tel" name="phone"
                   class="form-control"
                   placeholder="Phone Number" required>
        </div>

        <!-- CITY -->
        <div class="form-group">
            <input type="text" name="city"
                   class="form-control"
                   placeholder="City" required>
        </div>

        <!-- SUBMIT -->
        <button type="submit" class="btn btn-success btn-block">
            Sign Up
        </button>

        <div class="text-center mt-3">
            <span class="small">
                Already have an account?
                <a href="login.jsp" class="text-success font-weight-bold">
                    Login here
                </a>
            </span>
        </div>

    </form>
</div>

</body>
</html>
