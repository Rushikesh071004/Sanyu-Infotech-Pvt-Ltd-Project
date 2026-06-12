<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Skills IT Academy....!</title>

    <%@ include file="./common/links.jsp" %>

    <style>
        /* Hero Section */
        .hero {
            background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)), url('images/hero-bg.jpg') no-repeat center center;
            background-size: cover;
            color: #fff;
            padding: 120px 20px;
            text-shadow: 1px 1px 5px rgba(0,0,0,0.7);
            border-radius: 8px;
        }

        .hero h1 {
            font-size: 3rem;
            font-weight: 700;
            margin-bottom: 20px;
        }

        .hero .subtitle {
            font-size: 1.3rem;
            margin-bottom: 30px;
            color: #f0f0f0;
        }

        /* Search Box */
        .search-box {
            display: flex;
            justify-content: center;
            align-items: center;
            margin-bottom: 20px;
            max-width: 500px;
            margin-left: auto;
            margin-right: auto;
        }

        .search-box input {
            width: 80%;
            padding: 12px 15px;
            border: none;
            border-radius: 30px 0 0 30px;
            outline: none;
            font-size: 1rem;
        }

        .search-box button {
            padding: 12px 20px;
            border: none;
            background-color: #ff6600;
            color: #fff;
            font-size: 1.1rem;
            cursor: pointer;
            border-radius: 0 30px 30px 0;
            transition: background-color 0.3s ease;
        }

        .search-box button:hover {
            background-color: #e55b00;
        }

        /* Start Link */
        .start-link a {
            display: inline-block;
            margin-top: 15px;
            padding: 10px 20px;
            background-color: #fff;
            color: #ff6600;
            font-weight: 600;
            text-decoration: none;
            border-radius: 30px;
            transition: 0.3s;
        }

        .start-link a:hover {
            background-color: #ff6600;
            color: #fff;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .hero h1 {
                font-size: 2rem;
            }

            .hero .subtitle {
                font-size: 1rem;
            }

            .search-box input {
                width: 70%;
            }
        }
    </style>
</head>

<body>

    <%@ include file="./common/header.jsp" %>

    <section class="hero">
        <div class="container text-center">
            <h1>Start coding today...!</h1>
            <p class="subtitle">
                Learn coding with simple and clear tutorials.
            </p>
            <div class="search-box">
                <input type="text" placeholder="Search our tutorials, e.g. HTML">
                <button>&#x1F50D;</button>
            </div>
            <div class="start-link">
                <a href="#">Not Sure where to Begin?</a>
            </div>
        </div>
    </section>

    <%@ include file="./common/footer.jsp" %>

    <!-- Bootstrap JS -->
    <script src="bootstrap-5.3.8-dist/js/bootstrap.bundle.min.js"></script>
    <script src="style.js"></script>
</body>

</html>