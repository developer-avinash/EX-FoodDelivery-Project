<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="com.foodapp.model.Cart"%>
<%@ page import="com.foodapp.model.CartItem"%>
<%@ page import="java.util.*"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Checkout</title>
<style>
/*        * { margin: 0; padding: 0; box-sizing: border-box; }
         body { font-family: Arial, sans-serif; background-color: #f0f0f0; padding: 20px; }
 */
.ck {
	background-color: #ffffff;
	width: 100%;
	max-width: 600px;
	border-radius: 12px;
	box-shadow: 0 6px 12px rgba(0, 0, 0, 0.1);
	padding: 30px;
	margin: auto;
	transition: all 0.3s ease-in-out;
}

.ck:hover {
	transform: scale(1.02);
}

h2 {
	text-align: center;
	font-size: 28px;
	color: #333;
	margin-bottom: 20px;
}

label {
	font-size: 14px;
	font-weight: 600;
	color: #555;
	margin-bottom: 8px;
	display: block;
}

input, select {
	width: 100%;
	padding: 12px;
	margin-bottom: 20px;
	border-radius: 8px;
	border: 1px solid #ddd;
	font-size: 14px;
	color: #333;
	transition: border-color 0.3s ease, box-shadow 0.3s ease;
}

input:focus, select:focus {
	outline: none;
	border-color: #4CAF50;
	box-shadow: 0 0 8px rgba(76, 175, 80, 0.5);
}

.placeOrder {
	background-color: #4CAF50;
	color: white;
	font-size: 16px;
	padding: 14px;
	border-radius: 8px;
	border: none;
	cursor: pointer;
	width: 100%;
	transition: background-color 0.3s ease, transform 0.2s ease;
}

.placeOrder :hover {
	background-color: #45a049;
	transform: scale(1.05);
}

.placeOrder :active {
	background-color: #388e3c;
}

.input-group {
	display: flex;
	flex-direction: column;
}

.order-summary {
	margin-bottom: 20px;
	background-color: #f9f9f9;
	padding: 15px;
	border-radius: 8px;
}

.order-summary h3 {
	margin-bottom: 10px;
}

.order-item {
	display: flex;
	justify-content: space-between;
	margin-bottom: 8px;
}

@media ( max-width : 600px) {
	.ck {
		padding: 20px;
	}
	h2 {
		font-size: 24px;
	}
	button {
		font-size: 14px;
	}
}
</style>
</head>
<body>
	<%@ include file="/jwtAuth.jsp"%>
	<%
	Cart cart = (Cart) session.getAttribute("cart");
	int totalAmount = 0;
	%>

	<form class="ck" action="checkout" method="post">
		<h2>Checkout</h2>

		<!-- Order Summary -->
		<div class="order-summary">
			<h3>Order Summary:</h3>
			<%
			if (cart == null || cart.getItems().isEmpty()) {
			%>
			<p>Your cart is empty!</p>
			<%
			} else {
			for (CartItem item : cart.getItems().values()) {
				int itemTotal = item.getPrice() * item.getQuantity();
				totalAmount += itemTotal;
			%>
			<div class="order-item">
				<span><%=item.getName()%> x <%=item.getQuantity()%></span> <span>Rs
					<%=itemTotal%></span>
			</div>
			<%
			}
			%>
			<div class="order-item" style="font-weight: bold;">
				<span>Total Amount:</span> <span>Rs <%=totalAmount%></span>
			</div>
			<%
			}
			%>
		</div>

		<!-- Full Name -->
		<div class="input-group">
			<label for="fullName">Full Name:</label> <input type="text"
				id="fullName" name="fullName" required>
		</div>

		<!-- Phone Number -->
		<div class="input-group">
			<label for="phoneNumber">Phone Number:</label> <input type="tel"
				id="phoneNumber" name="phoneNumber" pattern="[0-9]{10}" required>
		</div>

		<!-- Address -->
		<div class="input-group">
			<label for="addressLine1">Address Line 1:</label> <input type="text"
				id="addressLine1" name="addressLine1" required>
		</div>
		<div class="input-group">
			<label for="landmark">Landmark:</label> <input type="text"
				id="landmark" name="landmark">
		</div>
		<div class="input-group">
			<label for="city">City:</label> <input type="text" id="city"
				name="city" required>
		</div>
		<div class="input-group">
			<label for="state">State:</label> <input type="text" id="state"
				name="state" required>
		</div>
		<div class="input-group">
			<label for="postalCode">Postal/ZIP Code:</label> <input type="text"
				id="postalCode" name="postalCode" pattern="[0-9]{6}" required>
		</div>
		<div class="input-group">
			<label for="country">Country:</label> <input type="text" id="country"
				name="country" value="India" readonly>
		</div>

		<!-- Payment Method -->
		<div class="input-group">
			<label for="PaymentMethod">Payment Method:</label> <select
				name="paymentMethod" id="PaymentMethod" required>
				<option value="CreditCard">Credit Card</option>
				<option value="DebitCard">Debit Card</option>
				<option value="UPI">UPI</option>
				<option value="CashOnDelivery">Cash On Delivery</option>
			</select>
		</div>

		<!-- Hidden total amount to send to server -->
		<input type="hidden" name="totalAmount" value="<%=totalAmount%>">

		<!-- Submit Button -->
		<button class="placeOrder" type="submit">Place Order</button>
	</form>
</body>
</html>
