<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Restaurant</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f8f9fa;
        margin: 0;
        padding: 40px;
    }

    .form-container {
        width: 450px;
        background: #fff;
        padding: 25px 30px;
        margin: 0 auto;
        border-radius: 10px;
        box-shadow: 0 0 10px rgba(0,0,0,0.1);
    }

    h2 {
        text-align: center;
        color: #333;
        margin-bottom: 20px;
    }

    label {
        font-weight: bold;
        display: block;
        margin-top: 10px;
        color: #444;
    }

    input[type="text"],
    input[type="number"],
    input[type="file"],
    select {
        width: 100%;
        padding: 8px;
        margin-top: 5px;
        border: 1px solid #ccc;
        border-radius: 5px;
        box-sizing: border-box;
    }

    input[type="submit"] {
        width: 100%;
        background-color: #007bff;
        color: white;
        padding: 10px;
        border: none;
        border-radius: 5px;
        margin-top: 15px;
        cursor: pointer;
        font-size: 16px;
    }

    input[type="submit"]:hover {
        background-color: #0056b3;
    }
</style>
</head>
<body>
<%@include file="/jwtAuth.jsp" %>
<div class="form-container">
    <h2>Add New Restaurant</h2>

    <form action="addRestros" method="post" enctype="multipart/form-data">
        <label for="name">Restaurant Name:</label>
        <input type="text" id="name" name="name" required>

        <label for="cuisine_type">Cuisine Type:</label>
        <input type="text" id="cuisine_type" name="cuisine_type" required>

        <label for="delivery_time">Delivery Time (in mins):</label>
        <input type="text" id="delivery_time" name="delivery_time" required>

        <label for="address">Address:</label>
        <input type="text" id="address" name="address" required>

        <label for="ratings">Ratings (1–5):</label>
        <input type="number" id="ratings" name="ratings" min="1" max="5" required>

        <label for="isActive">Status:</label>
        <select id="isActive" name="isActive" required>
        	<option value="" disabled selected>Select status</option>
            <option value="true">Active</option>
            <option value="false">Inactive</option>
        </select>

        <label for="imagepath">Upload Image:</label>
        <input type="file" id="imagepath" name="imagepath" accept="image/*">

        <input type="submit" value="Add Restaurant">
    </form>
</div>

</body>
</html>
