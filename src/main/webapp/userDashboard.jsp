<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="com.foodapp.model.Restaurant" %>
<%@ page import="com.foodapp.model.User" %>
<%@ page import="com.food.JWT.*" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Home - Food Delivery</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f8fafc;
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

        .cuisine-chip {
            background-color: #1e88e5;
        }

        .reviews-chip {
            background-color: #43a047;
        }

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

        .view-menu-btn:hover {
            background-color: #e65100;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .container {
                flex-direction: column;
                align-items: center;
            }
            .card {
                width: 90%;
            }
        }
    </style>
</head>
<body>
<%@include file="/jwtAuth.jsp" %>


    <!-- Restaurants -->
    <% 
        ArrayList<Restaurant> rList = (ArrayList<Restaurant>) session.getAttribute("restaurantList"); 
        if (rList != null) {
    %>
    <div class="container">
        <% for (Restaurant r : rList) { %>
            <div class="card">
                <a href="MenuServlet?restaurantId=<%=r.getRestaurantId()%>">
                    <img src="<%= r.getImagePath() %>" alt="Restaurant Image">
                </a>
                <div class="card-content">
                    <h3><%= r.getName() %></h3>
                    <p>
                        Cuisine:
                        <span class="chip cuisine-chip"><%= r.getCuisineType() %></span>
                    </p>
                    <p>Delivery Time: <%= r.getDeliveryTime() %> mins</p>
                    <p>Address: <%= r.getAddress() %></p>
                    <p>
                        Reviews:
                        <span class="chip reviews-chip"><%= r.getRatings() %> / 5</span>
                    </p>
                    <p>Availability: <%= r.isActive() ? "✅ Available" : "❌ Unavailable" %></p>
                    <a class="view-menu-btn" href="MenuServlet?restaurantId=<%=r.getRestaurantId()%>">
                        View Menu
                    </a>
                </div>
            </div>
        <% } %>
    </div>
    <% } %>

</body>
</html>
