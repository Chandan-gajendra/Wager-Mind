<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>WagerMind - Login</title>
<link rel="stylesheet" href="css/style.css">
<link rel="stylesheet" href="css/navbar.css">
</head>
<body>
	<nav class="navbar">
    <div class="logo">WAGER<span>MIND</span></div>

    <div class="nav-links">
        <a href="index.jsp">Home</a>
        <a href="index.jsp#about">About</a>
        <a href="index.jsp#features">Features</a>
        <a href="login.jsp">Login</a>
        <a href="register.jsp" class="nav-register">Get Started</a>
    </div>
    </nav>
	<div class="auth-container">
		<h2>Welcome to WagerMind</h2>
		<h3>Login to Your Account</h3>

		<form action="login" method="post">

			<label>Email:</label><br> <input type="email" name="email"
				required><br>
			<br> <label>Password:</label><br> <input type="password"
				name="password" required><br>
			<br>

			<button type="submit">Login</button>

		</form>
		<p>
			create an account <a href="register.jsp">register</a>
		</p>
	</div>

</body>
</html>