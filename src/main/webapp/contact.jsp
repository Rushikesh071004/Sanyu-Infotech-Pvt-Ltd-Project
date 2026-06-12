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
<title>Contact Us - Skills IT Academy</title>
<%@ include file="./common/links.jsp" %>
<style>
body {
    font-family: 'Segoe UI', sans-serif;
    background-color: #f9f9f9;
    margin: 0;
}

/* Hero Section */
.hero {
    background: linear-gradient(to right, #FF5722, #FF7043);
    color: white;
    text-align: center;
    padding: 80px 20px 60px 20px;
    border-radius: 0 0 20px 20px;
}
.hero h1 {
    font-size: 3rem;
    margin-bottom: 15px;
}
.hero p {
    font-size: 1.2rem;
}

/* Contact Form Section */
.section {
    max-width: 900px;
    margin: 50px auto 100px auto;
    padding: 0 20px;
}
.contact-form {
    background: white;
    padding: 30px;
    border-radius: 12px;
    box-shadow: 0 6px 20px rgba(0,0,0,0.1);
}
.contact-form h2 {
    margin-bottom: 25px;
    text-align: center;
    color: #333;
}
.contact-form .form-group {
    margin-bottom: 15px;
}
.contact-form .form-control {
    height: 45px;
    font-size: 14px;
    padding: 8px 12px;
}
.contact-form textarea.form-control {
    height: 120px;
    resize: none;
}
.contact-form button {
    width: 100%;
    padding: 12px;
    font-weight: 600;
    border-radius: 8px;
}

/* Info Section */
.info {
    text-align: center;
    margin-top: 40px;
}
.info h3 {
    margin-bottom: 10px;
    color: #333;
}
.info p {
    color: #555;
    font-size: 14px;
}
</style>
</head>
<body>

<%@ include file="./common/header.jsp" %>

<!-- Hero Section -->
<section class="hero">
    <h1>Contact Us</h1>
    <p>Have questions or suggestions? We’re here to help! Fill out the form below and we’ll get back to you shortly.</p>
</section>

<!-- Contact Form -->
<section class="section">
    <div class="contact-form">
        <h2>Get in Touch</h2>
        <% 
            String error = (String) request.getAttribute("errorMsg");
            String success = (String) request.getAttribute("successMsg");
            if(error != null){ %>
                <div class="alert alert-danger text-center"><%= error %></div>
        <% } else if(success != null){ %>
                <div class="alert alert-success text-center"><%= success %></div>
        <% } %>

        <form action="ContactServlet" method="post">
            <div class="form-group">
                <input type="text" class="form-control" name="name" placeholder="Your Name" required>
            </div>
            <div class="form-group">
                <input type="email" class="form-control" name="email" placeholder="Your Email" required>
            </div>
            <div class="form-group">
                <input type="text" class="form-control" name="subject" placeholder="Subject" required>
            </div>
            <div class="form-group">
                <textarea class="form-control" name="message" placeholder="Message" required></textarea>
            </div>
            <button type="submit" class="btn btn-primary">Send Message</button>
        </form>

        <!-- Contact Info -->
        <div class="info mt-4">
            <h3>Our Contact Info</h3>
            <p>Email: support@skillsitacademy.com</p>
            <p>Phone: +91 9876543210</p>
            <p>Address: 123, Tech Park, Pune, India</p>
        </div>
    </div>
</section>

<%@ include file="./common/footer.jsp" %>

</body>
</html>