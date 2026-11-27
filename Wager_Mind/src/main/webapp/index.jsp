<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en" data-bs-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>WagerMind - AI Quiz Platform</title>

    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="css/bootstrap-icons.min.css">
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/navbar.css">
</head>
<body>

    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg wm-navbar sticky-top">
        <div class="container">
            <a class="navbar-brand wm-brand" href="index.jsp">
                <span class="wm-brand-mark">
                    <i class="bi bi-lightning-charge-fill"></i>
                </span>
                WAGER<span>MIND</span>
            </a>

            <button class="navbar-toggler" type="button"
                    data-bs-toggle="collapse" data-bs-target="#landingNav"
                    aria-controls="landingNav" aria-expanded="false"
                    aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse" id="landingNav">
                <ul class="navbar-nav ms-auto align-items-lg-center gap-lg-1">
                    <li class="nav-item">
                        <a class="nav-link active" href="index.jsp">Home</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#about">About</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#features">Features</a>
                    </li>
                    <li class="nav-item ms-lg-2">
                        <a class="btn btn-soft nav-cta" href="login.jsp">Login</a>
                    </li>
                    <li class="nav-item ms-lg-1 mt-2 mt-lg-0">
                        <a class="btn btn-brand nav-cta" href="register.jsp">
                            Get Started
                            <i class="bi bi-arrow-right ms-1"></i>
                        </a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <section class="py-5" style="background: radial-gradient(circle at 15% 20%, rgba(79, 70, 229, 0.08) 0%, transparent 45%), radial-gradient(circle at 85% 80%, rgba(124, 58, 237, 0.07) 0%, transparent 45%);">
        <div class="container py-lg-5">
            <div class="row justify-content-center text-center">
                <div class="col-lg-9 col-xl-8">
                    <span class="section-badge mb-3">
                        <i class="bi bi-stars"></i>
                        AI POWERED QUIZ EXPERIENCE
                    </span>

                    <h1 class="display-4 fw-bold tracking-tight text-dark mb-3" style="letter-spacing: -0.03em;">
                        Challenge Your Mind.
                        <span class="d-block" style="color: var(--wm-primary);">Discover Your Potential.</span>
                    </h1>

                    <p class="lead text-muted-soft mx-auto mb-4" style="max-width: 620px;">
                        Experience intelligent quizzes powered by AI. Test your knowledge,
                        sharpen your skills, and track your growth with WagerMind.
                    </p>

                    <div class="d-flex flex-column flex-sm-row justify-content-center gap-3 mt-4">
                        <a href="register.jsp" class="btn btn-brand btn-lg px-4">
                            Get Started Free
                            <i class="bi bi-arrow-right ms-1"></i>
                        </a>
                        <a href="login.jsp" class="btn btn-soft btn-lg px-4">
                            <i class="bi bi-box-arrow-in-right me-1"></i>
                            Login to Account
                        </a>
                    </div>

                    <div class="d-flex flex-wrap justify-content-center gap-4 mt-5 pt-2 text-muted-soft small fw-medium">
                        <span><i class="bi bi-check-circle-fill text-success me-1"></i> Instant AI Generation</span>
                        <span><i class="bi bi-check-circle-fill text-success me-1"></i> 6 Core Subjects</span>
                        <span><i class="bi bi-check-circle-fill text-success me-1"></i> Custom Timers &amp; Difficulty</span>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- About Section -->
    <section class="py-5 border-top border-bottom bg-white" id="about">
        <div class="container py-3">
            <div class="row justify-content-center text-center">
                <div class="col-lg-8">
                    <span class="badge-soft mb-2">About the Platform</span>
                    <h2 class="fw-bold text-dark mb-3">What is WagerMind?</h2>
                    <p class="text-muted-soft fs-5 mb-0">
                        WagerMind is an AI-powered dynamic quiz platform that creates engaging,
                        tailored questions in real time based on your selected topics,
                        question counts, and difficulty levels.
                    </p>
                </div>
            </div>
        </div>
    </section>

    <!-- Features Section -->
    <section class="py-5" id="features">
        <div class="container py-4">
            <div class="text-center mb-5">
                <span class="badge-soft mb-2">Built for Learners</span>
                <h2 class="fw-bold text-dark">Why Choose WagerMind?</h2>
                <p class="text-muted-soft mb-0">Everything you need to practice smarter and measure real progress.</p>
            </div>

            <div class="row g-4">
                <div class="col-md-4">
                    <div class="wm-card h-100 p-4">
                        <div class="d-inline-flex align-items-center justify-content-center rounded-3 mb-3"
                             style="width: 3rem; height: 3rem; background-color: var(--wm-primary-soft); color: var(--wm-primary); font-size: 1.35rem;">
                            <i class="bi bi-cpu-fill"></i>
                        </div>
                        <h3 class="h5 fw-bold text-dark mb-2">AI Generated Quizzes</h3>
                        <p class="text-muted-soft mb-0">
                            Experience dynamically generated questions powered by artificial intelligence—no static, repetitive question banks.
                        </p>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="wm-card h-100 p-4">
                        <div class="d-inline-flex align-items-center justify-content-center rounded-3 mb-3"
                             style="width: 3rem; height: 3rem; background-color: var(--wm-success-soft); color: #059669; font-size: 1.35rem;">
                            <i class="bi bi-grid-fill"></i>
                        </div>
                        <h3 class="h5 fw-bold text-dark mb-2">Multiple Categories</h3>
                        <p class="text-muted-soft mb-0">
                            Explore General Knowledge, Sports, Technology, Science, History, and Mathematics across three difficulty tiers.
                        </p>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="wm-card h-100 p-4">
                        <div class="d-inline-flex align-items-center justify-content-center rounded-3 mb-3"
                             style="width: 3rem; height: 3rem; background-color: var(--wm-warning-soft); color: #d97706; font-size: 1.35rem;">
                            <i class="bi bi-graph-up-arrow"></i>
                        </div>
                        <h3 class="h5 fw-bold text-dark mb-2">Track Your Progress</h3>
                        <p class="text-muted-soft mb-0">
                            Monitor your accuracy, streaks, total points, and complete attempt history from your personal dashboard.
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer class="py-4 bg-white border-top">
        <div class="container text-center">
            <p class="text-muted-soft small mb-0">&copy; 2026 WagerMind. All Rights Reserved.</p>
        </div>
    </footer>

    <script src="js/bootstrap.bundle.min.js"></script>
</body>
</html>