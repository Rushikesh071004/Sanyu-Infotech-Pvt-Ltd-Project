<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Learn JSP Exercises</title>
<style>
    /* Reset some styles */
    * { box-sizing: border-box; margin:0; padding:0; font-family: Arial, sans-serif; }

    body { background-color: #f4f6f9; }
    
    /* Header */
    header {
        background-color: #2c3e50;
        color: white;
        padding: 20px 0;
        text-align: center;
        font-size: 28px;
        font-weight: bold;
    }

    /* Navigation */
    nav {
        background-color: #34495e;
        display: flex;
        justify-content: center;
        gap: 20px;
        padding: 10px 0;
    }
    nav a {
        color: white;
        text-decoration: none;
        font-size: 16px;
        padding: 6px 12px;
        transition: background 0.3s;
        border-radius: 4px;
    }
    nav a:hover { background-color: #1abc9c; }

    /* Container */
    .container {
        max-width: 900px;
        margin: 20px auto;
        background: white;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 0 20px rgba(0,0,0,0.1);
    }

    h2 { margin-bottom: 20px; color: #2c3e50; }

    /* Tabs */
    .tabs {
        display: flex;
        border-bottom: 2px solid #ddd;
        margin-bottom: 20px;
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
    
    /* Tab content */
    .tab-content { display: none; }
    .tab-content.active { display: block; }

    /* Forms */
    input[type=text], input[type=number] {
        width: 80%;
        padding: 10px;
        margin: 10px 0;
        border-radius: 5px;
        border: 1px solid #ccc;
    }
    button { 
        padding: 10px 20px; 
        background-color: #1abc9c; 
        border: none; 
        color: white; 
        border-radius: 5px;
        cursor: pointer; 
        transition: 0.3s;
    }
    button:hover { background-color: #16a085; }

    /* Result box */
    .result {
        margin-top: 20px;
        padding: 15px;
        background-color: #e8f5e9;
        border-left: 5px solid #1abc9c;
        font-weight: bold;
    }

    /* Footer */
    footer {
        text-align: center;
        padding: 15px;
        margin-top: 30px;
        background-color: #34495e;
        color: white;
        border-radius: 0 0 10px 10px;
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

<header>Learn JSP Exercises</header>
<nav>
    <a href="#">Home</a>
    <a href="#">Tutorials</a>
    <a href="#">Exercises</a>
    <a href="#">Contact</a>
</nav>

<div class="container">
    <h2>Try These Exercises</h2>
    <div class="tabs">
        <button class="tab-button active" data-tab="addition" onclick="showTab('addition')">Addition</button>
        <button class="tab-button" data-tab="multiplication" onclick="showTab('multiplication')">Multiplication</button>
        <button class="tab-button" data-tab="string" onclick="showTab('string')">String Manipulation</button>
    </div>

    <!-- Addition Tab -->
    <div id="addition" class="tab-content active">
        <form method="post" action="jsp_exercises.jsp">
            <input type="number" name="num1" placeholder="First number" required>
            <br>
            <input type="number" name="num2" placeholder="Second number" required>
            <br>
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
        <div class="result">Result: <%=num1%> + <%=num2%> = <%=sum%></div>
        <%
                } catch(Exception e) {
        %>
        <div class="result">Please enter valid numbers.</div>
        <%
                }
            }
        %>
    </div>

    <!-- Multiplication Tab -->
    <div id="multiplication" class="tab-content">
        <form method="post" action="jsp_exercises.jsp">
            <input type="number" name="num1" placeholder="First number" required>
            <br>
            <input type="number" name="num2" placeholder="Second number" required>
            <br>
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
        <div class="result">Result: <%=num1%> × <%=num2%> = <%=product%></div>
        <%
                } catch(Exception e) {
        %>
        <div class="result">Please enter valid numbers.</div>
        <%
                }
            }
        %>
    </div>

    <!-- String Manipulation Tab -->
    <div id="string" class="tab-content">
        <form method="post" action="jsp_exercises.jsp">
            <input type="text" name="str" placeholder="Enter a string" required>
            <br>
            <button type="submit" name="action" value="reverse">Reverse String</button>
        </form>
        <%
            if("reverse".equals(action)){
                String str = request.getParameter("str");
                if(str != null && !str.trim().isEmpty()){
                    String reversed = new StringBuilder(str).reverse().toString();
        %>
        <div class="result">Original: <%=str%> <br> Reversed: <%=reversed%></div>
        <%
                } else {
        %>
        <div class="result">Please enter a valid string.</div>
        <%
                }
            }
        %>
    </div>

</div>

<footer>&copy; 2026 Learn JSP Exercises | Designed by You</footer>

</body>
</html>