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

    // Get quiz history
    List<QuizHistory> quizHistory =
        (List<QuizHistory>) request.getAttribute("quizHistory");

    // Get dashboard statistics
    DashboardStats stats =
        (DashboardStats) request.getAttribute("dashboardStats");

    int completed = stats != null
        ? stats.getQuizzesCompleted() : 0;

    double average = stats != null
        ? stats.getAverageScore() : 0;

    int streak = stats != null
        ? stats.getCurrentStreak() : 0;

    double points = stats != null
        ? stats.getTotalPoints() : 0;

    SimpleDateFormat dateFormat =
        new SimpleDateFormat("dd MMM yyyy, hh:mm a");
%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
        content="width=device-width, initial-scale=1.0">

    <title>WagerMind - Dashboard</title>

    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/navbar.css">
    <link rel="stylesheet" href="css/dashboard.css">

</head>

<body>

<div class="dashboard-layout">

    <!-- SIDEBAR -->
    <aside class="sidebar">

        <div class="sidebar-logo">
            WAGER<span>MIND</span>
        </div>

        <nav class="sidebar-nav">

            <a href="dashboard" class="active">
                <span>▦</span> Dashboard
            </a>

            <a href="#categories">
                <span>◈</span> Explore Quizzes
            </a>

            <a href="#performance">
                <span>▤</span> My Performance
            </a>

            <a href="#activity">
                <span>◷</span> Recent Activity
            </a>

            <a href="profile.jsp">
                <span>♙</span> My Profile
            </a>

        </nav>

        <div class="sidebar-bottom">

            <a href="index.jsp">Home Page</a>

            <a href="logout">Logout</a>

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
                    WELCOME TO WAGERMIND
                </p>

                <h1>
                    Hello, <%= user.getUsername() %>!
                </h1>

                <p>
                    Ready to challenge your knowledge?
                    Start a new AI-powered quiz today.
                </p>

                <a href="#categories" class="dashboard-btn">
                    Start a Quiz →
                </a>

            </div>

            <div class="welcome-decoration">
                🧠
            </div>

        </section>


        <!-- STATISTICS -->
        <section class="stats-grid" id="performance">

            <div class="stat-card">

                <div class="stat-icon">🎯</div>

                <h3><%= completed %></h3>

                <p>Quizzes Completed</p>

            </div>


            <div class="stat-card">

                <div class="stat-icon">🏆</div>

                <h3><%= String.format("%.1f", average) %>%</h3>

                <p>Average Score</p>

            </div>


            <div class="stat-card">

                <div class="stat-icon">🔥</div>

                <h3><%= streak %></h3>

                <p>Current Streak</p>

            </div>


            <div class="stat-card">

                <div class="stat-icon">⭐</div>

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

                    <div class="category-icon">🌍</div>

                    <h3>General Knowledge</h3>

                    <p>
                        Challenge yourself with questions about the world.
                    </p>

                    <a href="quiz.jsp?category=General%20Knowledge">
                        Explore Quiz →
                    </a>

                </div>


                <div class="category-card">

                    <div class="category-icon">⚽</div>

                    <h3>Sports</h3>

                    <p>
                        Test your knowledge of sports and competitions.
                    </p>

                    <a href="quiz.jsp?category=Sports">
                        Explore Quiz →
                    </a>

                </div>


                <div class="category-card">

                    <div class="category-icon">💻</div>

                    <h3>Technology</h3>

                    <p>
                        Explore computers, AI and modern technology.
                    </p>

                    <a href="quiz.jsp?category=Technology">
                        Explore Quiz →
                    </a>

                </div>


                <div class="category-card">

                    <div class="category-icon">🔬</div>

                    <h3>Science</h3>

                    <p>
                        Discover fascinating science and discoveries.
                    </p>

                    <a href="quiz.jsp?category=Science">
                        Explore Quiz →
                    </a>

                </div>


                <div class="category-card">

                    <div class="category-icon">📚</div>

                    <h3>History</h3>

                    <p>
                        Travel through historical events and civilizations.
                    </p>

                    <a href="quiz.jsp?category=History">
                        Explore Quiz →
                    </a>

                </div>


                <div class="category-card">

                    <div class="category-icon">🧮</div>

                    <h3>Mathematics</h3>

                    <p>
                        Improve your logical and mathematical skills.
                    </p>

                    <a href="quiz.jsp?category=Mathematics">
                        Explore Quiz →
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
                    View All →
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
                            📝
                        </div>

                        <div>

                            <h3><%= title %></h3>

                            <p>

                                <%= item.getDifficulty() %>

                                |

                                Score:

                                <%= String.format("%.0f",
                                    item.getPercentage()) %>%

                                |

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
                            📝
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

            © 2026 WagerMind. All Rights Reserved.

        </footer>


    </main>

</div>

</body>

</html>
