<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="com.wagermind.model.QuizHistory" %>

<%
    List<QuizHistory> history =
        (List<QuizHistory>) request.getAttribute("quizHistory");

    SimpleDateFormat dateFormat =
        new SimpleDateFormat("dd MMM yyyy, hh:mm a");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Quiz History | WagerMind</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/quiz-history.css">
</head>
<body>

<nav class="history-navbar">
    <a href="dashboard.jsp" class="brand">WagerMind</a>
    <a href="dashboard.jsp" class="dashboard-link">
        Back to Dashboard
    </a>
</nav>

<main class="history-container">

    <div class="history-header">
        <h1>Quiz History</h1>
        <p>Review your previous quiz performances.</p>
    </div>

    <% if (history == null || history.isEmpty()) { %>

        <div class="empty-history">
            <h2>No Quiz History Yet</h2>
            <p>Complete your first quiz to see your results here.</p>
            <a href="quiz.jsp" class="start-button">Start a Quiz</a>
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
                        <td><%= item.getDifficulty() %></td>

                        <td>
                            <%= String.format("%.0f / %.0f",
                                item.getScore(),
                                item.getMaxScore()) %>
                        </td>

                        <td>
                            <strong>
                                <%= String.format("%.1f%%",
                                    item.getPercentage()) %>
                            </strong>
                        </td>

                        <td><%= item.getCorrectCount() %></td>
                        <td><%= item.getWrongCount() %></td>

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

</body>
</html>
