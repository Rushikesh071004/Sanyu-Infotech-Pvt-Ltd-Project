<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Our Services | YourWebsite</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<style>
    * { box-sizing: border-box; margin:0; padding:0; font-family: Arial, sans-serif; }

    body { background-color: #f4f6f9; }

    /* Header */
    header {
        background-color: #2c3e50;
        color: white;
        padding: 20px;
        text-align: center;
        font-size: 28px;
        font-weight: bold;
    }

    /* Navigation */
    nav {
        background-color: #34495e;
        display: flex;
        justify-content: center;
        flex-wrap: wrap;
        gap: 20px;
        padding: 10px 0;
    }
    nav a {
        color: white;
        text-decoration: none;
        font-size: 16px;
        padding: 8px 16px;
        border-radius: 5px;
        transition: 0.3s;
    }
    nav a:hover { background-color: #1abc9c; }

    /* Main container */
    .container {
        max-width: 1200px;
        margin: 40px auto;
        padding: 0 20px;
    }

    h2 {
        text-align: center;
        margin-bottom: 40px;
        color: #2c3e50;
    }

    /* Services grid */
    .services {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
        gap: 20px;
    }
    .service-card {
        background-color: white;
        padding: 30px 20px;
        border-radius: 10px;
        box-shadow: 0 5px 20px rgba(0,0,0,0.1);
        text-align: center;
        transition: 0.3s;
    }
    .service-card:hover {
        transform: translateY(-10px);
        box-shadow: 0 10px 25px rgba(0,0,0,0.15);
    }
    .service-card i {
        font-size: 40px;
        color: #1abc9c;
        margin-bottom: 15px;
    }
    .service-card h3 {
        margin-bottom: 15px;
        color: #2c3e50;
    }
    .service-card p {
        color: #555;
        font-size: 14px;
    }

    /* Call to Action */
    .cta {
        background-color: #1abc9c;
        color: white;
        text-align: center;
        padding: 40px 20px;
        border-radius: 10px;
        margin-top: 50px;
    }
    .cta h2 { margin-bottom: 20px; }
    .cta button {
        background-color: white;
        color: #1abc9c;
        border: none;
        padding: 12px 25px;
        font-size: 16px;
        border-radius: 5px;
        cursor: pointer;
        transition: 0.3s;
    }
    .cta button:hover {
        background-color: #16a085;
        color: white;
    }

    /* Footer */
    footer {
        text-align: center;
        padding: 15px;
        margin-top: 50px;
        background-color: #34495e;
        color: white;
        border-radius: 10px;
    }

    /* Responsive text */
    @media(max-width:600px){
        header { font-size: 24px; }
        nav a { font-size: 14px; padding: 6px 12px; }
    }
</style>
<!-- Add font-awesome icons CDN for service icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"/>
</head>
<body>

<header>YourWebsite Services</header>
<nav>
    <a href="index.jsp">Home</a>
    <a href="services.jsp">Services</a>
    <a href="tutorials.jsp">Tutorials</a>
    <a href="contact.jsp">Contact</a>
</nav>

<div class="container">
    <h2>Our Professional Services</h2>

    <div class="services">
        <div class="service-card">
            <i class="fas fa-code"></i>
            <h3>Web Development</h3>
            <p>Build responsive and dynamic websites using modern technologies including HTML, CSS, JavaScript, and JSP/Servlets.</p>
        </div>

        <div class="service-card">
            <i class="fas fa-database"></i>
            <h3>Database Management</h3>
            <p>Design and manage efficient databases, perform queries, optimize data storage, and ensure high availability.</p>
        </div>

        <div class="service-card">
            <i class="fas fa-mobile-alt"></i>
            <h3>Mobile App Development</h3>
            <p>Create user-friendly mobile applications for Android and iOS with seamless performance and modern UI.</p>
        </div>

        <div class="service-card">
            <i class="fas fa-chart-line"></i>
            <h3>SEO Optimization</h3>
            <p>Improve website visibility and traffic using search engine optimization techniques and performance analytics.</p>
        </div>

        <div class="service-card">
            <i class="fas fa-cloud"></i>
            <h3>Cloud Solutions</h3>
            <p>Deploy and manage cloud-based applications with scalability, security, and cost efficiency in mind.</p>
        </div>

        <div class="service-card">
            <i class="fas fa-bullhorn"></i>
            <h3>Digital Marketing</h3>
            <p>Promote your brand online with social media campaigns, email marketing, and strategic content creation.</p>
        </div>
    </div>

    <div class="cta">
        <h2>Want to start a project with us?</h2>
        <p>Contact our team today and get a free consultation for your business needs.</p>
        <button onclick="window.location.href='contact.jsp'">Contact Us</button>
    </div>
</div>

<footer>&copy; 2026 YourWebsite | All Rights Reserved</footer>

</body>
</html>