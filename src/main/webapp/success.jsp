<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Success | Restaurant Added</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #6dd5fa, #2980b9);
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Poppins', sans-serif;
        }
        .card {
            background-color: #ffffff;
            border: none;
            border-radius: 15px;
            padding: 40px 50px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.2);
            text-align: center;
            max-width: 500px;
        }
        .check-icon {
            font-size: 70px;
            color: #28a745;
            margin-bottom: 20px;
            animation: pop 0.5s ease-in-out;
        }
        @keyframes pop {
            0% { transform: scale(0); opacity: 0; }
            100% { transform: scale(1); opacity: 1; }
        }
        h1 {
            color: #333;
            font-weight: 600;
            margin-bottom: 15px;
        }
        p {
            color: #666;
            font-size: 1.1rem;
            margin-bottom: 30px;
        }
        .btn-custom {
            background-color: #007bff;
            border: none;
            padding: 12px 30px;
            border-radius: 30px;
            color: #fff;
            font-weight: 500;
            transition: 0.3s;
        }
        .btn-custom:hover {
            background-color: #0056b3;
            transform: translateY(-2px);
        }
    </style>
</head>
<body>
<%@include file="/jwtAuth.jsp" %>
<%
  String str = (String)session.getAttribute("dish");
  
%>
    <div class="card">
        <div class="check-icon">✅</div>
        <h1>Success!</h1>
        <%if(!str.isEmpty() && str != null){ %>
        <p><%=str %></p>
        <%} 
        %>
        <%
        session.removeAttribute("dish");
        String str1 = (String)session.getAttribute("restaurant");
        if(!str1.isEmpty() && str1 != null){ 
        %>
         <p><%=str1 %></p>
         
         <%}%>

        <button class="btn-custom" onclick="history.back()">Go Back to Home</button>
    </div>

</body>
</html>
