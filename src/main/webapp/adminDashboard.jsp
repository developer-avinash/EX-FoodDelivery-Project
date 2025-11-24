<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.foodapp.model.User,com.foodapp.model.Restaurant" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, sans-serif;
            margin: 0;
            padding: 0;
            background: #f4f6f9;
        }
        .navbar {
            background: #ff6f00;
            padding: 15px 30px;
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .navbar h2 { margin: 0; }
        .logout-btn {
            background: white;
            color: #ff6f00;
            border: none;
            padding: 8px 15px;
            border-radius: 5px;
            cursor: pointer;
            font-weight: bold;
        }
        .logout-btn:hover { background: #ffe0b2; }
        .container {
            max-width: 1200px;
            margin: 30px auto;
            padding: 20px;
        }
        .welcome {
            background: white;
            padding: 20px;
            border-radius: 12px;
            margin-bottom: 25px;
            box-shadow: 0 6px 12px rgba(0,0,0,0.1);
        }
        .card-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
            gap: 20px;
        }
        .card {
            background: white;
            padding: 25px;
            border-radius: 12px;
            text-align: center;
            font-weight: bold;
            box-shadow: 0 6px 12px rgba(0,0,0,0.1);
            transition: transform 0.2s;
        }
        .card:hover {
            transform: translateY(-5px);
            cursor: pointer;
            background: #fff3e0;
        }
        .card a {
            text-decoration: none;
            color: #ff6f00;
            font-size: 16px;
        }
    </style>
</head>
<body>
	
    <% 
    
    User admin = (User) session.getAttribute("admin"); 
    session.getAttribute("restaurantList");
    
    
    
    %>

    <!-- Navbar -->
    <%@include file="/jwtAuth.jsp" %>
<!--     <div class="navbar">
        <h2>Admin Dashboard</h2>
        <form action="LogoutServlet" method="post">
            <button class="logout-btn">Logout</button>
        </form>
    </div> -->

    <!-- Admin Details -->
    <div class="container">
        <div class="welcome">
            <h3>Welcome, <%= admin.getUsername() %> 👋</h3>
            <p><b>ID:</b> <%= admin.getUserId() %> | 
               <b>Email:</b> <%= admin.getEmail() %> | 
               <b>Role:</b> <%= admin.getRole() %></p>
            <p><b>Address:</b> <%= admin.getAddress() %></p>
        </div>

        <!-- Dashboard Cards -->
        <div class="card-grid">
            <div class="card"><a href="addRestaurant.jsp">➕ Add Restaurant</a></div>
            <div class="card"><a href="addVendor.jsp">👨‍🍳 Add Vendor</a></div>
            <div class="card"><a href="addDish.jsp">🍲 Add Dish</a></div>
            <div class="card"><a href="addCategory.jsp">📂 Add Category</a></div>
            <div class="card"><a href="allOrders">📦 All Orders</a></div>
            <div class="card"><a href="menu.jsp">📜 Menu</a></div>
            <div class="card"><a href="allUsers">👥 All Users</a></div>
            <div class="card"><a href="orderItems">🛒 Order Items</a></div>
            <div class="card"><a href="orderHistory">📖 Order History</a></div>
            <div class="card"><a href="editProfile.jsp">✏️ Edit Profile</a></div>
        </div>
    </div>

</body>
</html>
