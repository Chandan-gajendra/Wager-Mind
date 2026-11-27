<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.wagermind.model.User" %>
<%
    User user = (User) session.getAttribute("loggedInUser");

    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String category = request.getParameter("category");

    if (category == null) {
        category = "General Knowledge";
    }

    String[] categories = {
        "General Knowledge", "Sports", "Technology",
        "Science", "History", "Mathematics"
    };

    boolean validCategory = false;

    for (String item : categories) {
        if (item.equals(category)) {
            validCategory = true;
            break;
        }
    }

    if (!validCategory) {
        category = "General Knowledge";
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>WagerMind - Quiz Configuration</title>

    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/navbar.css">
    <link rel="stylesheet" href="css/quiz.css">
</head>

<body>

<div class="quiz-page">

    <!-- NAVIGATION -->
    <nav class="navbar">
        <div class="logo">WAGER<span>MIND</span></div>

        <div class="nav-links">
            <a href="dashboard.jsp">Dashboard</a>
            <a href="dashboard.jsp#categories">Explore Quizzes</a>
            <a href="profile.jsp">My Profile</a>
            <a href="logout">Logout</a>
        </div>
    </nav>

    <!-- QUIZ CONFIGURATION -->
    <main class="quiz-container">

        <div class="quiz-heading">
            <p class="quiz-tag">AI POWERED QUIZ</p>
            <h1>Customize Your Challenge</h1>
            <p>Configure your quiz and get ready to test your knowledge.</p>
        </div>

        <form action="start-quiz" method="post" class="quiz-form">

            <div class="form-group">
                <label for="category">Choose Category</label>

                <select id="category" name="category" required>
                    <% for (String item : categories) { %>
                        <option value="<%= item %>"
                            <%= item.equals(category) ? "selected" : "" %>>
                            <%= item %>
                        </option>
                    <% } %>
                </select>
            </div>

            <div class="form-group">
                <label>Choose Difficulty</label>

                <div class="difficulty-options">

                    <label class="difficulty-card easy">
                        <input type="radio" name="difficulty"
                               value="Easy" checked>
                        <span>Easy</span>
                        <small>Beginner level</small>
                    </label>

                    <label class="difficulty-card medium">
                        <input type="radio" name="difficulty"
                               value="Medium">
                        <span>Medium</span>
                        <small>Intermediate level</small>
                    </label>

                    <label class="difficulty-card hard">
                        <input type="radio" name="difficulty"
                               value="Hard">
                        <span>Hard</span>
                        <small>Expert level</small>
                    </label>

                </div>
            </div>

            <div class="form-group">
                <label for="questionCount">Number of Questions</label>

                <select id="questionCount" name="questionCount" required>
                    <option value="5">5 Questions</option>
                    <option value="10" selected>10 Questions</option>
                    <option value="15">15 Questions</option>
                    <option value="20">20 Questions</option>
                </select>
            </div>

            <div class="form-group">
                <label for="timer">Time Per Question</label>

                <select id="timer" name="timer" required>
                    <option value="15">15 Seconds</option>
                    <option value="30" selected>30 Seconds</option>
                    <option value="45">45 Seconds</option>
                    <option value="60">60 Seconds</option>
                </select>
            </div>

            <button type="submit" class="start-quiz-btn">
                Generate AI Quiz →
            </button>

            <a href="dashboard.jsp" class="back-link">
                ← Back to Dashboard
            </a>

        </form>

    </main>

</div>

</body>
</html>
