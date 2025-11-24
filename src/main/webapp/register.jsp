<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register - Ex Food Delivery</title>
<style>
    body {
        margin: 0;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #ff9a9e, #fad0c4);
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
    }
    .container {
        background: #fff;
        padding: 30px 40px;
        border-radius: 12px;
        box-shadow: 0px 8px 25px rgba(0,0,0,0.2);
        width: 400px;
        text-align: center;
        animation: fadeIn 1s ease-in-out;
    }
    .container h2 {
        margin-bottom: 20px;
        color: #333;
    }
    .form-group {
        text-align: left;
        margin-bottom: 15px;
    }
    label {
        font-weight: 600;
        font-size: 14px;
        display: block;
        margin-bottom: 5px;
    }
    input[type="text"], 
    input[type="password"] {
        width: 100%;
        padding: 12px;
        border: 1px solid #ccc;
        border-radius: 8px;
        font-size: 14px;
        transition: 0.3s;
    }
    input[type="text"]:focus, 
    input[type="password"]:focus {
        border-color: #ff6b6b;
        outline: none;
        box-shadow: 0px 0px 5px rgba(255,107,107,0.5);
    }
    input[type="submit"] {
        width: 100%;
        padding: 12px;
        background: #ff6b6b;
        border: none;
        border-radius: 8px;
        color: #fff;
        font-size: 16px;
        font-weight: bold;
        cursor: pointer;
        margin-top: 10px;
        transition: background 0.3s;
    }
    input[type="submit"]:hover {
        background: #e84141;
    }
    .login-link {
        margin-top: 15px;
        font-size: 14px;
    }
    .login-link a {
        color: #ff6b6b;
        text-decoration: none;
        font-weight: bold;
    }
    .login-link a:hover {
        text-decoration: underline;
    }
    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(-20px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>
</head>
<body>
    <div class="container">
        <h2>Create Account</h2>
        <form action="Register" method="post">
                <input type="hidden" name="role" id="role" value="user">
            <div class="form-group">
                <label for="username">Username</label>
                <input type="text" name="username" id="username" required>
            </div>
            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" name="password" id="password" required>
            </div>
            <div class="form-group">
                <label for="cpassword">Confirm Password</label>
                <input type="password" name="cpassword" id="cpassword" required>
            </div>
            <div class="form-group">
                <label for="email">Email</label>
                <input type="text" name="email" id="email" required>
            </div>
            <div class="form-group">
                <label for="address">Address</label>
                <input type="text" name="address" id="address" required>
            </div>
            <input type="submit" value="Register">
        </form>
        <p class="login-link">Already have an account? <a href="login.jsp">Login here</a></p>
    </div>
</body>
</html>
