<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>HTML Tutorial</title>
<%@ include file="./common/links.jsp" %>

<style>
/* Layout */
.main-layout {
    display: flex;
    max-width: 1200px;
    margin: 30px auto;
    gap: 20px;
    font-family: Arial, sans-serif;
}

/* Sidebar */
.sideber {
    flex: 0 0 250px;
    background-color: #fff;
    border-radius: 10px;
    padding: 20px;
    max-height: 80vh;
    overflow-y: auto;
    position: sticky;
    top: 30px;
    box-shadow: 0 0 15px rgba(0,0,0,0.05);
}

.sideber h5 {
    color: #ff6600;
    margin-bottom: 15px;
}

.dropdown-btn {
    width: 100%;
    padding: 10px 15px;
    font-size: 16px;
    border: none;
    background-color: #f1f1f1;
    color: #333;
    cursor: pointer;
    outline: none;
    border-radius: 5px;
    margin-bottom: 5px;
    transition: 0.3s;
    text-align: left;
}

.dropdown-btn:hover {
    background-color: #ff6600;
    color: #fff;
}

.dropdown-container {
    display: none;
    padding-left: 10px;
    margin-bottom: 10px;
}

.dropdown-container a {
    display: block;
    padding: 8px 10px;
    text-decoration: none;
    color: #555;
    border-radius: 5px;
    transition: 0.3s;
}

.dropdown-container a:hover {
    background-color: #ff6600;
    color: #fff;
}

/* Content */
.content {
    flex: 1;
    background-color: #fff;
    padding: 30px;
    border-radius: 10px;
    min-height: 500px;
    box-shadow: 0 0 15px rgba(0,0,0,0.05);
}

.content h1 {
    color: #ff6600;
    margin-bottom: 15px;
}

.content p {
    font-size: 16px;
    line-height: 1.7;
    color: #333;
    margin-bottom: 15px;
}

.content pre {
    background-color: #f4f4f4;
    padding: 15px;
    border-radius: 5px;
    overflow-x: auto;
    border-left: 4px solid #ff6600;
}

/* Section hide/show */
.section {
    display: none;
}

.section.active {
    display: block;
}

/* Responsive */
@media(max-width: 992px) {
    .main-layout {
        flex-direction: column;
    }

    .sideber {
        height: auto;
        max-height: none;
        position: relative;
        top: 0;
    }
}
</style>
</head>
<body>
<%@ include file="./common/header.jsp" %>

<div class="main-layout">
    <div class="sideber">
        <h5>HTML Basics</h5>

        <button class="dropdown-btn">HTML Tutorial &#x25BC;</button>
        <div class="dropdown-container">
            <a onclick="showSection('home')">HTML Tutorial</a>
            <a onclick="showSection('intro')">HTML Introduction</a>
            <a onclick="showSection('elements')">HTML Elements</a>
        </div>

        <button class="dropdown-btn">HTML Tags &#x25BC;</button>
        <div class="dropdown-container">
            <a onclick="showSection('headings')">HTML Headings</a>
            <a onclick="showSection('paragraphs')">HTML Paragraphs</a>
            <a onclick="showSection('links')">HTML Links</a>
        </div>

        <button class="dropdown-btn">HTML Forms &#x25BC;</button>
        <div class="dropdown-container">
            <a onclick="showSection('forms')">HTML Forms</a>
        </div>
    </div>

    <div class="content">

        <!-- Home -->
        <div id="home" class="section active">
            <h1>HTML Tutorial</h1>
            <p>HTML (HyperText Markup Language) is the standard language used to create web pages. It structures content on the web using tags and elements.</p>
            <p>Web browsers read HTML files and render them as web pages that users can see and interact with.</p>
        </div>

        <!-- Introduction -->
        <div id="intro" class="section">
            <h1>HTML Introduction</h1>
            <p>HTML was created by <strong>Tim Berners-Lee</strong> in 1991. It uses tags enclosed in &lt;&gt; to define elements such as headings, paragraphs, links, images, and more.</p>
            <pre>
&lt;!DOCTYPE html&gt;
&lt;html&gt;
  &lt;head&gt;
    &lt;title&gt;My First Page&lt;/title&gt;
  &lt;/head&gt;
  &lt;body&gt;
    &lt;h1&gt;Hello World&lt;/h1&gt;
    &lt;p&gt;This is my first HTML page.&lt;/p&gt;
  &lt;/body&gt;
&lt;/html&gt;
            </pre>
        </div>

        <!-- Elements -->
        <div id="elements" class="section">
            <h1>HTML Elements</h1>
            <p>An HTML element usually consists of a <strong>start tag</strong>, <strong>content</strong>, and an <strong>end tag</strong>.</p>
            <pre>
&lt;p&gt;This is a paragraph.&lt;/p&gt;
&lt;a href="https://example.com"&gt;This is a link&lt;/a&gt;
            </pre>
            <p>Some elements are empty and do not have content, like &lt;br&gt; or &lt;img&gt;.</p>
        </div>

        <!-- Headings -->
        <div id="headings" class="section">
            <h1>HTML Headings</h1>
            <p>Headings are defined with &lt;h1&gt; to &lt;h6&gt;. &lt;h1&gt; is the largest heading, &lt;h6&gt; the smallest.</p>
            <pre>
&lt;h1&gt;Main Heading&lt;/h1&gt;
&lt;h2&gt;Sub Heading&lt;/h2&gt;
&lt;h3&gt;Sub-sub Heading&lt;/h3&gt;
            </pre>
        </div>

        <!-- Paragraphs -->
        <div id="paragraphs" class="section">
            <h1>HTML Paragraphs</h1>
            <p>Paragraphs are defined with &lt;p&gt;. They automatically add some spacing before and after the text.</p>
            <pre>
&lt;p&gt;This is a paragraph.&lt;/p&gt;
&lt;p&gt;This is another paragraph.&lt;/p&gt;
            </pre>
        </div>

        <!-- Links -->
        <div id="links" class="section">
            <h1>HTML Links</h1>
            <p>Links are created using the &lt;a&gt; tag. Use the <strong>href</strong> attribute to define the URL.</p>
            <pre>
&lt;a href="https://example.com"&gt;Visit Example&lt;/a&gt;
            </pre>
        </div>

        <!-- Forms -->
        <div id="forms" class="section">
            <h1>HTML Forms</h1>
            <p>Forms are used to collect user input. They include text fields, radio buttons, checkboxes, and submit buttons.</p>
            <pre>
&lt;form action="/submit" method="post"&gt;
  &lt;input type="text" name="username"&gt;
  &lt;input type="password" name="password"&gt;
  &lt;input type="submit" value="Submit"&gt;
&lt;/form&gt;
            </pre>
        </div>

    </div>
</div>

<%@ include file="./common/footer.jsp" %>

<script>
// Show/Hide sections
function showSection(id){
    document.querySelectorAll('.section').forEach(sec => sec.classList.remove('active'));
    document.getElementById(id).classList.add('active');
}

// Dropdown functionality
const dropdowns = document.getElementsByClassName("dropdown-btn");
for (let i = 0; i < dropdowns.length; i++) {
    dropdowns[i].addEventListener("click", function() {
        this.classList.toggle("active-btn");
        const dropdownContent = this.nextElementSibling;
        if (dropdownContent.style.display === "block") {
            dropdownContent.style.display = "none";
        } else {
            dropdownContent.style.display = "block";
        }
    });
}
</script>

</body>
</html>