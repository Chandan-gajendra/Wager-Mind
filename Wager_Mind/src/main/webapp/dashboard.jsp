<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.wagermind.model.User" %>
<%@ page import="com.wagermind.model.QuizHistory" %>
<%@ page import="com.wagermind.model.DashboardStats" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>

<%
    User user = (User) session.getAttribute("loggedInUser");

    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Direct access to dashboard.jsp must go through DashboardServlet
    // so statistics and recent activity are loaded.
    DashboardStats stats =
        (DashboardStats) request.getAttribute("dashboardStats");

    if (stats == null) {
        response.sendRedirect("dashboard");
        return;
    }

    // Get quiz history
    List<QuizHistory> quizHistory =
        (List<QuizHistory>) request.getAttribute("quizHistory");

    int completed = stats.getQuizzesCompleted();
    double average = stats.getAverageScore();
    int streak = stats.getCurrentStreak();
    double points = stats.getTotalPoints();

    SimpleDateFormat dateFormat =
        new SimpleDateFormat("dd MMM yyyy, hh:mm a");
%>

<!DOCTYPE html>
<html lang="en" data-bs-theme="light">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
        content="width=device-width, initial-scale=1.0">

    <title>WagerMind - Dashboard</title>

    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="css/bootstrap-icons.min.css">
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/dashboard.css">

</head>

<body>

<div class="dashboard-layout">

    <!-- SIDEBAR -->
    <aside class="sidebar">

        <div class="sidebar-logo">
            <span class="wm-brand-mark">
                <i class="bi bi-lightning-charge-fill"></i>
            </span>
            WAGER<span>MIND</span>
        </div>

        <nav class="sidebar-nav">

            <a href="dashboard" class="active">
                <span><i class="bi bi-grid-1x2-fill"></i></span>
                Dashboard
            </a>

            <a href="#categories">
                <span><i class="bi bi-compass"></i></span>
                Explore Quizzes
            </a>

            <a href="#performance">
                <span><i class="bi bi-bar-chart-line"></i></span>
                My Performance
            </a>

            <a href="#activity">
                <span><i class="bi bi-clock-history"></i></span>
                Recent Activity
            </a>

            <a href="profile.jsp">
                <span><i class="bi bi-person-circle"></i></span>
                My Profile
            </a>

        </nav>

        <div class="sidebar-bottom">

            <a href="index.jsp">
                <span><i class="bi bi-house"></i></span>
                Home Page
            </a>

            <a href="logout">
                <span><i class="bi bi-box-arrow-right"></i></span>
                Logout
            </a>

        </div>

    </aside>


    <!-- MAIN CONTENT -->
    <main class="dashboard-main">


        <!-- TOP NAVIGATION -->
        <header class="dashboard-header">

            <div>

                <h2>Dashboard</h2>

                <p>Welcome back to your learning journey!</p>

            </div>

            <div class="user-info">

                <div class="user-avatar">
                    <%= user.getUsername().substring(0, 1).toUpperCase() %>
                </div>

                <span><%= user.getUsername() %></span>

            </div>

        </header>


        <!-- WELCOME SECTION -->
        <section class="welcome-banner">

            <div>

                <p class="welcome-tag">
                    Welcome to WagerMind
                </p>

                <h1>
                    Hello, <%= user.getUsername() %>!
                </h1>

                <p>
                    Ready to challenge your knowledge?
                    Start a new AI-powered quiz today.
                </p>

                <a href="#categories" class="dashboard-btn">
                    Start a Quiz
                    <i class="bi bi-arrow-right"></i>
                </a>

            </div>

            <div class="welcome-decoration">
                🧠
            </div>

        </section>


        <!-- STATISTICS -->
        <section class="stats-grid" id="performance">

            <div class="stat-card">

                <div class="stat-icon">
                    <i class="bi bi-bullseye text-primary"></i>
                </div>

                <h3><%= completed %></h3>

                <p>Quizzes Completed</p>

            </div>


            <div class="stat-card">

                <div class="stat-icon">
                    <i class="bi bi-trophy-fill text-warning"></i>
                </div>

                <h3><%= String.format("%.1f", average) %>%</h3>

                <p>Average Score</p>

            </div>


            <div class="stat-card">

                <div class="stat-icon">
                    <i class="bi bi-fire text-danger"></i>
                </div>

                <h3><%= streak %></h3>

                <p>Current Streak</p>

            </div>


            <div class="stat-card">

                <div class="stat-icon">
                    <i class="bi bi-star-fill text-info"></i>
                </div>

                <h3><%= String.format("%.0f", points) %></h3>

                <p>Total Points</p>

            </div>

        </section>


        <!-- QUIZ CATEGORIES -->
        <section class="dashboard-section" id="categories">

            <div class="section-heading">

                <div>

                    <h2>Explore Quiz Categories</h2>

                    <p>
                        Choose a topic and test your knowledge.
                    </p>

                </div>

            </div>


            <div class="category-grid">


                <div class="category-card">

                    <div class="category-icon">
                        <i class="bi bi-globe2 text-info"></i>
                    </div>

                    <h3>General Knowledge</h3>

                    <p>
                        Challenge yourself with questions about the world.
                    </p>

                    <a href="quiz.jsp?category=General%20Knowledge">
                        Explore Quiz <i class="bi bi-arrow-right"></i>
                    </a>

                </div>


                <div class="category-card">

                    <div class="category-icon">
                        <i class="bi bi-dribbble text-success"></i>
                    </div>

                    <h3>Sports</h3>

                    <p>
                        Test your knowledge of sports and competitions.
                    </p>

                    <a href="quiz.jsp?category=Sports">
                        Explore Quiz <i class="bi bi-arrow-right"></i>
                    </a>

                </div>


                <div class="category-card">

                    <div class="category-icon">
                        <i class="bi bi-cpu text-primary"></i>
                    </div>

                    <h3>Technology</h3>

                    <p>
                        Explore computers, AI and modern technology.
                    </p>

                    <a href="quiz.jsp?category=Technology">
                        Explore Quiz <i class="bi bi-arrow-right"></i>
                    </a>

                </div>


                <div class="category-card">

                    <div class="category-icon">
                        <i class="bi bi-flask text-warning"></i>
                    </div>

                    <h3>Science</h3>

                    <p>
                        Discover fascinating science and discoveries.
                    </p>

                    <a href="quiz.jsp?category=Science">
                        Explore Quiz <i class="bi bi-arrow-right"></i>
                    </a>

                </div>


                <div class="category-card">

                    <div class="category-icon">
                        <i class="bi bi-bank text-danger"></i>
                    </div>

                    <h3>History</h3>

                    <p>
                        Travel through historical events and civilizations.
                    </p>

                    <a href="quiz.jsp?category=History">
                        Explore Quiz <i class="bi bi-arrow-right"></i>
                    </a>

                </div>


                <div class="category-card">

                    <div class="category-icon">
                        <i class="bi bi-calculator text-info"></i>
                    </div>

                    <h3>Mathematics</h3>

                    <p>
                        Improve your logical and mathematical skills.
                    </p>

                    <a href="quiz.jsp?category=Mathematics">
                        Explore Quiz <i class="bi bi-arrow-right"></i>
                    </a>

                </div>


            </div>

        </section>


        <!-- RECENT ACTIVITY -->
        <section class="dashboard-section" id="activity">

            <div class="section-heading">

                <div>

                    <h2>Recent Quiz Activity</h2>

                    <p>
                        Your latest quiz attempts will appear here.
                    </p>

                </div>

                <a href="quiz-history" class="dashboard-btn">
                    View All
                    <i class="bi bi-arrow-right"></i>
                </a>

            </div>


            <div class="activity-list">

                <% if (quizHistory != null && !quizHistory.isEmpty()) {

                    int count = 0;

                    for (QuizHistory item : quizHistory) {

                        if (count++ >= 5) {
                            break;
                        }

                        String title = item.getTitle() == null
                            ? "Untitled Quiz"
                            : item.getTitle();

                        title = title.replace("&", "&amp;")
                                     .replace("<", "&lt;")
                                     .replace(">", "&gt;")
                                     .replace("\"", "&quot;")
                                     .replace("'", "&#39;");
                %>


                    <div class="activity-card">

                        <div class="activity-icon">
                            <i class="bi bi-journal-check text-primary"></i>
                        </div>

                        <div class="flex-grow-1">

                            <h3><%= title %></h3>

                            <p>

                                <span class="badge badge-soft me-1">
                                    <%= item.getDifficulty() %>
                                </span>

                                <span class="mx-1">&bull;</span>

                                Score:
                                <strong class="text-dark">
                                    <%= String.format("%.0f",
                                        item.getPercentage()) %>%
                                </strong>

                                <span class="mx-1">&bull;</span>

                                <%= item.getCompletedAt() != null
                                    ? dateFormat.format(item.getCompletedAt())
                                    : "Date unavailable" %>

                            </p>

                        </div>

                    </div>


                <%
                    }

                } else {
                %>


                    <div class="activity-card">

                        <div class="activity-icon">
                            <i class="bi bi-journal-plus text-primary"></i>
                        </div>

                        <div>

                            <h3>No quizzes completed yet</h3>

                            <p>
                                Start your first quiz to see your activity here.
                            </p>

                        </div>

                    </div>


                <% } %>

            </div>

        </section>


        <!-- FOOTER -->
        <footer class="dashboard-footer">

            &copy; 2026 WagerMind. All Rights Reserved.

        </footer>


    </main>

</div>

<script src="js/bootstrap.bundle.min.js"></script>

</body>

</html>