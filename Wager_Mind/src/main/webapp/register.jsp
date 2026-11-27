<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>WagerMind - Register</title>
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
		<h1>Join WagerMind</h1>
		<h3>Create Your Account</h3>
		<form action="register" method="post">

			<label>Username:</label><br> <input type="text" name="username"
				required><br>
			<br> <label>Email:</label><br> <input type="email"
				name="email" required><br>
			<br> <label>Password:</label><br> <input type="password"
				name="password" required><br>
			<br> <label>Confirm Password:</label><br> <input
				type="password" name="confirmPassword" required><br>
			<br>

			<button type="submit">Create Account</button>

		</form>

		<p>
			Already have an account? <a href="login.jsp">Login</a>
		</p>
	</div>

</body>
</html>
