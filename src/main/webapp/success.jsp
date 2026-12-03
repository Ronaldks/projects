
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.mvc.model.EnrollmentData" %>

<%
    List<EnrollmentData> students =
        (List<EnrollmentData>) request.getAttribute("students");

    if (students == null) {
        response.sendRedirect("enrollment.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Enrollment Success</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #dff3ff, #b9e3ff);
        min-height: 100vh;
        margin: 0;
        padding: 40px 20px;
    }

    .container {
        background: white;
        max-width: 1100px;
        margin: auto;
        padding: 30px;
        border-radius: 12px;
        box-shadow: 0 8px 25px rgba(0, 80, 150, 0.15);
        overflow-x: auto;
    }

    h1 {
        text-align: center;
        color: #1769aa;
        margin-bottom: 25px;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        text-align: center;
    }

    th {
        background: #3498db;
        color: white;
        padding: 13px;
    }

    td {
        padding: 12px;
        border-bottom: 1px solid #dceaf5;
        color: #34495e;
    }

    tr:nth-child(even) {
        background: #f0f8ff;
    }

    .btn {
        display: inline-block;
        text-decoration: none;
        background: #3498db;
        color: white;
        padding: 12px 20px;
        margin-top: 25px;
        border-radius: 6px;
    }

    .btn:hover {
        background: #1769aa;
    }

    .count {
        color: #1769aa;
        font-weight: bold;
        margin-bottom: 20px;
    }
</style>

</head>

<body>

<script>
    alert("Enrollment inserted successfully!");
</script>

<div class="container">

    <h1>All Enrolled Students</h1>

    <p class="count">
        Total Enrolled Students: <%= students.size() %>
    </p>

    <table>

        <tr>
            <th>Name</th>
            <th>Email</th>
            <th>Phone</th>
            <th>Course</th>
            <th>Duration</th>
            <th>Mode</th>
        </tr>

        <% for (EnrollmentData student : students) { %>

        <tr>
            <td><%= student.getName() %></td>
            <td><%= student.getEmail() %></td>
            <td><%= student.getPhone() %></td>
            <td><%= student.getCourseName() %></td>
            <td><%= student.getDuration() %> Months</td>
            <td><%= student.getMode() %></td>
        </tr>

        <% } %>

    </table>

    <a href="enrollment.jsp" class="btn">New Enrollment</a>

</div>

</body>
</html>
