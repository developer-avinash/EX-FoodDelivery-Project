<%@page import="com.food.JWT.JwtUtil"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.util.*,com.foodapp.model.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style type="text/css">

        /* Navbar */
/*         .navbar {
            background-color: #ff6f00;
            color: white;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        } */
           .navbar {
            background-color: #ff6f00;
            color: white;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: sticky;
            top: 0;
            z-index: 1000;
        }

        .navbar .logo {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .navbar .logo img {
            width: 90px;
            height: 70px;
        }

        .navbar .user-info {
            font-size: 16px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .navbar .logout-btn {
            margin-left: 15px;
            background: white;
            color: #ff6f00;
            border: none;
            padding: 8px 15px;
            border-radius: 5px;
            cursor: pointer;
            font-weight: bold;
        }

        .navbar .logout-btn:hover {
            background: #ffe0b2;
        }

        /* Token timer box */
        .token-box {
            display: inline-block;
            background: white;
            color: #ff6f00;
            border: 2px solid white;
            padding: 5px 12px;
            border-radius: 8px;
            font-weight: bold;
            font-size: 14px;
            box-shadow: 0 2px 4px rgba(255, 255, 255, 0.3);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .token-box:hover {
            transform: scale(1.05);
            box-shadow: 0 3px 6px rgba(255, 255, 255, 0.5);
        }
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background: #f4f6f9;
        }
</style>
</head>
<body>

<%
    User u = (User) session.getAttribute("u");
    String token = (String) session.getAttribute("jwtToken");
    if (u == null || token == null || !JwtUtil.validateToken(token)) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
    <!-- Navbar -->
    <div class="navbar">
        <div class="logo">
            <img src="./images/EX_Food_Delivery.png" alt="Logo">
            <h2>EX Food Delivery</h2>
             <a href="<%= u.getRole().equals("admin") ? "./adminDashboard.jsp" : "./userDashboard.jsp" %>" style="text-decoration: none; color: #ff6f00; font-weight: bold;background-color: white;padding: 4px; border-radius: 4px;  ">🏠 Home</a>
            
        </div>
        <div class="user-info">
            Welcome, <%= u.getUsername() %>!
            <div class="token-box">
                ⏱ <span id="token-timer">--</span>
            </div>
            <form action="LogoutServlet" method="post" style="display:inline;">
                <button class="logout-btn">Logout</button>
            </form>
        </div>
    </div>
<%
    Long expiry = (Long) session.getAttribute("jwtExpiry");
    if (expiry == null) expiry = 0L;
%>



<script>
    const tokenExpiry = <%= expiry %>;
    function startCountdown() {
        const el = document.getElementById('token-timer');
        function tick() {
            const now = Date.now();
            let diff = Math.max(0, tokenExpiry - now);
            const mins = Math.floor(diff / 60000);
            const secs = Math.floor((diff % 60000) / 1000);

            // Format display
            el.textContent = mins + "m " + secs + "s";

            // Color warning
            if (diff <= 120000) { // less than 2 min
                el.parentElement.style.background = "#ffccbc";
                el.parentElement.style.color = "#d32f2f";
            }

            if (diff <= 0) {
                clearInterval(timer);
                alert('Session expired. Please login again.');
                window.location = 'login.jsp';
            }
        }
        tick();
        const timer = setInterval(tick, 1000);
    }
    window.onload = startCountdown;
</script>

</body>
</html>