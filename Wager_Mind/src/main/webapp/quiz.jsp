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
<html lang="en" data-bs-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>WagerMind - Quiz Configuration</title>

    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="css/bootstrap-icons.min.css">
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/navbar.css">
    <link rel="stylesheet" href="css/quiz.css">
</head>

<body>

<div class="quiz-page">

    <!-- NAVIGATION -->
    <nav class="navbar navbar-expand-lg wm-navbar sticky-top">
        <div class="container">

            <a class="navbar-brand wm-brand" href="dashboard">
                <span class="wm-brand-mark">
                    <i class="bi bi-lightning-charge-fill"></i>
                </span>
                WAGER<span>MIND</span>
            </a>

            <button class="navbar-toggler" type="button"
                    data-bs-toggle="collapse" data-bs-target="#quizNav"
                    aria-controls="quizNav" aria-expanded="false"
                    aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse" id="quizNav">
                <ul class="navbar-nav ms-auto align-items-lg-center gap-lg-1">
                    <li class="nav-item">
                        <a class="nav-link" href="dashboard">Dashboard</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="dashboard#categories">
                            Explore Quizzes
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="profile.jsp">My Profile</a>
                    </li>
                    <li class="nav-item ms-lg-2">
                        <a class="btn btn-soft nav-cta" href="logout">
                            <i class="bi bi-box-arrow-right me-1"></i>Logout
                        </a>
                    </li>
                </ul>
            </div>

        </div>
    </nav>

    <!-- QUIZ CONFIGURATION -->
    <main class="quiz-container">

        <div class="quiz-heading">
            <span class="quiz-tag">
                <i class="bi bi-stars"></i> AI Powered Quiz
            </span>
            <h1>Customize Your Challenge</h1>
            <p>Configure your quiz and get ready to test your knowledge.</p>
        </div>

        <form action="start-quiz" method="post"
              class="quiz-form glass-card">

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

                    <label class="difficulty-card">
                        <input type="radio" name="difficulty"
                               value="Easy" checked>
                        <span>Easy</span>
                        <small>Beginner level</small>
                    </label>

                    <label class="difficulty-card">
                        <input type="radio" name="difficulty"
                               value="Medium">
                        <span>Medium</span>
                        <small>Intermediate level</small>
                    </label>

                    <label class="difficulty-card">
                        <input type="radio" name="difficulty"
                               value="Hard">
                        <span>Hard</span>
                        <small>Expert level</small>
                    </label>

                </div>
            </div>

            <div class="row g-3">
                <div class="col-md-6">
                    <div class="form-group mb-0">
                        <label for="questionCount">Number of Questions</label>

                        <select id="questionCount" name="questionCount" required>
                            <option value="5">5 Questions</option>
                            <option value="10" selected>10 Questions</option>
                            <option value="15">15 Questions</option>
                            <option value="20">20 Questions</option>
                        </select>
                    </div>
                </div>

                <div class="col-md-6">
                    <div class="form-group mb-0">
                        <label for="timer">Time Per Question</label>

                        <select id="timer" name="timer" required>
                            <option value="15">15 Seconds</option>
                            <option value="30" selected>30 Seconds</option>
                            <option value="45">45 Seconds</option>
                            <option value="60">60 Seconds</option>
                        </select>
                    </div>
                </div>
            </div>

            <button type="submit" class="start-quiz-btn mt-4">
                Generate AI Quiz
                <i class="bi bi-arrow-right ms-1"></i>
            </button>

            <a href="dashboard" class="back-link">
                <i class="bi bi-arrow-left me-1"></i>
                Back to Dashboard
            </a>

        </form>

    </main>

</div>

<script src="js/bootstrap.bundle.min.js"></script>

</body>
</html>