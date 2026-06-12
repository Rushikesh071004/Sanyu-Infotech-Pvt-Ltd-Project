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
<title>Our Teachers - Skills IT Academy</title>
<%@ include file="./common/links.jsp" %>
<style>
body {
    font-family: 'Segoe UI', sans-serif;
    background-color: #f9f9f9;
    margin: 0;
}

/* Hero Section */
.hero {
    background: linear-gradient(to right, #2196F3, #64B5F6);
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

/* Teacher Cards Section */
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
    height: 200px;
    object-fit: cover;
}
.card h3 {
    margin: 15px 0 5px 0;
    font-weight: 600;
    color: #333;
}
.card p {
    font-size: 14px;
    color: #555;
    padding: 0 15px 15px 15px;
    flex-grow: 1;
}
.card span {
    font-weight: 600;
    color: #2196F3;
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

<!-- Hero Section -->
<section class="hero">
    <h1>Meet Our Expert Teachers</h1>
    <p>Learn from experienced professionals and industry experts in web development, programming, and more!</p>
</section>

<!-- Teacher Cards Section -->
<section class="section">
    <div class="cards">
        <!-- Teacher 1 -->
        <div class="card">
            <img src="images/teacher1.jpg" alt="Teacher 1">
            <h3>John Doe</h3>
            <span>Web Development</span>
            <p>John has 10+ years of experience building websites and teaching HTML, CSS, and JavaScript.</p>
        </div>

        <!-- Teacher 2 -->
        <div class="card">
            <img src="images/teacher2.jpg" alt="Teacher 2">
            <h3>Jane Smith</h3>
            <span>Python & Data Science</span>
            <p>Jane specializes in Python programming, data analysis, and AI projects with real-world examples.</p>
        </div>

        <!-- Teacher 3 -->
        <div class="card">
            <img src="images/teacher3.jpg" alt="Teacher 3">
            <h3>Michael Lee</h3>
            <span>Java & Backend</span>
            <p>Michael has expertise in Java, Spring Boot, and server-side technologies for enterprise applications.</p>
        </div>

        <!-- Teacher 4 -->
        <div class="card">
            <img src="images/teacher4.jpg" alt="Teacher 4">
            <h3>Sophia Wang</h3>
            <span>React & Frontend</span>
            <p>Sophia focuses on modern front-end development using React, Redux, and responsive design.</p>
        </div>

        <!-- Teacher 5 -->
        <div class="card">
            <img src="images/teacher5.jpg" alt="Teacher 5">
            <h3>David Kim</h3>
            <span>SQL & Databases</span>
            <p>David teaches relational databases, SQL queries, and best practices for data-driven applications.</p>
        </div>
    </div>
</section>

<%@ include file="./common/footer.jsp" %>

</body>
</html>