<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <title>View Students - Student Management System</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
</head>
<body>
    <!-- Navigation Bar -->
    <div class="navbar">
        <div class="nav-brand">🎓 Student Management System</div>
        <div class="nav-links">
            <a href="<%=request.getContextPath()%>/dashboard">📊 Dashboard</a>
            <a href="<%=request.getContextPath()%>/student?action=list" class="active">👥 View Students</a>
            <a href="<%=request.getContextPath()%>/student?action=new">➕ Add Student</a>
            <span class="user-info">👤 Welcome, <strong>${sessionScope.username}</strong>!</span>
            <a href="<%=request.getContextPath()%>/logout" class="logout-btn">🚪 Logout</a>
        </div>
    </div>

    <!-- Main Container -->
    <div class="container">
        <div class="page-header">
            <div>
                <h1>👥 All Students</h1>
                <p>Manage and view all registered students</p>
            </div>
            <a href="<%=request.getContextPath()%>/student?action=new" class="btn btn-success">
                ➕ Add New Student
            </a>
        </div>

        <c:choose>
            <c:when test="${empty students}">
                <div class="no-data">
                    <div class="no-data-icon">📭</div>
                    <h2>No Students Found</h2>
                    <p>There are no students registered in the system yet.</p>
                    <p>Click the button below to add your first student!</p>
                    <a href="<%=request.getContextPath()%>/student?action=new" class="btn btn-primary btn-large">
                        ➕ Add First Student
                    </a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="table-container">
                    <table class="student-table">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Name</th>
                                <th>Email</th>
                                <th>Course</th>
                                <th>Phone</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="student" items="${students}">
                                <tr>
                                    <td><span class="badge badge-primary">${student.id}</span></td>
                                    <td><strong>${student.name}</strong></td>
                                    <td>${student.email}</td>
                                    <td>${student.course}</td>
                                    <td>${student.phone}</td>
                                    <td class="action-buttons">
                                        <a href="<%=request.getContextPath()%>/student?action=edit&id=${student.id}" 
                                           class="btn btn-edit" 
                                           title="Edit Student">
                                            ✏️ Edit
                                        </a>
                                        <a href="<%=request.getContextPath()%>/student?action=delete&id=${student.id}" 
                                           class="btn btn-delete" 
                                           title="Delete Student"
                                           onclick="return confirm('⚠️ Are you sure you want to delete ${student.name}?')">
                                            🗑️ Delete
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
                
                <div class="table-footer">
                    <p>Total Students: <strong>${students.size()}</strong></p>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>