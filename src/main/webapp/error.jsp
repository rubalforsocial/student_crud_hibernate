<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Error - Student Management System</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
    <style>
        .error-container {
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 20px;
        }
        .error-box {
            background-color: white;
            padding: 50px;
            border-radius: 12px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
            text-align: center;
            max-width: 600px;
        }
        .error-icon {
            font-size: 80px;
            margin-bottom: 20px;
        }
        .error-code {
            font-size: 72px;
            color: #e74c3c;
            font-weight: bold;
            margin-bottom: 10px;
        }
        .error-message {
            font-size: 24px;
            color: #2c3e50;
            margin-bottom: 20px;
        }
        .error-description {
            color: #7f8c8d;
            margin-bottom: 30px;
            font-size: 16px;
        }
    </style>
</head>
<body>
    <div class="error-container">
        <div class="error-box">
            <div class="error-icon">⚠️</div>
            <div class="error-code">
                <%= request.getAttribute("javax.servlet.error.status_code") != null 
                    ? request.getAttribute("javax.servlet.error.status_code") 
                    : "Error" %>
            </div>
            <div class="error-message">Oops! Something went wrong</div>
            <div class="error-description">
                <%= exception != null ? exception.getMessage() : "An unexpected error occurred. Please try again." %>
            </div>
            <div>
                <a href="<%=request.getContextPath()%>/dashboard" class="btn btn-primary">
                    🏠 Go to Dashboard
                </a>
                <a href="<%=request.getContextPath()%>/login.jsp" class="btn btn-secondary">
                    🔐 Go to Login
                </a>
            </div>
        </div>
    </div>
</body>
</html>