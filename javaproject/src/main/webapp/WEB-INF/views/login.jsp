<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login - Blood Bank System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; display: flex; align-items: center; justify-content: center; height: 100vh; }
        .login-card { width: 100%; max-width: 400px; padding: 2rem; border-radius: 10px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); }
    </style>
</head>
<body>
    <div class="card login-card">
        <h3 class="text-center text-danger mb-4"><i class="bi bi-droplet-fill"></i> Blood Bank</h3>
        <c:if test="${not empty param.error}">
            <div class="alert alert-danger text-center">Invalid username or password!</div>
        </c:if>
        <form action="${pageContext.request.contextPath}/login" method="post">
            <div class="mb-3">
                <label>Username</label>
                <input type="text" name="username" class="form-control" required value="admin" />
            </div>
            <div class="mb-3">
                <label>Password</label>
                <input type="password" name="password" class="form-control" required value="admin123" />
            </div>
            <button type="submit" class="btn btn-danger w-100">Login</button>
            <div class="text-center mt-3">
                <a href="${pageContext.request.contextPath}/signup" class="text-decoration-none">New user? Register here</a>
            </div>
        </form>
    </div>
</body>
</html>
