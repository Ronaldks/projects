<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Online Course Enrollment System</title>

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #dff3ff, #b9e3ff);
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .container {
        background-color: white;
        width: 550px;
        padding: 50px 35px;
        text-align: center;
        border-radius: 15px;
        box-shadow: 0 8px 25px rgba(0, 80, 150, 0.15);
    }

    h1 {
        color: #1769aa;
        font-size: 30px;
        margin-bottom: 20px;
    }

    p {
        color: #607d8b;
        font-size: 16px;
        line-height: 1.6;
        margin-bottom: 30px;
    }

    .btn {
        display: inline-block;
        background-color: #3498db;
        color: white;
        padding: 13px 35px;
        text-decoration: none;
        font-size: 16px;
        font-weight: bold;
        border-radius: 8px;
        transition: 0.3s;
    }

    .btn:hover {
        background-color: #1769aa;
        transform: translateY(-3px);
        box-shadow: 0 5px 15px rgba(52, 152, 219, 0.3);
    }

</style>
</head>

<body>

    <div class="container">

        <h1>Welcome to Online Course Enrollment System</h1>

        <p>
            Explore our courses and take the next step
            towards building your future. Enroll today!
        </p>

        <a href="enrollment.jsp" class="btn">Enroll Now!</a>

    </div>

</body>
</html>