<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Tutorials</title>
<%@ include file="./common/links.jsp" %>
<style>
    /* Make list items look like clickable cards */
    .list-group-item {
        cursor: pointer;
        transition: 0.3s;
        font-weight: 500;
        background-color: #f8f9fa;
        margin-bottom: 10px;
        border-radius: 8px;
    }
    .list-group-item:hover {
        background-color: #1abc9c;
        color: white;
    }

    /* Main container styling */
    .main {
        margin-left: 250px; /* assuming sidebar width */
        padding: 30px;
    }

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

    /* Make links full width */
    .list-group-item a {
        text-decoration: none;
        display: block;
        color: inherit;
    }
</style>
</head>
<body>
<%@ include file="./common/dashboard_sidebar.jsp" %>
    <div class="main">
        <div class="topbar">
            <h3>Tutorials</h3>
            <a href="index.jsp" class="btn btn-danger">Logout</a>
        </div>

        <ul class="list-group">
            <li class="list-group-item">
                <a href="html.jsp">HTML Introduction</a>
            </li>
            <li class="list-group-item">
                <a href="css.jsp">CSS Flexbox</a>
            </li>
            <li class="list-group-item">
                <a href="java.jsp">Java OOP</a>
            </li>
            <li class="list-group-item">
                <a href="css.jsp">CSS Basics</a>
            </li>
        </ul>

    </div>
<script src="./style.js"></script>
</body>
</html>