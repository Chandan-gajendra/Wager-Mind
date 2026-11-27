<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.google.gson.*"%>
<%@ page import="com.wagermind.model.User"%>

<%
User loggedInUser = (User) session.getAttribute("loggedInUser");

if (loggedInUser == null) {
    response.sendRedirect("login.jsp");
    return;
}

String generatedQuiz = (String) session.getAttribute("generatedQuiz");

if (generatedQuiz == null || generatedQuiz.isEmpty()) {
    response.sendRedirect("dashboard");
    return;
}

JsonObject quiz = JsonParser.parseString(generatedQuiz).getAsJsonObject();
JsonArray questions = quiz.getAsJsonArray("questions");

String category = (String) session.getAttribute("quizCategory");
String difficulty = (String) session.getAttribute("quizDifficulty");
Integer timer = (Integer) session.getAttribute("quizTimer");

if (questions == null || timer == null || questions.isEmpty() || timer <= 0) {
    response.sendRedirect("dashboard");
    return;
}
%>

<!DOCTYPE html>
<html lang="en" data-bs-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>WagerMind | Take Quiz</title>

    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="css/bootstrap-icons.min.css">
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/quiz-play.css">
</head>

<body>

    <!-- Navigation Bar -->
    <nav class="quiz-navbar">
        <a href="dashboard" class="brand d-inline-flex align-items-center gap-2">
            <span class="wm-brand-mark">
                <i class="bi bi-lightning-charge-fill"></i>
            </span>
            WAGER<span>MIND</span>
        </a>

        <a href="dashboard" class="dashboard-link">
            <i class="bi bi-grid-1x2-fill"></i>
            Dashboard
        </a>
    </nav>

    <main class="quiz-container">

        <div class="quiz-header">
            <h1><%= category %> Quiz</h1>
            <p>Test your knowledge and challenge yourself!</p>

            <div class="quiz-info">
                <span>
                    <i class="bi bi-layers me-1 text-primary"></i>
                    <%= difficulty %>
                </span>
                <span>
                    <i class="bi bi-list-check me-1 text-primary"></i>
                    <%= questions.size() %> Questions
                </span>
                <span>
                    <i class="bi bi-stopwatch me-1 text-primary"></i>
                    <%= timer %> Seconds / Question
                </span>
            </div>
        </div>

        <div class="quiz-progress-section">
            <div class="progress-details">
                <h3 id="question-number"></h3>
                <span id="progress-text">0% Completed</span>
            </div>

            <div class="progress-container">
                <div class="progress-bar" id="progress-bar"></div>
            </div>
        </div>

        <div class="timer-card" id="timer-card">
            <span><i class="bi bi-hourglass-split me-1"></i>Time Remaining</span>
            <h2 id="timer">00:00</h2>
        </div>

        <form id="quiz-form" action="submit-quiz" method="post">

            <%
            for (int i = 0; i < questions.size(); i++) {
                JsonObject question = questions.get(i).getAsJsonObject();
                JsonObject options = question.getAsJsonObject("options");
            %>

            <section class="question-card"
                style="<%= i == 0 ? "" : "display:none;" %>">

                <p class="question-label">
                    <i class="bi bi-question-circle me-1"></i>
                    QUESTION <%= i + 1 %>
                </p>

                <h2><%= question.get("question").getAsString() %></h2>

                <div class="answer-options">

                    <%
                    for (String option : new String[]{"A", "B", "C", "D"}) {
                    %>

                    <label class="answer-option">
                        <input type="radio"
                            name="answer_<%= i %>"
                            value="<%= option %>">

                        <span class="option-letter"><%= option %></span>

                        <span class="option-text">
                            <%= options.get(option).getAsString() %>
                        </span>
                    </label>

                    <%
                    }
                    %>

                </div>
            </section>

            <%
            }
            %>

            <div class="question-navigation">

                <button type="button" id="next-btn"
                    onclick="nextQuestion()">
                    Next Question
                    <i class="bi bi-arrow-right ms-1"></i>
                </button>

                <button type="submit" id="submit-btn"
                    style="display:none;">
                    Submit Quiz
                    <i class="bi bi-check2-circle ms-1"></i>
                </button>

            </div>

        </form>

    </main>

    <script>
        const questionCards = document.querySelectorAll(".question-card");
        const totalQuestions = questionCards.length;

        let currentQuestion = 0;
        let timeLeft = 0;
        let countdown = null;
        let quizSubmitted = false;

        const questionTime = Number("<%= timer %>");

        const nextBtn = document.getElementById("next-btn");
        const submitBtn = document.getElementById("submit-btn");
        const questionNumber = document.getElementById("question-number");
        const progressBar = document.getElementById("progress-bar");
        const progressText = document.getElementById("progress-text");
        const timerDisplay = document.getElementById("timer");
        const timerCard = document.getElementById("timer-card");
        const quizForm = document.getElementById("quiz-form");

        function updateTimer() {

            const minutes = Math.floor(timeLeft / 60);
            const seconds = timeLeft % 60;

            timerDisplay.textContent =
                String(minutes).padStart(2, "0") + ":" +
                String(seconds).padStart(2, "0");

            timerCard.classList.toggle("timer-warning", timeLeft <= 5);

            if (timeLeft <= 0) {

                clearInterval(countdown);

                if (currentQuestion < totalQuestions - 1) {
                    showQuestion(currentQuestion + 1);
                } else {
                    submitQuiz();
                }

                return;
            }

            timeLeft--;
        }

        function startTimer() {

            clearInterval(countdown);

            timeLeft = questionTime;

            updateTimer();

            countdown = setInterval(updateTimer, 1000);
        }

        function showQuestion(index) {

            if (index < 0 || index >= totalQuestions || quizSubmitted) {
                return;
            }

            questionCards.forEach((card, i) => {
                card.style.display = i === index ? "block" : "none";
            });

            currentQuestion = index;

            questionNumber.textContent =
                "Question " + (index + 1) + " of " + totalQuestions;

            nextBtn.style.display =
                index === totalQuestions - 1 ? "none" : "inline-flex";

            submitBtn.style.display =
                index === totalQuestions - 1 ? "inline-flex" : "none";

            const progress = ((index + 1) / totalQuestions) * 100;

            progressBar.style.width = progress + "%";
            progressText.textContent = Math.round(progress) + "% Completed";

            startTimer();
        }

        function nextQuestion() {

            if (currentQuestion < totalQuestions - 1) {
                showQuestion(currentQuestion + 1);
            }
        }

        function submitQuiz() {

            if (quizSubmitted) {
                return;
            }

            quizSubmitted = true;

            clearInterval(countdown);

            quizForm.querySelectorAll("input[required]").forEach(input => {
                input.required = false;
            });

            quizForm.submit();
        }

        quizForm.addEventListener("submit", function(event) {

            event.preventDefault();

            submitQuiz();
        });

        showQuestion(0);
    </script>

    <script src="js/bootstrap.bundle.min.js"></script>

</body>
</html>