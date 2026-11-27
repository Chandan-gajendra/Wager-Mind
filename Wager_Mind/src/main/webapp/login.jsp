<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en" data-bs-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>WagerMind - Login</title>

    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="css/bootstrap-icons.min.css">
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/navbar.css">
</head>
<body>

    <div class="auth-page">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-10 col-xl-9">

                    <div class="auth-shell glass-card">
                        <div class="row g-0">

                            <!-- Branding panel -->
                            <div class="col-lg-5 auth-aside d-none d-lg-flex flex-column justify-content-between p-4 p-xl-5">
                                <a class="wm-brand mb-4" href="index.jsp">
                                    <span class="wm-brand-mark">
                                        <i class="bi bi-lightning-charge-fill"></i>
                                    </span>
                                    WAGER<span>MIND</span>
                                </a>

                                <div class="auth-aside-content">
                                    <span class="section-badge">Welcome back</span>
                                    <h2 class="mt-3">
                                        Your next challenge is waiting.
                                    </h2>
                                    <p class="mb-4">
                                        Sign in to continue your learning journey,
                                        start a new AI quiz, and keep building
                                        your streak.
                                    </p>

                                    <div class="auth-feature">
                                        <i class="bi bi-stars"></i>
                                        <span>Fresh AI-generated questions every time</span>
                                    </div>
                                    <div class="auth-feature">
                                        <i class="bi bi-graph-up-arrow"></i>
                                        <span>Track your scores and progress</span>
                                    </div>
                                    <div class="auth-feature">
                                        <i class="bi bi-shield-check"></i>
                                        <span>Your quiz history stays with your account</span>
                                    </div>
                                </div>

                                <p class="small text-muted-soft mb-0 mt-4">
                                    &copy; 2026 WagerMind
                                </p>
                            </div>

                            <!-- Login form -->
                            <div class="col-lg-7 bg-white">
                                <div class="auth-form-wrap">

                                    <a class="wm-brand d-inline-flex d-lg-none mb-4" href="index.jsp">
                                        <span class="wm-brand-mark">
                                            <i class="bi bi-lightning-charge-fill"></i>
                                        </span>
                                        WAGER<span>MIND</span>
                                    </a>

                                    <h1>Login to your account</h1>
                                    <p class="lead">
                                        Welcome back to WagerMind. Enter your
                                        details to continue.
                                    </p>

                                    <form action="login" method="post">

                                        <div class="mb-3">
                                            <label class="form-label" for="email">
                                                Email address
                                            </label>
                                            <div class="input-group">
                                                <span class="input-group-text">
                                                    <i class="bi bi-envelope"></i>
                                                </span>
                                                <input type="email"
                                                       class="form-control"
                                                       id="email"
                                                       name="email"
                                                       placeholder="you@example.com"
                                                       autocomplete="email"
                                                       required>
                                            </div>
                                        </div>

                                        <div class="mb-4">
                                            <label class="form-label" for="password">
                                                Password
                                            </label>
                                            <div class="input-group">
                                                <span class="input-group-text">
                                                    <i class="bi bi-lock"></i>
                                                </span>
                                                <input type="password"
                                                       class="form-control"
                                                       id="password"
                                                       name="password"
                                                       placeholder="Enter your password"
                                                       autocomplete="current-password"
                                                       required>
                                            </div>
                                        </div>

                                        <button type="submit"
                                                class="btn btn-brand btn-lg w-100">
                                            Login
                                            <i class="bi bi-arrow-right ms-1"></i>
                                        </button>

                                    </form>

                                    <div class="auth-divider">New to WagerMind?</div>

                                    <a href="register.jsp"
                                       class="btn btn-soft w-100">
                                        Create an account
                                    </a>

                                    <p class="text-center small mt-4 mb-0">
                                        <a href="index.jsp" class="text-muted-soft fw-medium">
                                            <i class="bi bi-arrow-left me-1"></i>
                                            Back to home
                                        </a>
                                    </p>

                                </div>
                            </div>

                        </div>
                    </div>

                </div>
            </div>
        </div>
    </div>

    <script src="js/bootstrap.bundle.min.js"></script>
</body>
</html>