<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>WagerMind - AI Quiz Platform</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/navbar.css">
</head>
<body>

    <nav class="navbar">
        <div class="logo">WAGER<span>MIND</span></div>

        <div class="nav-links">
            <a href="index.jsp">Home</a>
            <a href="#about">About</a>
            <a href="#features">Features</a>
            <a href="login.jsp">Login</a>
            <a href="register.jsp" class="nav-register">Get Started</a>
        </div>
    </nav>

    <section class="hero">
        <div class="hero-content">

            <p class="hero-tag">AI POWERED QUIZ EXPERIENCE</p>

            <h1>
                Challenge Your Mind.
                <span>Discover Your Potential.</span>
            </h1>

            <p class="hero-description">
                Experience intelligent quizzes powered by AI.
                Test your knowledge, improve your skills,
                and challenge yourself with WagerMind.
            </p>

            <div class="hero-buttons">
                <a href="register.jsp" class="primary-btn">
                    Get Started
                </a>

                <a href="login.jsp" class="secondary-btn">
                    Login
                </a>
            </div>

        </div>
    </section>

    <section class="about-section" id="about">

        <h2>What is WagerMind?</h2>

        <p>
            WagerMind is an AI-powered dynamic quiz platform
            that creates engaging questions based on your
            selected topics and difficulty levels.
        </p>

    </section>

    <section class="features-section" id="features">

        <h2>Why Choose WagerMind?</h2>

        <div class="features-grid">

            <div class="feature-card">
                <h3>AI Generated Quizzes</h3>
                <p>Experience dynamically generated questions
                powered by artificial intelligence.</p>
            </div>

            <div class="feature-card">
                <h3>Multiple Categories</h3>
                <p>Explore General Knowledge, Sports,
                Technology, Science and more.</p>
            </div>

            <div class="feature-card">
                <h3>Track Your Progress</h3>
                <p>Monitor your scores and improve
                your knowledge over time.</p>
            </div>

        </div>

    </section>

    <footer class="footer">
        <p>&copy; 2026 WagerMind. All Rights Reserved.</p>
    </footer>

</body>
</html>
