
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.wagermind.model.User" %>

<%
    User loggedInUser = (User) session.getAttribute("loggedInUser");

    if (loggedInUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Integer score = (Integer) session.getAttribute("quizScore");
    Integer total = (Integer) session.getAttribute("totalQuestions");

    if (score == null || total == null || total <= 0) {
        response.sendRedirect("dashboard.jsp");
        return;
    }

    double percentage = (score * 100.0) / total;
    int incorrect = total - score;

    String performanceMessage;
    String performanceTitle;

    if (percentage >= 80) {
        performanceTitle = "Excellent Work!";
        performanceMessage = "Outstanding performance! Keep up the great work.";
    } else if (percentage >= 50) {
        performanceTitle = "Good Effort!";
        performanceMessage = "You're making progress. Keep practicing and improving!";
    } else {
        performanceTitle = "Keep Learning!";
        performanceMessage = "Every attempt makes you better. Don't give up!";
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>WagerMind - Quiz Results</title>

    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/quiz-result.css">
</head>

<body>

    <!-- Navigation Bar -->
    <nav class="result-navbar">
        <a href="dashboard.jsp" class="brand">
            Wager<span>Mind</span>
        </a>

        <a href="dashboard.jsp" class="dashboard-link">
            Dashboard
        </a>
    </nav>

    <!-- Result Section -->
    <main class="result-page">

        <div class="result-card">

            <div class="result-icon">
                &#10003;
            </div>

            <h1>Quiz Completed!</h1>

            <p class="result-subtitle">
                Great job completing your quiz. Here's how you performed.
            </p>

            <!-- Score -->
            <div class="score-section">
                <p class="score-label">Your Final Score</p>

                <h2 class="score-value">
                    <%= String.format("%.1f", percentage) %><span>%</span>
                </h2>

                <div class="score-progress">
                    <div class="score-progress-fill"
                         style="width: <%= percentage %>%;">
                    </div>
                </div>

                <p class="score-fraction">
                    <%= score %> out of <%= total %> correct answers
                </p>
            </div>

            <!-- Statistics -->
            <div class="result-stats">

                <div class="stat-box correct">
                    <span class="stat-number"><%= score %></span>
                    <span class="stat-label">Correct</span>
                </div>

                <div class="stat-box incorrect">
                    <span class="stat-number"><%= incorrect %></span>
                    <span class="stat-label">Incorrect</span>
                </div>

                <div class="stat-box total">
                    <span class="stat-number"><%= total %></span>
                    <span class="stat-label">Total</span>
                </div>

            </div>

            <!-- Performance Message -->
            <div class="performance-message">
                <h3><%= performanceTitle %></h3>
                <p><%= performanceMessage %></p>
            </div>

            <!-- Action Buttons -->
            <div class="result-actions">
                <a href="quiz.jsp" class="btn-primary">
                    Take Another Quiz
                </a>

                <a href="dashboard.jsp" class="btn-secondary">
                    Back to Dashboard
                </a>
            </div>

        </div>

    </main>

</body>
</html>
