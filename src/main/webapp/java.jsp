<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Java Tutorial</title>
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
        <h5>Java Basics</h5>

        <button class="dropdown-btn">Java Tutorial &#x25BC;</button>
        <div class="dropdown-container">
            <a onclick="showSection('home')">Java Tutorial</a>
            <a onclick="showSection('intro')">Introduction</a>
            <a onclick="showSection('setup')">Setup & Hello World</a>
        </div>

        <button class="dropdown-btn">Java Syntax &#x25BC;</button>
        <div class="dropdown-container">
            <a onclick="showSection('variables')">Variables</a>
            <a onclick="showSection('datatype')">Data Types</a>
            <a onclick="showSection('operators')">Operators</a>
        </div>

        <button class="dropdown-btn">Java OOP &#x25BC;</button>
        <div class="dropdown-container">
            <a onclick="showSection('classes')">Classes & Objects</a>
            <a onclick="showSection('methods')">Methods</a>
            <a onclick="showSection('inheritance')">Inheritance</a>
        </div>
    </div>

    <div class="content">

        <!-- Home -->
        <div id="home" class="section active">
            <h1>Java Tutorial</h1>
            <p>Java is a high-level, object-oriented programming language used for building web apps, desktop software, mobile apps, and more. Java programs run on the Java Virtual Machine (JVM), making them platform-independent.</p>
        </div>

        <!-- Introduction -->
        <div id="intro" class="section">
            <h1>Introduction</h1>
            <p>Java was developed by Sun Microsystems. It follows the principle "Write Once, Run Anywhere". Java programs are compiled into bytecode which can run on any system with a JVM.</p>
        </div>

        <!-- Setup & Hello World -->
        <div id="setup" class="section">
            <h1>Setup & Hello World</h1>
            <pre>
public class HelloWorld {
    public static void main(String[] args) {
        System.out.println("Hello World");
    }
}
            </pre>
        </div>

        <!-- Variables -->
        <div id="variables" class="section">
            <h1>Variables</h1>
            <p>Variables store data values. You must declare them with a type before use.</p>
            <pre>
int age = 25;
double salary = 50000.50;
String name = "Alice";
            </pre>
        </div>

        <!-- Data Types -->
        <div id="datatype" class="section">
            <h1>Data Types</h1>
            <p>Common data types in Java:</p>
            <pre>
int      // Integer
double   // Decimal numbers
char     // Single character
boolean  // true or false
String   // Text
            </pre>
        </div>

        <!-- Operators -->
        <div id="operators" class="section">
            <h1>Operators</h1>
            <p>Operators perform operations on values:</p>
            <pre>
// Arithmetic
int sum = 5 + 3;

// Comparison
boolean isEqual = (5 == 5);

// Logical
boolean result = (true && false);
            </pre>
        </div>

        <!-- Classes & Objects -->
        <div id="classes" class="section">
            <h1>Classes & Objects</h1>
            <p>Java is object-oriented. Classes define objects and their behaviors.</p>
            <pre>
class Person {
    String name;
    int age;
}

Person p1 = new Person();
p1.name = "Alice";
p1.age = 25;
            </pre>
        </div>

        <!-- Methods -->
        <div id="methods" class="section">
            <h1>Methods</h1>
            <p>Methods define behaviors for objects.</p>
            <pre>
class Calculator {
    int add(int a, int b) {
        return a + b;
    }
}
Calculator calc = new Calculator();
System.out.println(calc.add(5, 3));
            </pre>
        </div>

        <!-- Inheritance -->
        <div id="inheritance" class="section">
            <h1>Inheritance</h1>
            <p>Java supports inheritance, allowing classes to inherit properties and methods from other classes.</p>
            <pre>
class Animal {
    void eat() { System.out.println("Eating"); }
}
class Dog extends Animal {
    void bark() { System.out.println("Barking"); }
}

Dog d = new Dog();
d.eat();
d.bark();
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