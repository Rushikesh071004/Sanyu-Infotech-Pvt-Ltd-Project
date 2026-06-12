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
<html>
<head>
<meta charset="UTF-8">
<title>Get Certificates</title>
<%@ include file="./common/links.jsp" %>
<style>
body {
    background-color: #f2f6fc;
    font-family: 'Segoe UI', sans-serif;
    margin: 0;
    padding: 0;
}

/* Full width main container */
.main {
    margin-left: 0;
    padding: 40px 20px;
    max-width: 100%;
}

/* Topbar */
.topbar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 40px;
}
.topbar h3 {
    font-weight: 600;
}

/* Certificate cards */
.cert-card {
    border-radius: 15px;
    padding: 30px 20px;
    text-align: center;
    transition: transform 0.3s, box-shadow 0.3s;
    background: white;
    box-shadow: 0 4px 15px rgba(0,0,0,0.1);
    margin-bottom: 30px;
}
.cert-card h3 {
    margin-bottom: 15px;
    font-weight: 600;
}
.cert-card p {
    margin-bottom: 20px;
    font-size: 16px;
}
.cert-card button {
    font-weight: 600;
    transition: all 0.3s;
}
.cert-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 8px 20px rgba(0,0,0,0.15);
}

/* Center cards horizontally */
.row.g-4.justify-content-center {
    justify-content: center !important;
    margin-left: 0 !important;
    margin-right: 0 !important;
}
</style>
</head>
<body>



<div class="main">
    <div class="topbar mb-4">
        <h3>Hello <%= currentUser.getFirstName() %>, get your course certificates!</h3>
        <a href="dashboard.jsp" class="btn btn-outline-secondary">Back to Dashboard</a>
    </div>

    <div class="row g-4 justify-content-center">

        <!-- HTML Certificate -->
        <div class="col-md-4">
            <div class="cert-card">
                <h3>HTML Tutorial</h3>
                <p>Certificate for completing HTML course.</p>
                <% if(currentUser.getIsPlus()) { %>
                    <form action="GenerateCertificateServlet" method="post">
                        <input type="hidden" name="course" value="HTML">
                        <button class="btn btn-success w-100">Get Certificate</button>
                    </form>
                <% } else { %>
                    <button class="btn btn-secondary w-100" disabled>Plus Only</button>
                <% } %>
            </div>
        </div>

        <!-- CSS Certificate -->
        <div class="col-md-4">
            <div class="cert-card">
                <h3>CSS Tutorial</h3>
                <p>Certificate for completing CSS course.</p>
                <% if(currentUser.getIsPlus()) { %>
                    <form action="GenerateCertificateServlet" method="post">
                        <input type="hidden" name="course" value="CSS">
                        <button class="btn btn-success w-100">Get Certificate</button>
                    </form>
                <% } else { %>
                    <button class="btn btn-secondary w-100" disabled>Plus Only</button>
                <% } %>
            </div>
        </div>

        <!-- Java Certificate -->
        <div class="col-md-4">
            <div class="cert-card">
                <h3>Java Tutorial</h3>
                <p>Certificate for completing Java course.</p>
                <% if(currentUser.getIsPlus()) { %>
                    <form action="GenerateCertificateServlet" method="post">
                        <input type="hidden" name="course" value="Java">
                        <button class="btn btn-success w-100">Get Certificate</button>
                    </form>
                <% } else { %>
                    <button class="btn btn-secondary w-100" disabled>Plus Only</button>
                <% } %>
            </div>
        </div>

    </div>
</div>

</body>
</html>