<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <title>Edit Student - Student Management System</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
</head>
<body>
    <!-- Navigation Bar -->
    <div class="navbar">
        <div class="nav-brand">🎓 Student Management System</div>
        <div class="nav-links">
            <a href="<%=request.getContextPath()%>/dashboard">📊 Dashboard</a>
            <a href="<%=request.getContextPath()%>/student?action=list">👥 View Students</a>
            <a href="<%=request.getContextPath()%>/student?action=new">➕ Add Student</a>
            <span class="user-info">👤 Welcome, <strong>${sessionScope.username}</strong>!</span>
            <a href="<%=request.getContextPath()%>/logout" class="logout-btn">🚪 Logout</a>
        </div>
    </div>

    <!-- Main Container -->
    <div class="container">
        <div class="form-container">
            <div class="form-header">
                <h1>✏️ Edit Student</h1>
                <p>Update student information</p>
            </div>
            
            <form action="<%=request.getContextPath()%>/student" method="post" class="student-form">
                <input type="hidden" name="action" value="update">
                <input type="hidden" name="id" value="${student.id}">
                
                <div class="form-row">
                    <div class="form-group">
                        <label for="id-display">🆔 Student ID:</label>
                        <input type="text" 
                               id="id-display" 
                               value="${student.id}" 
                               disabled
                               class="disabled-input">
                    </div>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label for="name">👤 Full Name: <span class="required">*</span></label>
                        <input type="text" 
                               id="name" 
                               name="name" 
                               value="${student.name}"
                               placeholder="Enter student name"
                               required 
                               autofocus
                               minlength="3"
                               maxlength="100">
                    </div>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label for="email">📧 Email Address: <span class="required">*</span></label>
                        <input type="email" 
                               id="email" 
                               name="email" 
                               value="${student.email}"
                               placeholder="Enter email address"
                               required
                               maxlength="100">
                    </div>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label for="course">📚 Course:</label>
                        <input type="text" 
                               id="course" 
                               name="course" 
                               value="${student.course}"
                               placeholder="Enter course name"
                               maxlength="50">
                    </div>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label for="phone">📱 Phone Number:</label>
                        <input type="tel" 
                               id="phone" 
                               name="phone" 
                               value="${student.phone}"
                               placeholder="Enter 10-digit phone number"
                               pattern="[0-9]{10}"
                               maxlength="15"
                               title="Please enter a valid 10-digit phone number">
                    </div>
                </div>
                
                <div class="form-actions">
                    <button type="submit" class="btn btn-success">
                        💾 Update Student
                    </button>
                    <a href="<%=request.getContextPath()%>/student?action=list" class="btn btn-secondary">
                        ❌ Cancel
                    </a>
                </div>
                
                <div class="form-note">
                    <p><span class="required">*</span> Required fields</p>
                </div>
            </form>
        </div>
    </div>
</body>
</html>