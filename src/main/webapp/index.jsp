<%@page import="com.foodapp.impl.RestaurantDaoImpl"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="com.foodapp.model.Restaurant" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>EX Food Delivery - Home</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f8fafc;
        }

        /* Navbar */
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

        .navbar ul {
            list-style: none;
            display: flex;
            gap: 25px;
            margin: 0;
            padding: 0;
        }

        .navbar ul li a {
            color: white;
            text-decoration: none;
            font-weight: bold;
        }

        .navbar ul li a:hover {
            text-decoration: underline;
        }

        /* Hero Section */
        .hero {
            background: url('./images/banner.png') no-repeat center center/cover;
            height: 400px;
            color: white;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-shadow: 2px 2px 8px rgba(0,0,0,0.6);
        }

        .hero h1 {
            font-size: 48px;
            margin: 0;
        }

        .hero p {
            font-size: 20px;
            margin-top: 10px;
        }

        /* Container */
        .container {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 25px;
            padding: 30px;
        }

        /* Restaurant Card */
        .card {
            background: white;
            width: 300px;
            border-radius: 12px;
            box-shadow: 0 6px 16px rgba(0, 0, 0, 0.08);
            overflow: hidden;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .card:hover {
            transform: translateY(-6px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.15);
        }

        .card img {
            width: 100%;
            height: 180px;
            object-fit: cover;
        }

        .card-content {
            padding: 18px;
        }

        .card-content h3 {
            margin: 0 0 10px;
            color: #333;
            font-size: 20px;
        }

        .card-content p {
            margin: 6px 0;
            color: #555;
            font-size: 14px;
        }

        .chip {
            display: inline-block;
            padding: 4px 10px;
            font-size: 12px;
            color: white;
            border-radius: 20px;
        }

        .cuisine-chip { background-color: #1e88e5; }
        .reviews-chip { background-color: #43a047; }

        .view-menu-btn {
            margin-top: 10px;
            display: inline-block;
            background-color: #ff6f00;
            color: white;
            border: none;
            padding: 10px 18px;
            font-size: 14px;
            border-radius: 6px;
            cursor: pointer;
            text-decoration: none;
            font-weight: bold;
        }

        .view-menu-btn:hover { background-color: #e65100; }

        .empty-message {
            text-align: center;
            font-size: 20px;
            font-weight: bold;
            color: #666;
            margin-top: 60px;
        }

        /* Sections */
        .section {
            padding: 60px 30px;
            text-align: center;
        }

        .section h2 {
            color: #e65100;
            margin-bottom: 20px;
        }

        .section p {
            max-width: 700px;
            margin: 0 auto;
            color: #555;
        }

        /* Services */
        .services {
            display: flex;
            justify-content: center;
            gap: 40px;
            flex-wrap: wrap;
        }

        .service-box {
            background: white;
            padding: 20px;
            width: 250px;
            border-radius: 10px;
            box-shadow: 0 6px 12px rgba(0,0,0,0.1);
        }

        /* Footer */
        .footer {
            background-color: #333;
            color: #ccc;
            text-align: center;
            padding: 20px;
            margin-top: 40px;
        }
    </style>
</head>
<body>

    <!-- Navbar -->
    <div class="navbar">
        <div class="logo">
            <img src="./images/EX_Food_Delivery.png" alt="Logo">
            <h2>EX Food Delivery</h2>
        </div>
        <ul>
            <li><a href="#restaurants">Restaurants</a></li>
            <li><a href="#about">About</a></li>
            <li><a href="#services">Services</a></li>
            <li><a href="register.jsp">Register</a></li>
            <li><a href="login.jsp">Login</a></li>
        </ul>
    </div>

    <!-- Hero Section -->
    <div class="hero">
        <h1>Welcome to EX Food Delivery</h1>
        <p>Your favorite meals, delivered fast & fresh!</p>
    </div>

    <!-- Restaurants -->
    <div id="restaurants">
        <%
			RestaurantDaoImpl rdao = new RestaurantDaoImpl();        
        	
        ArrayList<Restaurant> rList = new ArrayList<>();
        
           rList = rdao.fetchAll();
        
            if (rList == null || rList.isEmpty()) {
        %>
            <div class="empty-message">🏬 No Restaurants Available</div>
        <%
            } else {
        %>
            <div class="container">
                <% for (Restaurant r : rList) { %>
                    <div class="card">
                        <a href="MenuServlet?restaurantId=<%=r.getRestaurantId()%>">
                            <img src="<%= r.getImagePath() %>" alt="Restaurant Image">
                        </a>
                        <div class="card-content">
                            <h3><%= r.getName() %></h3>
                            <p>Cuisine: <span class="chip cuisine-chip"><%= r.getCuisineType() %></span></p>
                            <p>Delivery Time: <%= r.getDeliveryTime() %> mins</p>
                            <p>Address: <%= r.getAddress() %></p>
                            <p>Reviews: <span class="chip reviews-chip"><%= r.getRatings() %> / 5</span></p>
                            <p>Availability: <%= r.isActive() ? "✅ Available" : "❌ Unavailable" %></p>
                            <%-- <a class="view-menu-btn" href="MenuServlet?restaurantId=<%=r.getRestaurantId()%>">View Menu</a> --%>
                        </div>
                    </div>
                <% } %>
            </div>
        <%
            }
        %>
    </div>

    <!-- About Section -->
    <div id="about" class="section">
        <h2>About Us</h2>
        <p>
            EX Food Delivery connects you with top restaurants in your city. 
            Enjoy fast delivery, a variety of cuisines, and easy ordering, 
            all at your fingertips.
        </p>
    </div>

    <!-- Services Section -->
    <div id="services" class="section">
        <h2>Our Services</h2>
        <div class="services">
            <div class="service-box">
                <h3>🚀 Fast Delivery</h3>
                <p>Get your food delivered to your doorstep in minutes.</p>
            </div>
            <div class="service-box">
                <h3>🍲 Multiple Cuisines</h3>
                <p>Choose from Indian, Chinese, Italian, and more.</p>
            </div>
            <div class="service-box">
                <h3>💳 Easy Payment</h3>
                <p>Pay online securely with multiple payment options.</p>
            </div>
        </div>
    </div>

    <!-- Contact Section -->
    <div id="contact" class="section">
        <h2>Contact Us</h2>
        <p>Email: support@exfooddelivery.com | Phone: +91 9907460561</p>
    </div>

    <!-- Footer -->
    <div class="footer">
        <p>© 2025 EX Food Delivery. All Rights Reserved.</p>
    </div>

</body>
</html>
