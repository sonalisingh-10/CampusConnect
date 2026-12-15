<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Forgot Password | CollegeConnect</title>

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
        .forgot-card {
            width: 100%;
            max-width: 400px;
            background: #fff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            text-align: center;
        }
    </style>
</head>
<body>

<div class="forgot-card">
    <h4 class="font-weight-bold mb-3">Reset Your Password</h4>

    <p class="text-muted small mb-4">
        Enter your registered email address.  
        Password reset functionality will be available soon.
    </p>

    <!-- SAFE PLACEHOLDER FORM -->
    <form action="#" method="get">
        <div class="form-group text-left">
            <label class="small font-weight-bold">Email Address</label>
            <input type="email"
                   class="form-control"
                   name="email"
                   placeholder="example@email.com"
                   required>
        </div>

        <button type="submit"
                class="btn btn-primary btn-block py-2">
            Submit
        </button>
    </form>

    <div class="mt-3">
        <a href="login.jsp"
           class="small text-success font-weight-bold">
            Back to Login
        </a>
    </div>
</div>

</body>
</html>
