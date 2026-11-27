<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="com.wagermind.model.QuizHistory" %>

<%
    List<QuizHistory> history =
        (List<QuizHistory>) request.getAttribute("quizHistory");

    // Direct access must go through QuizHistoryServlet.
    if (history == null) {
        response.sendRedirect("quiz-history");
        return;
    }

    SimpleDateFormat dateFormat =
        new SimpleDateFormat("dd MMM yyyy, hh:mm a");
%>

<!DOCTYPE html>
<html lang="en" data-bs-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quiz History | WagerMind</title>

    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="css/bootstrap-icons.min.css">
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/quiz-history.css">
</head>
<body>

<nav class="history-navbar">
    <a href="dashboard" class="brand d-inline-flex align-items-center gap-2">
        <span class="wm-brand-mark">
            <i class="bi bi-lightning-charge-fill"></i>
        </span>
        WAGER<span>MIND</span>
    </a>
    <a href="dashboard" class="dashboard-link">
        <i class="bi bi-arrow-left"></i>
        Back to Dashboard
    </a>
</nav>

<main class="history-container">

    <div class="history-header d-flex flex-wrap justify-content-between align-items-center gap-3">
        <div>
            <h1>Quiz History</h1>
            <p>Review your previous quiz performances.</p>
        </div>
        <a href="quiz.jsp" class="btn btn-brand">
            <i class="bi bi-plus-lg me-1"></i>
            New Quiz
        </a>
    </div>

    <% if (history.isEmpty()) { %>

        <div class="empty-history">
            <div class="empty-icon">📭</div>
            <h2>No Quiz History Yet</h2>
            <p>Complete your first quiz to see your results here.</p>
            <a href="quiz.jsp" class="start-button">
                <i class="bi bi-play-fill"></i>
                Start a Quiz
            </a>
        </div>

    <% } else { %>

        <div class="history-table-wrapper">
            <table class="history-table">
                <thead>
                    <tr>
                        <th>Quiz</th>
                        <th>Mode</th>
                        <th>Difficulty</th>
                        <th>Score</th>
                        <th>Percentage</th>
                        <th>Correct</th>
                        <th>Wrong</th>
                        <th>Date</th>
                    </tr>
                </thead>

                <tbody>
                <% for (QuizHistory item : history) { %>
                    <tr>
                        <td><%= item.getTitle() %></td>
                        <td><%= item.getQuizMode() %></td>
                        <td>
                            <span class="badge badge-soft">
                                <%= item.getDifficulty() %>
                            </span>
                        </td>

                        <td>
                            <%= String.format("%.0f / %.0f",
                                item.getScore(),
                                item.getMaxScore()) %>
                        </td>

                        <td>
                            <strong class="text-primary">
                                <%= String.format("%.1f%%",
                                    item.getPercentage()) %>
                            </strong>
                        </td>

                        <td class="text-success fw-semibold"><%= item.getCorrectCount() %></td>
                        <td class="text-danger fw-semibold"><%= item.getWrongCount() %></td>

                        <td>
                            <%= item.getCompletedAt() != null
                                ? dateFormat.format(item.getCompletedAt())
                                : "N/A" %>
                        </td>
                    </tr>
                <% } %>
                </tbody>
            </table>
        </div>

    <% } %>

</main>

<script src="js/bootstrap.bundle.min.js"></script>

</body>
</html>