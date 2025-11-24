<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.Map" %>
<%@ page import="com.foodapp.model.Cart" %>
<%@ page import="com.foodapp.model.CartItem" %>
<%@ page import="java.util.*" %>
<%@ page import="com.foodapp.model.Restaurant" %>
<%@ include file="/jwtAuth.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Your Cart</title>
    <style>
/*         body {
            font-family: Arial, sans-serif;
            background-color: #f0f0f0;
            margin: 0;
            padding: 20px;
        } */
        .container {
            max-width: 800px;
            margin: 0 auto;
            background-color: #ffffff;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            padding: 20px;
        }
        h1 {
            color: #333;
            text-align: center;
        }
        .cart-item {
            background-color: #f9f9f9;
            border: 1px solid #ddd;
            border-radius: 4px;
            padding: 15px;
            margin-bottom: 15px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .item-details { flex-grow: 1; }
        .item-name { font-weight: bold; font-size: 18px; margin-bottom: 5px; }
        .item-price { color: #666; }
        .item-total { font-weight: bold; color: #4CAF50; }
        .item-actions { display: flex; flex-direction: column; align-items: center; }
        .quantity-control { display: flex; align-items: center; margin-bottom: 10px; }
        button {
            background-color: #4CAF50; color: white; border: none; padding: 5px 10px;
            font-size: 14px; margin: 2px 2px; cursor: pointer; border-radius: 4px;
        }
        button:hover { background-color: #45a049; }
        .remove-btn { background-color: #f44336; width: 100%; }
        .remove-btn:hover { background-color: #da190b; }
        .total-amount { font-size: 20px; font-weight: bold; text-align: right; margin-top: 20px; }
        .action-buttons { display: flex; justify-content: space-between; margin-top: 20px; }
        .action-buttons button { padding: 10px 20px; font-size: 16px; }
    </style>
</head>
<body>
    <div class="container">
        <h1>Your Cart</h1>
        <%
            Cart cart = (Cart) session.getAttribute("cart");
            int totalAmount = 0;
            if (cart == null || cart.getItems().isEmpty()) {
        %>
            <p>Your cart is empty!</p>
        <%
            } else {
                for (Map.Entry<String, CartItem> entry : cart.getItems().entrySet()) {
                    CartItem item = entry.getValue();
                    totalAmount += item.getPrice() * item.getQuantity();
        %>
            <div class="cart-item">
                <div class="item-details">
                    <div class="item-name"><%= item.getName() %></div>
                    <div class="item-price">Price: Rs <%= item.getPrice() %></div>
                    <div class="item-total">Total: Rs <%= item.getPrice() * item.getQuantity() %></div>
                </div>
                <div class="item-actions">
                    <form action="cart" class="quantity-control" method="post">
                        <input type="hidden" name="action" value="update">
                        <input type="hidden" name="menuId" value="<%= item.getMenu_id()%>">
                        <button type="submit" name="quantity" value="<%= item.getQuantity() - 1%>">-</button>
                        <span><%= item.getQuantity() %></span>
                        <button type="submit" name="quantity" value="<%= item.getQuantity() + 1%>">+</button>
                    </form>
                    <form action="cart" method="post">
                        <input type="hidden" name="action" value="remove">
                        <input type="hidden" name="menuId" value="<%= item.getMenu_id()%>">
                        <button type="submit" class="remove-btn">Remove</button>
                    </form>
                </div>
            </div>
        <%
                }
        %>
            <div class="total-amount">Total Amount: Rs <%= totalAmount %></div>
        <%
            }
            String rid = (String)session.getAttribute("rid");
        %>
        <div class="action-buttons">
            <form action="MenuServlet" method="get">
                <input type="hidden" name="restaurantId" value="<%=rid%>">
                <button type="submit">Add More Items</button>
            </form>

            <!-- ✅ Proceed to Checkout using session, no data lost -->
            <form action="checkout.jsp" method="get">
                <button type="submit">Proceed to Checkout</button>
            </form>
        </div>
    </div>
</body>
</html>
