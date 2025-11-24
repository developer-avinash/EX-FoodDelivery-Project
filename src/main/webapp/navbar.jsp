<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="com.foodapp.model.User"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
<link rel="stylesheet" href="./cssJs/style.css">
</head>
<body>
	<%
	User u = (User) session.getAttribute("u");
	%>
	<!-- Navbar -->
	<div class="navbar">
		<div class="logo">
			<img src="./images/EX_Food_Delivery.png" alt="Logo">
			<h2>EX Food Delivery</h2>
		</div>
		<div class="user-info">
			Welcome,
			<%=u.getUsername()%>!
			<form action="LogoutServlet" method="post" style="display: inline;">
				<button class="logout-btn">Logout</button>
			</form>
		</div>
	</div>

</body>
</html>