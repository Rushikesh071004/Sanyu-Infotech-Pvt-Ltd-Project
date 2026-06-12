<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>JavaScript Tutorial</title>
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
        <h5>JavaScript Basics</h5>

        <button class="dropdown-btn">JS Tutorial &#x25BC;</button>
        <div class="dropdown-container">
            <a onclick="showSection('home')">JavaScript Tutorial</a>
            <a onclick="showSection('intro')">JS Introduction</a>
            <a onclick="showSection('variables')">Variables</a>
        </div>

        <button class="dropdown-btn">JS Operators &#x25BC;</button>
        <div class="dropdown-container">
            <a onclick="showSection('operators')">Operators</a>
            <a onclick="showSection('functions')">Functions</a>
            <a onclick="showSection('conditions')">Conditional Statements</a>
        </div>

        <button class="dropdown-btn">JS Loops & DOM &#x25BC;</button>
        <div class="dropdown-container">
            <a onclick="showSection('loops')">Loops</a>
            <a onclick="showSection('dom')">DOM Manipulation</a>
        </div>
    </div>

    <div class="content">

        <!-- Home -->
        <div id="home" class="section active">
            <h1>JavaScript Tutorial</h1>
            <p>JavaScript is a high-level, interpreted programming language used to create dynamic content on websites. It runs in the browser and can manipulate HTML, CSS, and user interactions.</p>
        </div>

        <!-- Introduction -->
        <div id="intro" class="section">
            <h1>JavaScript Introduction</h1>
            <p>JavaScript was created in 1995 by Brendan Eich. It allows developers to make webpages interactive, such as responding to clicks, updating content dynamically, and creating animations.</p>
            <pre>
&lt;!DOCTYPE html&gt;
&lt;html&gt;
&lt;body&gt;
  &lt;h1&gt;Hello JavaScript&lt;/h1&gt;
  &lt;script&gt;
    alert("Welcome to JavaScript!");
  &lt;/script&gt;
&lt;/body&gt;
&lt;/html&gt;
            </pre>
        </div>

        <!-- Variables -->
        <div id="variables" class="section">
            <h1>JavaScript Variables</h1>
            <p>Variables store data values. Use <strong>let</strong>, <strong>const</strong>, or <strong>var</strong> to declare them.</p>
            <pre>
let name = "John";
const age = 25;
var isStudent = true;
            </pre>
        </div>

        <!-- Operators -->
        <div id="operators" class="section">
            <h1>JavaScript Operators</h1>
            <p>Operators perform operations on values. Examples:</p>
            <pre>
// Arithmetic
let sum = 5 + 3;

// Comparison
let isEqual = (5 == 5);

// Logical
let result = (true && false);
            </pre>
        </div>

        <!-- Functions -->
        <div id="functions" class="section">
            <h1>JavaScript Functions</h1>
            <p>Functions group code into reusable blocks. They can take parameters and return values.</p>
            <pre>
function greet(name) {
  return "Hello " + name;
}
console.log(greet("Alice"));
            </pre>
        </div>

        <!-- Conditional Statements -->
        <div id="conditions" class="section">
            <h1>Conditional Statements</h1>
            <p>Use <strong>if</strong>, <strong>else if</strong>, and <strong>else</strong> to perform actions based on conditions.</p>
            <pre>
let age = 18;
if(age >= 18){
  console.log("Adult");
} else {
  console.log("Minor");
}
            </pre>
        </div>

        <!-- Loops -->
        <div id="loops" class="section">
            <h1>Loops in JavaScript</h1>
            <p>Loops repeat code multiple times. Examples include <strong>for</strong>, <strong>while</strong>, and <strong>do...while</strong>.</p>
            <pre>
for(let i=0; i<5; i++){
  console.log(i);
}
            </pre>
        </div>

        <!-- DOM Manipulation -->
        <div id="dom" class="section">
            <h1>DOM Manipulation</h1>
            <p>The Document Object Model (DOM) represents the page structure. JavaScript can access and modify HTML elements.</p>
            <pre>
document.getElementById("demo").innerHTML = "Hello World!";
document.querySelector("h1").style.color = "red";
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