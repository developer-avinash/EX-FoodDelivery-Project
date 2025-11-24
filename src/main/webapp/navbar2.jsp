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
<!-- <link rel="stylesheet" href="./cssJs/style.css"> -->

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

.navbar h2 {
	margin: 0;
	color: white;
}

.logout-btn {
	background: white;
	color: #ff6f00;
	border: none;
	padding: 8px 15px;
	border-radius: 5px;
	cursor: pointer;
	font-weight: bold;
}

.logout-btn:hover {
	background: #ffe0b2;
}
</style>
</head>
<body>
	<!-- Navbar -->
	<div class="navbar">
		<h2>Admin Dashboard</h2>
		<form action="LogoutServlet" method="post">
			<button class="logout-btn">Logout</button>
		</form>
	</div>
</body>
</html>