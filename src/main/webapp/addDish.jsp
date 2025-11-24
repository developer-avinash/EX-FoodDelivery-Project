<%@page import="java.util.ArrayList"%>
<%@ page import="java.util.List" %>
<%@ page import="com.foodapp.model.Restaurant" %>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Dish</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f9fafb;
            font-family: 'Poppins', sans-serif;
        }
        .container {
            max-width: 700px;
            margin-top: 50px;
            background: #fff;
            padding: 35px;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
        }
        h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #333;
        }
        .btn-primary {
            width: 100%;
            background: #007bff;
            border: none;
        }
        .btn-primary:hover {
            background: #0056b3;
        }
        label {
            font-weight: 500;
        }
    </style>
</head>
<body>
<%@include file="/jwtAuth.jsp" %>
<%
    // Assuming your servlet sets: request.setAttribute("restaurants", restaurantList);
    List<Restaurant> restaurants = (ArrayList<Restaurant>) session.getAttribute("restaurantList");
   

%>

<div class="container">
    <h2>Add New Dish</h2>
    <form action="addDish" method="post" enctype="multipart/form-data">
        
        <!-- Restaurant Dropdown -->
        <div class="mb-3">
            <label for="restaurantid" class="form-label">Select Restaurant</label>
            <select class="form-select" id="restaurantid" name="restaurantid" required>
                <option value="">-- Select Restaurant --</option>
                <% if (restaurants != null && !restaurants.isEmpty()) {
                    for (Restaurant r : restaurants) { %>
                        <option value="<%= r.getRestaurantId() %>">
                            <%= r.getName() %> (ID: <%= r.getRestaurantId() %>)
                        </option>
                <%  } } else { %>
                    <option value="">No Restaurants Found</option>
                <% } %>
            </select>
        </div>

        <!-- Dish Name -->
        <div class="mb-3">
            <label for="name" class="form-label">Dish Name</label>
            <input type="text" id="name" name="name" class="form-control" placeholder="Enter Dish Name" required>
        </div>

        <!-- Description -->
        <div class="mb-3">
            <label for="description" class="form-label">Description</label>
            <textarea id="description" name="description" class="form-control" rows="3" placeholder="Write a short description..."></textarea>
        </div>

        <!-- Price -->
        <div class="mb-3">
            <label for="price" class="form-label">Price (₹)</label>
            <input type="number" step="0.01" id="price" name="price" class="form-control" placeholder="Enter price" required>
        </div>

        <!-- Availability -->
        <div class="mb-3">
            <label for="isAvailable" class="form-label">Availability</label>
            <select id="isAvailable" name="isAvailable" class="form-select" required>
            	<option disabled="disabled">-- Select Availability --</option>
                <option value="1">Available</option>
                <option value="0">Not Available</option>
            </select>
        </div>

        <!-- Image Upload -->
        <div class="mb-3">
            <label for="image" class="form-label">Dish Image</label>
            <input type="file" id="image" name="image" class="form-control" accept="image/*" required>
        </div>

        <button type="submit" class="btn btn-primary">Add Dish</button>
    </form>
</div>

</body>
</html>
