<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.skills.user" %>
<%@ page session="true" %>
<%
    user currentUser = (user) session.getAttribute("user");
    if(currentUser == null){
        response.sendRedirect("Login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Bootcamps - Skills IT Academy</title>
<%@ include file="./common/links.jsp" %>
<style>
body {
    font-family: 'Segoe UI', sans-serif;
    background-color: #f9f9f9;
    margin: 0;
}

/* Hero Section */
.hero {
    background: linear-gradient(to right, #1976D2, #42A5F5);
    color: white;
    text-align: center;
    padding: 100px 20px 80px 20px;
    border-radius: 0 0 20px 20px;
}
.hero h1 {
    font-size: 3rem;
    margin-bottom: 20px;
}
.hero p {
    font-size: 1.3rem;
    margin-bottom: 30px;
}
.hero .btn {
    padding: 12px 30px;
    font-weight: 600;
    border-radius: 8px;
}

/* Section */
.section {
    max-width: 1200px;
    margin: 50px auto 100px auto;
    padding: 0 20px;
}
.cards {
    display: flex;
    flex-wrap: wrap;
    gap: 25px;
    justify-content: center;
}
.card {
    background: white;
    flex: 1 1 280px;
    max-width: 300px;
    border-radius: 12px;
    box-shadow: 0 6px 20px rgba(0,0,0,0.1);
    text-align: center;
    overflow: hidden;
    transition: transform 0.3s, box-shadow 0.3s;
    display: flex;
    flex-direction: column;
}
.card:hover {
    transform: translateY(-5px);
    box-shadow: 0 10px 30px rgba(0,0,0,0.15);
}
.card img {
    width: 100%;
    height: 180px;
    object-fit: cover;
}
.card h3 {
    margin: 15px 0 10px 0;
    font-weight: 600;
    color: #333;
}
.card p {
    font-size: 14px;
    color: #555;
    flex-grow: 1;
    padding: 0 15px;
}
.card a.btn {
    margin: 15px;
    padding: 10px;
}

/* Responsive */
@media (max-width: 992px) {
    .card { flex: 1 1 calc(50% - 25px); }
}
@media (max-width: 576px) {
    .card { flex: 1 1 100%; }
}
</style>
</head>
<body>

<%@ include file="./common/header.jsp" %>

<!-- Hero -->
<section class="hero">
    <h1>Bootcamps</h1>
    <p>Intensive, hands-on courses to master skills in web development, programming, and more!</p>
    <a href="plus_spaces.jsp" class="btn btn-light">Subscribe to Plus for Bootcamps</a>
</section>

<!-- Bootcamp Cards -->
<section class="section">
    <div class="cards">
        <!-- Bootcamp 1 -->
        <div class="card">
            <img src="images/webdev_bootcamp.jpg" alt="Web Development Bootcamp">
            <h3>Web Development Bootcamp</h3>
            <p>Learn HTML, CSS, JavaScript, and build real projects from scratch.</p>
            <a href="html.jsp" class="btn btn-primary">Enroll Now</a>
        </div>

        <!-- Bootcamp 2 -->
        <div class="card">
            <img src="images/python_bootcamp.jpg" alt="Python Bootcamp">
            <h3>Python Bootcamp</h3>
            <p>Master Python programming, data analysis, and automation through projects.</p>
            <a href="python.jsp" class="btn btn-primary">Enroll Now</a>
        </div>

        <!-- Bootcamp 3 -->
        <div class="card">
            <img src="images/java_bootcamp.jpg" alt="Java Bootcamp">
            <h3>Java Bootcamp</h3>
            <p>Learn Java fundamentals, OOP concepts, and backend development skills.</p>
            <a href="java.jsp" class="btn btn-primary">Enroll Now</a>
        </div>

        <!-- Bootcamp 4 -->
        <div class="card">
            <img src="images/react_bootcamp.jpg" alt="React Bootcamp">
            <h3>React Bootcamp</h3>
            <p>Hands-on training in modern front-end development with React.js.</p>
            <a href="react.jsp" class="btn btn-primary">Enroll Now</a>
        </div>

        <!-- Bootcamp 5 -->
        <div class="card">
            <img src="images/sql_bootcamp.jpg" alt="SQL Bootcamp">
            <h3>SQL & Databases Bootcamp</h3>
            <p>Learn relational databases, SQL queries, and data management for applications.</p>
            <a href="sql.jsp" class="btn btn-primary">Enroll Now</a>
        </div>
    </div>
</section>

<%@ include file="./common/footer.jsp" %>

</body>
</html>