<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.wagermind.model.User" %>
<%@ page import="java.text.SimpleDateFormat" %>

<%
    User user = (User) session.getAttribute("loggedInUser");

    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String username = user.getUsername() == null
        ? "Learner" : user.getUsername();

    String initial = username.isEmpty()
        ? "U" : username.substring(0, 1).toUpperCase();

    String role = user.getRole() == null
        ? "USER" : user.getRole();

    String status = user.getStatus() == null
        ? "ACTIVE" : user.getStatus();

    String email = user.getEmail() == null
        ? "Not available" : user.getEmail();

    SimpleDateFormat dateFormat =
        new SimpleDateFormat("dd MMM yyyy");

    String joinedDate = user.getCreatedAt() != null
        ? dateFormat.format(user.getCreatedAt())
        : "Not available";
%>

<!DOCTYPE html>
<html lang="en" data-bs-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Profile | WagerMind</title>

    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="css/bootstrap-icons.min.css">
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/navbar.css">
    <link rel="stylesheet" href="css/profile.css">
</head>
<body>

    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg wm-navbar sticky-top">
        <div class="container">

            <a class="navbar-brand wm-brand" href="dashboard">
                <span class="wm-brand-mark">
                    <i class="bi bi-lightning-charge-fill"></i>
                </span>
                WAGER<span>MIND</span>
            </a>

            <button class="navbar-toggler" type="button"
                    data-bs-toggle="collapse" data-bs-target="#profileNav"
                    aria-controls="profileNav" aria-expanded="false"
                    aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse" id="profileNav">
                <ul class="navbar-nav ms-auto align-items-lg-center gap-lg-1">
                    <li class="nav-item">
                        <a class="nav-link" href="dashboard">Dashboard</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="quiz.jsp">Start a Quiz</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="quiz-history">Quiz History</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="profile.jsp">My Profile</a>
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

    <main class="profile-page">
        <div class="profile-container">

            <div class="profile-header">
                <h1>My Profile</h1>
                <p>Your account details and quick links in one place.</p>
            </div>

            <div class="row g-4">

                <!-- Profile summary -->
                <div class="col-lg-4">
                    <div class="profile-card glass-card h-100 text-center">

                        <div class="profile-avatar">
                            <%= initial %>
                        </div>

                        <h2 class="profile-name"><%= username %></h2>
                        <p class="profile-email"><%= email %></p>

                        <div class="profile-badges">
                            <span class="profile-badge">
                                <i class="bi bi-person-badge"></i>
                                <%= role %>
                            </span>
                            <span class="profile-badge active">
                                <i class="bi bi-check-circle"></i>
                                <%= status %>
                            </span>
                        </div>

                        <div class="profile-actions">
                            <a href="quiz.jsp" class="btn btn-brand w-100">
                                <i class="bi bi-play-fill me-1"></i>
                                Start a Quiz
                            </a>
                            <a href="quiz-history" class="btn btn-soft w-100">
                                <i class="bi bi-clock-history me-1"></i>
                                View History
                            </a>
                        </div>

                    </div>
                </div>

                <!-- Account details -->
                <div class="col-lg-8">
                    <div class="profile-card glass-card h-100">

                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <h2 class="h5 fw-bold text-dark mb-0">Account Information</h2>
                            <span class="badge badge-soft">
                                <i class="bi bi-shield-check me-1"></i>
                                Verified account
                            </span>
                        </div>

                        <ul class="profile-info-list">

                            <li class="profile-info-item">
                                <span class="label">
                                    <i class="bi bi-person"></i>
                                    Username
                                </span>
                                <span class="value"><%= username %></span>
                            </li>

                            <li class="profile-info-item">
                                <span class="label">
                                    <i class="bi bi-envelope"></i>
                                    Email address
                                </span>
                                <span class="value"><%= email %></span>
                            </li>

                            <li class="profile-info-item">
                                <span class="label">
                                    <i class="bi bi-person-badge"></i>
                                    Account role
                                </span>
                                <span class="value"><%= role %></span>
                            </li>

                            <li class="profile-info-item">
                                <span class="label">
                                    <i class="bi bi-activity"></i>
                                    Account status
                                </span>
                                <span class="value"><%= status %></span>
                            </li>

                            <li class="profile-info-item">
                                <span class="label">
                                    <i class="bi bi-calendar3"></i>
                                    Member since
                                </span>
                                <span class="value"><%= joinedDate %></span>
                            </li>

                        </ul>

                        <div class="profile-tip mt-4">
                            <i class="bi bi-info-circle"></i>
                            Keep playing quizzes to improve your average score
                            and build your streak. Your latest attempts are always
                            available on the dashboard and in your quiz history.
                        </div>

                    </div>
                </div>

            </div>

        </div>
    </main>

    <script src="js/bootstrap.bundle.min.js"></script>

</body>
</html>