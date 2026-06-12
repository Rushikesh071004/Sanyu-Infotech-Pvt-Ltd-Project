<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.skills.user" %>
<%@ page session="true" %>
<%
    user currentUser = (user) session.getAttribute("user");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Explore Tutorials</title>
<%@ include file="./common/links.jsp" %>
<style>
body {
    background-color: #f9f9f9;
    font-family: 'Segoe UI', sans-serif;
    margin: 0;
    padding: 0;
}
.main {
    max-width: 1200px;
    margin: auto;
    padding: 40px 20px;
}
.topbar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 40px;
}
.topbar h2 {
    font-weight: 600;
}
.row {
    display: flex;
    flex-wrap: wrap;
    gap: 20px;
}
.card {
    background: white;
    flex: 1 1 calc(25% - 20px);
    min-width: 220px;
    border-radius: 10px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.1);
    padding: 20px;
    text-align: center;
    transition: transform 0.3s, box-shadow 0.3s;
}
.card:hover {
    transform: translateY(-5px);
    box-shadow: 0 8px 25px rgba(0,0,0,0.15);
}
.card h3 {
    margin-bottom: 15px;
    font-weight: 600;
}
.card p {
    font-size: 14px;
    margin-bottom: 20px;
}
.card a {
    text-decoration: none;
}
.btn {
    padding: 8px 15px;
    border-radius: 5px;
    font-weight: 600;
    transition: all 0.3s;
}
.btn-primary {
    background-color: #007bff;
    color: white;
    border: none;
}
.btn-primary:hover {
    background-color: #0056b3;
}
@media (max-width: 992px) {
    .card { flex: 1 1 calc(50% - 20px); }
}
@media (max-width: 576px) {
    .card { flex: 1 1 100%; }
}
</style>
</head>
<body>

<div class="main">

    <div class="topbar">
        <h2>Welcome <%= currentUser != null ? currentUser.getFirstName() : "Guest" %>!</h2>
        <a href="dashboard.jsp" class="btn btn-primary">Back to Dashboard</a>
    </div>

    <div class="row">

        <!-- HTML -->
        <div class="card">
            <h3>HTML Tutorials</h3>
            <p>Learn HTML from basic to advanced. Build your first webpage today!</p>
            <a href="html.jsp" class="btn btn-primary">Explore</a>
        </div>

        <!-- CSS -->
        <div class="card">
            <h3>CSS Tutorials</h3>
            <p>Style your websites with CSS. Flexbox, Grid, animations and more!</p>
            <a href="css.jsp" class="btn btn-primary">Explore</a>
        </div>

        <!-- Java -->
        <div class="card">
            <h3>Java Tutorials</h3>
            <p>Learn Java programming, OOP concepts, and real-world projects.</p>
            <a href="java.jsp" class="btn btn-primary">Explore</a>
        </div>

        <!-- JavaScript -->
        <div class="card">
            <h3>JavaScript Tutorials</h3>
            <p>Make your webpages interactive with JS. DOM, events, and ES6 features.</p>
            <a href="javascript.jsp" class="btn btn-primary">Explore</a>
        </div>

        <!-- SQL -->
        <div class="card">
            <h3>SQL Tutorials</h3>
            <p>Learn databases and queries. Build and manage your own database.</p>
            <a href="sql.jsp" class="btn btn-primary">Explore</a>
        </div>

        <!-- Python -->
        <div class="card">
            <h3>Python Tutorials</h3>
            <p>Learn Python from scratch and explore data science and web apps.</p>
            <a href="python.jsp" class="btn btn-primary">Explore</a>
        </div>

        <!-- PHP -->
        <div class="card">
            <h3>PHP Tutorials</h3>
            <p>Build dynamic websites with PHP and MySQL integration.</p>
            <a href="php.jsp" class="btn btn-primary">Explore</a>
        </div>

        <!-- Bootstrap -->
        <div class="card">
            <h3>Bootstrap Tutorials</h3>
            <p>Quickly design responsive websites using Bootstrap 5 components.</p>
            <a href="bootstrap.jsp" class="btn btn-primary">Explore</a>
        </div>

    </div>

</div>

<%@ include file="./common/footer.jsp" %>

</body>
</html>