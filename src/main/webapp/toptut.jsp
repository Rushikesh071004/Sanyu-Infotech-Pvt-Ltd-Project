<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Learn JSP Interactive Tutorial</title>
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

    /* Container */
    .container {
        display: flex;
        flex-wrap: wrap;
        max-width: 1200px;
        margin: 20px auto;
    }

    /* Sidebar */
    .sidebar {
        flex: 1 1 250px;
        background-color: #34495e;
        color: white;
        padding: 20px;
        border-radius: 10px;
        min-height: 500px;
    }
    .sidebar h3 { margin-bottom: 15px; }
    .sidebar a {
        display: block;
        color: white;
        text-decoration: none;
        padding: 8px 0;
        border-radius: 5px;
        transition: 0.3s;
    }
    .sidebar a:hover { background-color: #1abc9c; }

    /* Content */
    .content {
        flex: 3 1 700px;
        background: white;
        padding: 30px;
        border-radius: 0 10px 10px 0;
        box-shadow: 0 0 20px rgba(0,0,0,0.1);
        margin-left: 10px;
    }

    h2 { color: #2c3e50; margin-bottom: 15px; }

    pre {
        background-color: #ecf0f1;
        padding: 15px;
        border-radius: 5px;
        overflow-x: auto;
    }

    button.try {
        margin-top: 10px;
        padding: 8px 15px;
        background-color: #1abc9c;
        border: none;
        color: white;
        border-radius: 5px;
        cursor: pointer;
        transition: 0.3s;
    }
    button.try:hover { background-color: #16a085; }

    .result-box {
        margin-top: 15px;
        padding: 15px;
        background-color: #e8f5e9;
        border-left: 5px solid #1abc9c;
        font-weight: bold;
    }

    /* Tabs for interactive examples */
    .tabs {
        display: flex;
        flex-wrap: wrap;
        margin-bottom: 20px;
        border-bottom: 2px solid #ddd;
    }
    .tab-button {
        padding: 10px 20px;
        cursor: pointer;
        border: none;
        background-color: #ecf0f1;
        margin-right: 5px;
        border-radius: 5px 5px 0 0;
        font-weight: bold;
        transition: 0.3s;
    }
    .tab-button.active { background-color: #1abc9c; color: white; }

    .tab-content { display: none; }
    .tab-content.active { display: block; }

    /* Responsive */
    @media (max-width: 900px){
        .container { flex-direction: column; }
        .content { margin-left: 0; border-radius: 10px; margin-top: 20px; }
    }

    footer {
        text-align: center;
        padding: 15px;
        margin-top: 30px;
        background-color: #34495e;
        color: white;
        border-radius: 10px;
    }
</style>

<script>
function showTab(tabId){
    var tabs = document.querySelectorAll('.tab-content');
    var buttons = document.querySelectorAll('.tab-button');
    tabs.forEach(tab => tab.classList.remove('active'));
    buttons.forEach(btn => btn.classList.remove('active'));
    document.getElementById(tabId).classList.add('active');
    document.querySelector(`[data-tab='${tabId}']`).classList.add('active');
}
</script>
</head>
<body>

<header>Learn JSP Interactive Tutorial</header>

<div class="container">
    <div class="sidebar">
        <h3>Topics</h3>
        <a href="#intro">Introduction</a>
        <a href="#syntax">Syntax</a>
        <a href="#variables">Variables</a>
        <a href="#conditions">Conditions</a>
        <a href="#loops">Loops</a>
        <a href="#forms">Forms</a>
        <a href="#session">Session Handling</a>
        <a href="#exercise">Exercises</a>
    </div>

    <div class="content">
        <!-- Introduction -->
        <h2 id="intro">Introduction to JSP</h2>
        <p>JavaServer Pages (JSP) is a server-side technology that allows you to create dynamic web content using Java. JSP can embed Java code directly into HTML and is widely used for creating interactive web applications.</p>

        <!-- Syntax -->
        <h2 id="syntax">JSP Syntax</h2>
        <p>Three main JSP elements:</p>
        <ul>
            <li><strong>Scriptlets:</strong> <code>&lt;% ... %&gt;</code></li>
            <li><strong>Expressions:</strong> <code>&lt;%= ... %&gt;</code></li>
            <li><strong>Declarations:</strong> <code>&lt;%! ... %&gt;</code></li>
        </ul>
        <pre>
&lt;%-- Example Scriptlet --%&gt;
&lt% 
    String name = "Rushikesh";
%&gt;
&lt;h3&gt;Hello, &lt;%= name %&gt;!&lt;/h3&gt;
        </pre>

        <!-- Variables -->
        <h2 id="variables">Variables</h2>
        <pre>
&lt% 
    int age = 21;
    String city = "Pune";
%&gt;
&lt;p&gt;You are &lt;%= age %&gt; years old and live in &lt;%= city %&gt;.&lt;/p&gt;
        </pre>

        <!-- Conditions -->
        <h2 id="conditions">Conditions (If-Else)</h2>
        <pre>
&lt% 
    int marks = 75;
    if(marks &gt;= 60){
%&gt;
    &lt;p&gt;You passed the exam.&lt;/p&gt;
&lt% 
    } else { 
%&gt;
    &lt;p&gt;You failed the exam.&lt;/p&gt;
&lt% } %&gt;
        </pre>

        <!-- Loops -->
        <h2 id="loops">Loops</h2>
        <pre>
&lt% 
    for(int i=1; i&lt;=5; i++){
%&gt;
    &lt;p&gt;This is line &lt;%= i %&gt;.&lt;/p&gt;
&lt% } %&gt;
        </pre>

        <!-- Forms -->
        <h2 id="forms">JSP Forms</h2>
        <p>Forms can send data to JSP pages using GET or POST:</p>
        <pre>
&lt;form method="post" action="yourpage.jsp"&gt;
    &lt;input type="text" name="username"&gt;
    &lt;button type="submit"&gt;Submit&lt;/button&gt;
&lt;/form&gt;
        </pre>

        <!-- Session Handling -->
        <h2 id="session">Session Handling</h2>
        <p>Store and retrieve data in JSP session:</p>
        <pre>
&lt;% 
    session.setAttribute("username", "Rushikesh"); 
    String user = (String)session.getAttribute("username");
%&gt;
&lt;p&gt;Hello, &lt;%= user %&gt;!&lt;/p&gt;
        </pre>

        <!-- Exercises -->
        <h2 id="exercise">Interactive Exercises</h2>
        <div class="tabs">
            <button class="tab-button active" data-tab="addition" onclick="showTab('addition')">Addition</button>
            <button class="tab-button" data-tab="multiplication" onclick="showTab('multiplication')">Multiplication</button>
            <button class="tab-button" data-tab="string" onclick="showTab('string')">String Reverse</button>
        </div>

        <!-- Addition -->
        <div id="addition" class="tab-content active">
            <form method="post" action="jsp_reactive_tutorials.jsp">
                <input type="number" name="num1" placeholder="First number" required>
                <input type="number" name="num2" placeholder="Second number" required>
                <br><br>
                <button type="submit" name="action" value="add">Calculate Sum</button>
            </form>
            <%
                String action = request.getParameter("action");
                if("add".equals(action)){
                    String n1 = request.getParameter("num1");
                    String n2 = request.getParameter("num2");
                    try {
                        int num1 = Integer.parseInt(n1);
                        int num2 = Integer.parseInt(n2);
                        int sum = num1 + num2;
            %>
            <div class="result-box">Result: <%=num1%> + <%=num2%> = <%=sum%></div>
            <%
                    } catch(Exception e) {
            %>
            <div class="result-box">Please enter valid numbers.</div>
            <%
                    }
                }
            %>
        </div>

        <!-- Multiplication -->
        <div id="multiplication" class="tab-content">
            <form method="post" action="jsp_reactive_tutorials.jsp">
                <input type="number" name="num1" placeholder="First number" required>
                <input type="number" name="num2" placeholder="Second number" required>
                <br><br>
                <button type="submit" name="action" value="multiply">Calculate Product</button>
            </form>
            <%
                if("multiply".equals(action)){
                    String n1 = request.getParameter("num1");
                    String n2 = request.getParameter("num2");
                    try {
                        int num1 = Integer.parseInt(n1);
                        int num2 = Integer.parseInt(n2);
                        int product = num1 * num2;
            %>
            <div class="result-box">Result: <%=num1%> × <%=num2%> = <%=product%></div>
            <%
                    } catch(Exception e) {
            %>
            <div class="result-box">Please enter valid numbers.</div>
            <%
                    }
                }
            %>
        </div>

        <!-- String Reverse -->
        <div id="string" class="tab-content">
            <form method="post" action="jsp_reactive_tutorials.jsp">
                <input type="text" name="str" placeholder="Enter string" required>
                <br><br>
                <button type="submit" name="action" value="reverse">Reverse String</button>
            </form>
            <%
                if("reverse".equals(action)){
                    String str = request.getParameter("str");
                    if(str != null && !str.isEmpty()){
                        String reversed = new StringBuilder(str).reverse().toString();
            %>
            <div class="result-box">Original: <%=str%> <br> Reversed: <%=reversed%></div>
            <%
                    } else {
            %>
            <div class="result-box">Please enter a valid string.</div>
            <%
                    }
                }
            %>
        </div>
    </div>
</div>

<footer>&copy; 2026 Learn JSP | Interactive Tutorial</footer>

</body>
</html>