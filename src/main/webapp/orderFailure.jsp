<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Failed</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f8d7da; /* soft red background */
        color: #721c24;

    }
    .container {
        text-align: center;
        background-color: #f5c6cb; /* light red card */
        padding: 40px;
        border-radius: 10px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
    }
    h1 {
        font-size: 2.5em;
        margin-bottom: 20px;
    }
    p {
        font-size: 1.2em;
        margin-bottom: 30px;
    }
    a {
        display: inline-block;
        padding: 12px 25px;
        text-decoration: none;
        color: #fff;
        background-color: #d9534f;
        border-radius: 5px;
        font-weight: bold;
        transition: background-color 0.3s ease;
    }
    a:hover {
        background-color: #c9302c;
    }
</style>
</head>
<body>
<%@include file="/jwtAuth.jsp" %>
    <div class="container">
        <h1>Order Failed 😔</h1>
        <p>We're sorry, but there was an issue processing your order. Please try again later or contact customer support for assistance.</p>
        <a href="userDashboard.jsp">Return to Home</a>
    </div>
</body>
</html>
