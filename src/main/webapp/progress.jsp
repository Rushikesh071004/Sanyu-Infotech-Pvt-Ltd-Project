<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Course Progress</title>
<%@ include file="./common/links.jsp" %>
<style>
   
    .main {
        margin-left: 250px; 
        padding: 30px;
    }

    /* Topbar styling */
    .topbar {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 30px;
    }

    .topbar h3 {
        margin: 0;
        color: #2c3e50;
    }

    .topbar .btn-danger {
        background-color: #e74c3c;
        border: none;
        padding: 8px 16px;
        border-radius: 5px;
        transition: 0.3s;
    }

    .topbar .btn-danger:hover {
        background-color: #c0392b;
        color: white;
    }

    /* Course title styling */
    .course-title {
        font-weight: 500;
        margin-bottom: 5px;
        color: #2c3e50;
    }

    /* Progress bars styling */
    .progress {
        height: 25px;
        border-radius: 8px;
        margin-bottom: 20px;
    }

    .progress-bar {
        font-weight: bold;
    }
</style>
</head>
<body>
<%@ include file="./common/dashboard_sidebar.jsp" %>

<div class="main">
    <div class="topbar">
        <h3>Course Progress</h3>
        <a href="index.jsp" class="btn btn-danger">Logout</a>
    </div>

    <!-- Java Course -->
    <p class="course-title">AL/ML Course</p>
    <div class="progress mb-3">
        <div class="progress-bar bg-success" style="width:70%">70%</div>
    </div>

    <!-- Python Course -->
    <p class="course-title">Java Full Course</p>
    <div class="progress mb-3">
        <div class="progress-bar bg-info" style="width:40%">40%</div>
    </div>

    <!-- HTML & CSS Course (New Subject) -->
    <p class="course-title">Python Full Course</p>
    <div class="progress mb-3">
        <div class="progress-bar bg-warning text-dark" style="width:85%">85%</div>
    </div>

</div>

<script src="./style.js"></script>
</body>
</html>