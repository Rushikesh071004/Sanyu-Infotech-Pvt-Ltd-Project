<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>PHP Tutorial</title>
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
        <h5>PHP Basics</h5>

        <button class="dropdown-btn">PHP Tutorial &#x25BC;</button>
        <div class="dropdown-container">
            <a onclick="showSection('home')">PHP Tutorial</a>
            <a onclick="showSection('intro')">Introduction</a>
            <a onclick="showSection('setup')">Setup & Hello World</a>
        </div>

        <button class="dropdown-btn">PHP Syntax &#x25BC;</button>
        <div class="dropdown-container">
            <a onclick="showSection('variables')">Variables</a>
            <a onclick="showSection('datatypes')">Data Types</a>
            <a onclick="showSection('operators')">Operators</a>
        </div>

        <button class="dropdown-btn">PHP Advanced &#x25BC;</button>
        <div class="dropdown-container">
            <a onclick="showSection('functions')">Functions</a>
            <a onclick="showSection('arrays')">Arrays</a>
            <a onclick="showSection('forms')">Forms</a>
        </div>
    </div>

    <div class="content">

        <!-- Home -->
        <div id="home" class="section active">
            <h1>PHP Tutorial</h1>
            <p>PHP (Hypertext Preprocessor) is a server-side scripting language used to create dynamic web pages. It integrates easily with databases like MySQL and works on all major web servers.</p>
        </div>

        <!-- Introduction -->
        <div id="intro" class="section">
            <h1>Introduction</h1>
            <p>PHP was created by Rasmus Lerdorf in 1994. It runs on the server and outputs HTML to the browser. PHP is widely used in web development for creating dynamic content and interacting with databases.</p>
        </div>

        <!-- Setup & Hello World -->
        <div id="setup" class="section">
            <h1>Setup & Hello World</h1>
            <pre>
&lt;?php
echo "Hello World!";
?&gt;
            </pre>
        </div>

        <!-- Variables -->
        <div id="variables" class="section">
            <h1>Variables</h1>
            <p>Variables in PHP start with <strong>$</strong> and store values.</p>
            <pre>
$name = "Alice";
$age = 25;
$is_student = true;
            </pre>
        </div>

        <!-- Data Types -->
        <div id="datatypes" class="section">
            <h1>Data Types</h1>
            <p>Common PHP data types:</p>
            <pre>
String    // Text
Integer   // Whole numbers
Float     // Decimal numbers
Boolean   // true or false
Array     // Collections
            </pre>
        </div>

        <!-- Operators -->
        <div id="operators" class="section">
            <h1>Operators</h1>
            <p>Operators perform operations on values:</p>
            <pre>
// Arithmetic
$sum = 5 + 3;

// Comparison
$isEqual = (5 == 5);

// Logical
$result = (true && false);
            </pre>
        </div>

        <!-- Functions -->
        <div id="functions" class="section">
            <h1>Functions</h1>
            <p>Functions group reusable code blocks.</p>
            <pre>
function greet($name){
    return "Hello " . $name;
}
echo greet("Alice");
            </pre>
        </div>

        <!-- Arrays -->
        <div id="arrays" class="section">
            <h1>Arrays</h1>
            <p>Arrays store multiple values.</p>
            <pre>
$fruits = array("apple", "banana", "cherry");
echo $fruits[0];  // apple
$fruits[] = "orange";
            </pre>
        </div>

        <!-- Forms -->
        <div id="forms" class="section">
            <h1>Forms</h1>
            <p>PHP can handle form submissions:</p>
            <pre>
&lt;form method="post" action="process.php"&gt;
  Name: &lt;input type="text" name="name"&gt;
  &lt;input type="submit"&gt;
&lt;/form&gt;

&lt;?php
$name = $_POST['name'];
echo "Hello " . $name;
?&gt;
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