<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login | Community Disaster Alert System</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            min-height: 100vh;
            background: linear-gradient(135deg, #0f172a, #2563eb, #dc2626);
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .login-card {
            width: 420px;
            background: rgba(255, 255, 255, 0.95);
            padding: 40px;
            border-radius: 18px;
            box-shadow: 0 25px 60px rgba(0,0,0,0.30);
        }

        .login-title {
            text-align: center;
            color: #2563eb;
            font-size: 30px;
            font-weight: 800;
            margin-bottom: 10px;
        }

        .login-subtitle {
            text-align: center;
            color: #64748b;
            margin-bottom: 30px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            font-weight: 600;
            color: #1e293b;
            display: block;
            margin-bottom: 8px;
        }

        input {
            width: 100%;
            padding: 14px;
            border: 1px solid #cbd5e1;
            border-radius: 10px;
            font-size: 15px;
            outline: none;
        }

        input:focus {
            border-color: #2563eb;
            box-shadow: 0 0 0 3px rgba(37,99,235,0.15);
        }

        .login-btn {
            width: 100%;
            padding: 15px;
            border: none;
            border-radius: 10px;
            background: linear-gradient(135deg, #2563eb, #1d4ed8);
            color: white;
            font-size: 17px;
            font-weight: 700;
            cursor: pointer;
        }

        .login-btn:hover {
            background: linear-gradient(135deg, #1d4ed8, #1e40af);
        }

        .auth-link {
            margin-top: 22px;
            text-align: center;
            color: #475569;
        }

        .auth-link a {
            color: #dc2626;
            text-decoration: none;
            font-weight: 700;
        }

        .auth-error {
            background: #fee2e2;
            color: #991b1b;
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 18px;
            text-align: center;
        }

        .auth-success {
            background: #dcfce7;
            color: #166534;
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 18px;
            text-align: center;
        }
    </style>
</head>

<body>

<div class="login-card">

    <h2 class="login-title">
        Community Disaster Alert System
    </h2>

    <p class="login-subtitle">
        Login to continue
    </p>

    <% if(request.getAttribute("errorMessage") != null){ %>
        <div class="auth-error">
            <%= request.getAttribute("errorMessage") %>
        </div>
    <% } %>

    <% if(request.getParameter("success") != null){ %>
        <div class="auth-success">
            Registration completed successfully. Please login.
        </div>
    <% } %>

    <form action="${pageContext.request.contextPath}/login"
          method="post"
          onsubmit="return validateLogin();">

        <div class="form-group">
            <label>Email Address</label>
            <input type="email"
                   id="email"
                   name="email"
                   placeholder="Enter your email"
                   required>
        </div>

        <div class="form-group">
            <label>Password</label>
            <input type="password"
                   id="password"
                   name="password"
                   placeholder="Enter your password"
                   required>
        </div>

        <button type="submit" class="login-btn">
            Login
        </button>

    </form>

    <div class="auth-link">
        Don't have an account?
        <a href="${pageContext.request.contextPath}/auth/register.jsp">
            Register Here
        </a>
    </div>

</div>

</body>
</html>