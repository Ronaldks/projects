<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Enrollment</title>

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
        padding: 25px;
    }

    .container {
        background-color: white;
        width: 450px;
        padding: 30px;
        border-radius: 12px;
        box-shadow: 0 8px 25px rgba(0, 80, 150, 0.15);
    }

    h1 {
        text-align: center;
        color: #1769aa;
        margin-bottom: 25px;
        font-size: 26px;
    }

    label {
        display: block;
        color: #34495e;
        font-weight: bold;
        margin-bottom: 7px;
        margin-top: 15px;
    }

    input[type="text"],
    input[type="email"],
    input[type="tel"],
    select {
        width: 100%;
        padding: 11px;
        border: 1px solid #b9dfff;
        border-radius: 6px;
        font-size: 14px;
        background-color: #f7fbff;
        outline: none;
    }

    input:focus,
    select:focus {
        border-color: #3498db;
        box-shadow: 0 0 5px rgba(52, 152, 219, 0.2);
    }

    .radio-group {
        display: flex;
        align-items: center;
        gap: 25px;
        margin-top: 10px;
    }

    .radio-group label {
        display: inline;
        margin: 0;
        font-weight: normal;
    }

    input[type="radio"] {
        accent-color: #3498db;
        margin-right: 5px;
        cursor: pointer;
    }

    .submit-btn {
        width: 100%;
        padding: 12px;
        margin-top: 25px;
        background-color: #3498db;
        color: white;
        border: none;
        border-radius: 6px;
        font-size: 16px;
        font-weight: bold;
        cursor: pointer;
        transition: 0.3s;
    }

    .submit-btn:hover {
        background-color: #1769aa;
        transform: translateY(-2px);
    }

</style>
</head>

<body>

<div class="container">

    <h1>Enter Your Details</h1>

    <form action="CourseServlet" method="post">

        <label for="name">Student Name:</label>
        <input type="text" id="name" name="name"
               placeholder="Enter your name" required>

        <label for="email">Email:</label>
        <input type="email" id="email" name="email"
               placeholder="Enter your email" required>

        <label for="phone">Phone Number:</label>
        <input type="tel" id="phone" name="phone"
               placeholder="Enter your phone number"
               pattern="[0-9]{10}" maxlength="10"
               title="Enter a 10-digit phone number" required>

        <label for="courseName">Course Name:</label>
        <select id="courseName" name="courseName" required>
            <option value="">-- Select Course --</option>
            <option value="Java Spring Boot">Java Spring Boot</option>
            <option value="Python Django">Python Django</option>
            <option value="ASP .Net">ASP .Net</option>
        </select>

        <label for="courseDuration">Course Duration:</label>
		<select name="courseDuration" required>
		    <option value="">-- Select Course Duration --</option>
		    <option value="3">3 Months</option>
		    <option value="6">6 Months</option>
		    <option value="12">12 Months</option>
		</select>

        <label>Course Mode:</label>

        <div class="radio-group">

            <div>
                <input type="radio" id="online"
                       name="mode" value="Online" required>
                <label for="online">Online</label>
            </div>

            <div>
                <input type="radio" id="offline"
                       name="mode" value="Offline">
                <label for="offline">Offline</label>
            </div>
            
            

        </div>

        <button type="submit" class="submit-btn">
            Submit Enrollment
        </button>

    </form>

</div>

</body>
</html>