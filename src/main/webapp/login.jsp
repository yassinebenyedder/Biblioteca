<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en" style="background: #ffffff; margin: 0; padding: 0;">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Biblioteca Management System</title>
    <style>
        /* Critical CSS - Force white background */
        * { margin: 0; padding: 0; box-sizing: border-box; }
        html, body {
            background: #ffffff !important;
            margin: 0 !important;
            padding: 0 !important;
        }
    </style>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/Css/login.css?v=2">
</head>
<body style="background: #ffffff; margin: 0; padding: 0;">
    <div class="login-container">
        <div class="login-header">
            <div class="icon">🔐</div>
            <h1>Welcome Back</h1>
            <p>Biblioteca Management System</p>
        </div>

        <div class="login-body">
            <!-- Display error message if authentication fails -->
            <% if (request.getAttribute("errorMessage") != null) { %>
                <div class="alert alert-error">
                    <%= request.getAttribute("errorMessage") %>
                </div>
            <% } %>

            <!-- Display success message after logout -->
            <% if ("success".equals(request.getParameter("logout"))) { %>
                <div class="alert alert-success">
                    You have been successfully logged out.
                </div>
            <% } %>

            <form action="<%= request.getContextPath() %>/login" method="POST">
                <div class="form-group">
                    <label for="login">Username</label>
                    <input
                        type="text"
                        id="login"
                        name="login"
                        placeholder="Enter your username"
                        value="<%= request.getAttribute("loginValue") != null ? request.getAttribute("loginValue") : "" %>"
                        required
                        autofocus>
                </div>

                <div class="form-group">
                    <label for="pass">Password</label>
                    <input
                        type="password"
                        id="pass"
                        name="pass"
                        placeholder="Enter your password"
                        required>
                </div>

                <button type="submit" class="btn btn-primary">
                    Login
                </button>
            </form>
        </div>
    </div>
</body>
</html>

