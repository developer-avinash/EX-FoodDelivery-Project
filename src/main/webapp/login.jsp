<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Page</title>
<style>
body {
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
	margin: 0;
	padding: 0;
	height: 100vh;
	display: flex;
	justify-content: center;
	align-items: center;
	background: linear-gradient(135deg, #4facfe, #00f2fe);
}

.login-container {
	background: #fff;
	padding: 40px 30px;
	border-radius: 15px;
	box-shadow: 0px 8px 20px rgba(0, 0, 0, 0.15);
	width: 350px;
	text-align: center;
}

.login-container h2 {
	margin-bottom: 20px;
	color: #333;
	font-size: 24px;
}

.form-group {
	text-align: left;
	margin-bottom: 15px;
}

label {
	font-size: 14px;
	font-weight: bold;
	color: #444;
}

input[type="text"], input[type="password"] {
	width: 100%;
	padding: 12px;
	margin-top: 6px;
	border: 1px solid #ccc;
	border-radius: 8px;
	box-sizing: border-box;
	font-size: 14px;
	transition: 0.3s;
}

input[type="text"]:focus, input[type="password"]:focus {
	border-color: #4facfe;
	outline: none;
	box-shadow: 0 0 5px rgba(79, 172, 254, 0.6);
}

input[type="submit"] {
	width: 100%;
	padding: 12px;
	background: #ff6f00;
	color: white;
	font-size: 16px;
	font-weight: bold;
	border: none;
	border-radius: 8px;
	cursor: pointer;
	transition: 0.3s;
}

input[type="submit"]:hover {
	background: #b95304;
	transform: scale(1.02);
}

.register-link {
	display: block;
	margin-top: 15px;
	font-size: 14px;
	color: #0077cc;
	text-decoration: none;
}

.register-link:hover {
	text-decoration: underline;
	text-decoration-style: dashed;

}
</style>
</head>
<body>
	<div class="login-container">
		<h2>Welcome Back</h2>
		<form action="LoginServelet" method="post">
			<div class="form-group">
				<label for="email">Email</label> <input type="text" id="email"
					name="email" placeholder="Enter your email">
			</div> 
			

			<div class="form-group">
				<label for="password">Password</label> <input type="password"
					id="password" name="password" placeholder="Enter your password">
			</div>

			<input type="submit" value="Login"> <a href="register.jsp"
				class="register-link">New user? Register here</a>
		</form>
	</div>
</body>
</html>
