<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Python Tutorial</title>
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
        <h5>Python Basics</h5>

        <button class="dropdown-btn">Python Tutorial &#x25BC;</button>
        <div class="dropdown-container">
            <a onclick="showSection('home')">Python Tutorial</a>
            <a onclick="showSection('intro')">Introduction</a>
            <a onclick="showSection('variables')">Variables</a>
        </div>

        <button class="dropdown-btn">Python Operators &#x25BC;</button>
        <div class="dropdown-container">
            <a onclick="showSection('operators')">Operators</a>
            <a onclick="showSection('conditions')">Conditional Statements</a>
            <a onclick="showSection('loops')">Loops</a>
        </div>

        <button class="dropdown-btn">Python Functions & Data &#x25BC;</button>
        <div class="dropdown-container">
            <a onclick="showSection('functions')">Functions</a>
            <a onclick="showSection('lists')">Lists</a>
            <a onclick="showSection('dicts')">Dictionaries</a>
        </div>
    </div>

    <div class="content">

        <!-- Home -->
        <div id="home" class="section active">
            <h1>Python Tutorial</h1>
            <p>Python is a high-level, interpreted programming language that emphasizes readability and simplicity. It is widely used in web development, data analysis, machine learning, automation, and more.</p>
        </div>

        <!-- Introduction -->
        <div id="intro" class="section">
            <h1>Python Introduction</h1>
            <p>Python was created by Guido van Rossum and first released in 1991. It supports multiple programming paradigms, including procedural, object-oriented, and functional programming.</p>
            <pre>
print("Hello, Python!")
            </pre>
        </div>

        <!-- Variables -->
        <div id="variables" class="section">
            <h1>Python Variables</h1>
            <p>Variables store data values. Python is dynamically typed, so you don't need to declare a type explicitly.</p>
            <pre>
name = "Alice"
age = 25
is_student = True
            </pre>
        </div>

        <!-- Operators -->
        <div id="operators" class="section">
            <h1>Python Operators</h1>
            <p>Operators perform operations on values. Examples include:</p>
            <pre>
# Arithmetic
x = 5 + 3

# Comparison
y = (5 == 5)

# Logical
z = (True and False)
            </pre>
        </div>

        <!-- Conditional Statements -->
        <div id="conditions" class="section">
            <h1>Conditional Statements</h1>
            <p>Python uses <strong>if</strong>, <strong>elif</strong>, and <strong>else</strong> to make decisions.</p>
            <pre>
age = 18
if age >= 18:
    print("Adult")
else:
    print("Minor")
            </pre>
        </div>

        <!-- Loops -->
        <div id="loops" class="section">
            <h1>Loops in Python</h1>
            <p>Loops repeat code multiple times. Common loops: <strong>for</strong> and <strong>while</strong>.</p>
            <pre>
# For loop
for i in range(5):
    print(i)

# While loop
count = 0
while count &lt; 5:
    print(count)
    count += 1
            </pre>
        </div>

        <!-- Functions -->
        <div id="functions" class="section">
            <h1>Python Functions</h1>
            <p>Functions group code into reusable blocks.</p>
            <pre>
def greet(name):
    return "Hello " + name

print(greet("Alice"))
            </pre>
        </div>

        <!-- Lists -->
        <div id="lists" class="section">
            <h1>Python Lists</h1>
            <p>Lists store multiple items in a single variable.</p>
            <pre>
fruits = ["apple", "banana", "cherry"]
print(fruits[0])  # apple
fruits.append("orange")
            </pre>
        </div>

        <!-- Dictionaries -->
        <div id="dicts" class="section">
            <h1>Python Dictionaries</h1>
            <p>Dictionaries store key-value pairs.</p>
            <pre>
person = {"name": "Alice", "age": 25}
print(person["name"])  # Alice
person["city"] = "New York"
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