<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <title>Dashboard - Student Management System</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
</head>
<body>
    <!-- Navigation Bar -->
    <div class="navbar">
        <div class="nav-brand">🎓 Student Management System</div>
        <div class="nav-links">
            <a href="<%=request.getContextPath()%>/dashboard" class="active">📊 Dashboard</a>
            <a href="<%=request.getContextPath()%>/student?action=list">👥 View Students</a>
            <a href="<%=request.getContextPath()%>/student?action=new">➕ Add Student</a>
            <span class="user-info">👤 Welcome, <strong>${sessionScope.username}</strong>!</span>
            <a href="<%=request.getContextPath()%>/logout" class="logout-btn">🚪 Logout</a>
        </div>
    </div>

    <!-- Main Container -->
    <div class="container">
        <div class="page-header-main">
            <h1>📊 Dashboard</h1>
            <p>Welcome to Student Management System</p>
        </div>
        
        <div class="dashboard-grid">
            <div class="dashboard-card card-blue">
                <div class="card-icon">👥</div>
                <h3>View All Students</h3>
                <p>View, search, and manage all students registered in the system</p>
                <a href="<%=request.getContextPath()%>/student?action=list" class="btn btn-primary">
                    View Students →
                </a>
            </div>
            
            <div class="dashboard-card card-green">
                <div class="card-icon">➕</div>
                <h3>Add New Student</h3>
                <p>Register a new student with complete details in the system</p>
                <a href="<%=request.getContextPath()%>/student?action=new" class="btn btn-success">
                    Add Student →
                </a>
            </div>
            
            <div class="dashboard-card card-purple">
                <div class="card-icon">📈</div>
                <h3>Student Records</h3>
                <p>Access complete student records and generate reports</p>
                <a href="<%=request.getContextPath()%>/student?action=list" class="btn btn-info">
                    View Records →
                </a>
            </div>
        </div>

        <div class="dashboard-info">
            <h2>🎯 Quick Actions</h2>
            <div class="info-grid">
                <div class="info-card">
                    <h4>📝 Manage Students</h4>
                    <p>Add, edit, update, or delete student information</p>
                </div>
                <div class="info-card">
                    <h4>🔍 Search & Filter</h4>
                    <p>Find students quickly using search functionality</p>
                </div>
                <div class="info-card">
                    <h4>📊 View Reports</h4>
                    <p>Generate and export student data reports</p>
                </div>
                <div class="info-card">
                    <h4>🔒 Secure Access</h4>
                    <p>Session-based authentication with filters</p>
                </div>
            </div>
        </div>
    </div>
</body>
</html>