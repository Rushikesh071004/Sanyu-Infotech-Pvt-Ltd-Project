<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Bootstrap Tutorial</title>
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
        <h5>Bootstrap Basics</h5>

        <button class="dropdown-btn">Introduction &#x25BC;</button>
        <div class="dropdown-container">
            <a onclick="showSection('home')">What is Bootstrap?</a>
            <a onclick="showSection('setup')">Setup</a>
            <a onclick="showSection('grid')">Grid System</a>
        </div>

        <button class="dropdown-btn">Components &#x25BC;</button>
        <div class="dropdown-container">
            <a onclick="showSection('buttons')">Buttons</a>
            <a onclick="showSection('cards')">Cards</a>
            <a onclick="showSection('navbar')">Navbar</a>
        </div>

        <button class="dropdown-btn">Utilities &#x25BC;</button>
        <div class="dropdown-container">
            <a onclick="showSection('colors')">Colors</a>
            <a onclick="showSection('spacing')">Spacing</a>
            <a onclick="showSection('typography')">Typography</a>
        </div>
    </div>

    <div class="content">

        <!-- Home -->
        <div id="home" class="section active">
            <h1>What is Bootstrap?</h1>
            <p>Bootstrap is a popular HTML, CSS, and JS framework for building responsive and mobile-first websites quickly.</p>
        </div>

        <!-- Setup -->
        <div id="setup" class="section">
            <h1>Setup</h1>
            <p>You can use Bootstrap by including its CDN links in your HTML file:</p>
            <pre>
&lt;link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"&gt;
&lt;script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"&gt;&lt;/script&gt;
            </pre>
        </div>

        <!-- Grid -->
        <div id="grid" class="section">
            <h1>Grid System</h1>
            <p>Bootstrap uses a 12-column grid system to create responsive layouts:</p>
            <pre>
&lt;div class="container"&gt;
  &lt;div class="row"&gt;
    &lt;div class="col"&gt;Column 1&lt;/div&gt;
    &lt;div class="col"&gt;Column 2&lt;/div&gt;
  &lt;/div&gt;
&lt;/div&gt;
            </pre>
        </div>

        <!-- Buttons -->
        <div id="buttons" class="section">
            <h1>Buttons</h1>
            <p>Bootstrap provides pre-styled buttons:</p>
            <pre>
&lt;button class="btn btn-primary"&gt;Primary&lt;/button&gt;
&lt;button class="btn btn-success"&gt;Success&lt;/button&gt;
            </pre>
        </div>

        <!-- Cards -->
        <div id="cards" class="section">
            <h1>Cards</h1>
            <p>Cards are flexible content containers:</p>
            <pre>
&lt;div class="card" style="width: 18rem;"&gt;
  &lt;div class="card-body"&gt;
    &lt;h5 class="card-title"&gt;Card Title&lt;/h5&gt;
    &lt;p class="card-text"&gt;Some text.&lt;/p&gt;
    &lt;a href="#" class="btn btn-primary"&gt;Go somewhere&lt;/a&gt;
  &lt;/div&gt;
&lt;/div&gt;
            </pre>
        </div>

        <!-- Navbar -->
        <div id="navbar" class="section">
            <h1>Navbar</h1>
            <p>Bootstrap makes responsive navbars easy:</p>
            <pre>
&lt;nav class="navbar navbar-expand-lg navbar-light bg-light"&gt;
  &lt;a class="navbar-brand" href="#"&gt;Brand&lt;/a&gt;
&lt;/nav&gt;
            </pre>
        </div>

        <!-- Colors -->
        <div id="colors" class="section">
            <h1>Colors</h1>
            <p>Bootstrap has built-in text and background colors:</p>
            <pre>
&lt;p class="text-primary"&gt;Primary Text&lt;/p&gt;
&lt;div class="bg-success text-white"&gt;Success Background&lt;/div&gt;
            </pre>
        </div>

        <!-- Spacing -->
        <div id="spacing" class="section">
            <h1>Spacing</h1>
            <p>Bootstrap provides margin (m) and padding (p) utilities:</p>
            <pre>
&lt;div class="mt-3 mb-3 p-2"&gt;Content&lt;/div&gt;
            </pre>
        </div>

        <!-- Typography -->
        <div id="typography" class="section">
            <h1>Typography</h1>
            <p>Bootstrap provides text alignment, headings, and font utilities:</p>
            <pre>
&lt;h1 class="display-4"&gt;Big Heading&lt;/h1&gt;
&lt;p class="text-center"&gt;Centered paragraph&lt;/p&gt;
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