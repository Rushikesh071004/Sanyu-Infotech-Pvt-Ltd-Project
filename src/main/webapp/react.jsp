<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>React Tutorial</title>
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
    color: #61dafb;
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
    background-color: #61dafb;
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
    background-color: #61dafb;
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
    color: #61dafb;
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
    border-left: 4px solid #61dafb;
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
        <h5>React Basics</h5>

        <button class="dropdown-btn">Introduction &#x25BC;</button>
        <div class="dropdown-container">
            <a onclick="showSection('home')">What is React?</a>
            <a onclick="showSection('setup')">Setup</a>
            <a onclick="showSection('jsx')">JSX</a>
        </div>

        <button class="dropdown-btn">Components &#x25BC;</button>
        <div class="dropdown-container">
            <a onclick="showSection('functionComponent')">Functional Components</a>
            <a onclick="showSection('classComponent')">Class Components</a>
            <a onclick="showSection('props')">Props</a>
            <a onclick="showSection('state')">State</a>
        </div>

        <button class="dropdown-btn">Advanced &#x25BC;</button>
        <div class="dropdown-container">
            <a onclick="showSection('events')">Handling Events</a>
            <a onclick="showSection('lifecycle')">Lifecycle Methods</a>
            <a onclick="showSection('hooks')">Hooks</a>
        </div>
    </div>

    <div class="content">

        <!-- Home -->
        <div id="home" class="section active">
            <h1>What is React?</h1>
            <p>React is a popular JavaScript library for building user interfaces. It allows developers to create reusable UI components and efficiently update the DOM.</p>
        </div>

        <!-- Setup -->
        <div id="setup" class="section">
            <h1>Setup</h1>
            <p>You can create a React project using Create React App:</p>
            <pre>
npx create-react-app my-app
cd my-app
npm start
            </pre>
        </div>

        <!-- JSX -->
        <div id="jsx" class="section">
            <h1>JSX</h1>
            <p>JSX is a syntax extension for JavaScript used in React to describe UI elements:</p>
            <pre>
const element = &lt;h1&gt;Hello, React!&lt;/h1&gt;;
            </pre>
        </div>

        <!-- Functional Components -->
        <div id="functionComponent" class="section">
            <h1>Functional Components</h1>
            <p>Functional components are simple JavaScript functions that return JSX:</p>
            <pre>
function Welcome(props) {
  return &lt;h1&gt;Hello, {props.name}&lt;/h1&gt;;
}
            </pre>
        </div>

        <!-- Class Components -->
        <div id="classComponent" class="section">
            <h1>Class Components</h1>
            <p>Class components are ES6 classes that extend React.Component:</p>
            <pre>
class Welcome extends React.Component {
  render() {
    return &lt;h1&gt;Hello, {this.props.name}&lt;/h1&gt;;
  }
}
            </pre>
        </div>

        <!-- Props -->
        <div id="props" class="section">
            <h1>Props</h1>
            <p>Props are used to pass data from parent to child components:</p>
            <pre>
function Greet(props) {
  return &lt;h1&gt;Hello, {props.name}&lt;/h1&gt;;
}
&lt;Greet name="Alice" /&gt;
            </pre>
        </div>

        <!-- State -->
        <div id="state" class="section">
            <h1>State</h1>
            <p>State allows components to maintain dynamic data:</p>
            <pre>
class Counter extends React.Component {
  constructor(props) {
    super(props);
    this.state = {count: 0};
  }
  render() {
    return &lt;div&gt;{this.state.count}&lt;/div&gt;;
  }
}
            </pre>
        </div>

        <!-- Events -->
        <div id="events" class="section">
            <h1>Handling Events</h1>
            <p>React uses camelCase for event handlers:</p>
            <pre>
&lt;button onClick={handleClick}&gt;Click Me&lt;/button&gt;
            </pre>
        </div>

        <!-- Lifecycle Methods -->
        <div id="lifecycle" class="section">
            <h1>Lifecycle Methods</h1>
            <p>Class components have lifecycle methods such as componentDidMount and componentDidUpdate.</p>
            <pre>
componentDidMount() {
  console.log("Component mounted!");
}
            </pre>
        </div>

        <!-- Hooks -->
        <div id="hooks" class="section">
            <h1>Hooks</h1>
            <p>Hooks allow functional components to use state and other features:</p>
            <pre>
import { useState } from 'react';
const [count, setCount] = useState(0);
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