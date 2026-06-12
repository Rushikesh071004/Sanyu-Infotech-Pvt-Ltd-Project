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
<title>Plus Tutorials</title>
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
    position: relative;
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
.card a, .card button {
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
.btn-success {
    background-color: #28a745;
    color: white;
    border: none;
}
.btn-success:hover {
    background-color: #1e7e34;
}

/* Plus badge */
.plus-badge {
    position: absolute;
    top: 10px;
    right: 10px;
    background-color: gold;
    color: black;
    font-weight: bold;
    padding: 5px 10px;
    border-radius: 5px;
    font-size: 12px;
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
        <h2>Hello <%= currentUser.getFirstName() %>, explore Plus tutorials!</h2>
        <a href="dashboard.jsp" class="btn btn-primary">Back to Dashboard</a>
    </div>

    <div class="row">

        <!-- Advanced HTML -->
        <div class="card">
            <span class="plus-badge">Plus</span>
            <h3>Advanced HTML</h3>
            <p>Deep dive into HTML5 features and forms.</p>
            <% if(currentUser.getIsPlus()) { %>
                <a href="html.jsp" class="btn btn-success w-100">Access</a>
            <% } else { %>
                <button class="btn btn-primary w-100" disabled>Plus Only</button>
            <% } %>
        </div>

        <!-- CSS Advanced -->
        <div class="card">
            <span class="plus-badge">Plus</span>
            <h3>CSS Advanced</h3>
            <p>Master Flexbox, Grid, and animations.</p>
            <% if(currentUser.getIsPlus()) { %>
                <a href="css.jsp" class="btn btn-success w-100">Access</a>
            <% } else { %>
                <button class="btn btn-primary w-100" disabled>Plus Only</button>
            <% } %>
        </div>

        <!-- Java Projects -->
        <div class="card">
            <span class="plus-badge">Plus</span>
            <h3>Java Projects</h3>
            <p>Work on real-world Java applications.</p>
            <% if(currentUser.getIsPlus()) { %>
                <a href="java.jsp" class="btn btn-success w-100">Access</a>
            <% } else { %>
                <button class="btn btn-primary w-100" disabled>Plus Only</button>
            <% } %>
        </div>

        <!-- Certificates -->
        <div class="card">
            <span class="plus-badge">Plus</span>
            <h3>Certificates</h3>
            <p>Generate official course completion certificates.</p>
            <% if(currentUser.getIsPlus()) { %>
                <a href="certificate.jsp" class="btn btn-success w-100">Access</a>
            <% } else { %>
                <button class="btn btn-primary w-100" disabled>Plus Only</button>
            <% } %>
        </div>

        <!-- Quizzes -->
        <div class="card">
            <span class="plus-badge">Plus</span>
            <h3>Quizzes</h3>
            <p>Test your knowledge with premium quizzes.</p>
            <% if(currentUser.getIsPlus()) { %>
                <a href="quiz.jsp" class="btn btn-success w-100">Access</a>
            <% } else { %>
                <button class="btn btn-primary w-100" disabled>Plus Only</button>
            <% } %>
        </div>

    </div>

</div>

<%@ include file="./common/footer.jsp" %>

</body>
</html>