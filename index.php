<?php
require_once 'config/config.php';

$pageTitle = "Home";
require_once 'includes/header.php';
require_once 'includes/navbar.php';
?>

<!-- ==================== HERO SECTION ==================== -->
<section class="hero-section">
    <div class="container">
        <div class="row align-items-center hero-content">

            <!-- Left: Text Content -->
            <div class="col-lg-6 mb-4 mb-lg-0">
                <h1 class="fade-in">Transform Your<br>Health Journey</h1>
                <p class="fade-in">
                    Track your fitness, plan your meals, and achieve your 
                    wellness goals with Health Nova - your smart health companion.
                </p>
                <div class="mt-4 d-flex flex-wrap gap-3">
                    <?php if(isLoggedIn()): ?>
                        <a href="user/dashboard.php" class="btn btn-light btn-lg">
                            <i class="fas fa-tachometer-alt"></i> Go to Dashboard
                        </a>
                    <?php else: ?>
                        <a href="auth/register.php" class="btn btn-light btn-lg">
                            <i class="fas fa-user-plus"></i> Get Started Free
                        </a>
                        <a href="auth/login.php" class="btn btn-outline-light btn-lg">
                            <i class="fas fa-sign-in-alt"></i> Login
                        </a>
                    <?php endif; ?>
                </div>

                <!-- Mini Stats -->
                <div class="row mt-5 g-3">
                    <div class="col-4">
                        <div class="hero-stat">
                            <h3>500+</h3>
                            <p>Active Users</p>
                        </div>
                    </div>
                    <div class="col-4">
                        <div class="hero-stat">
                            <h3>50+</h3>
                            <p>Diet Plans</p>
                        </div>
                    </div>
                    <div class="col-4">
                        <div class="hero-stat">
                            <h3>100+</h3>
                            <p>Exercises</p>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Right: Hero Image (GIF) -->
            <div class="col-lg-6 text-center mt-4 mt-lg-0">
                <div class="hero-img-wrapper">
                    <img src="<?php echo SITE_URL; ?>assets/images/hero-animated.svg" 
                         alt="Health Nova - Smart Health and Fitness Management" 
                         class="hero-gif-svg"
                         loading="lazy">
                </div>
            </div>

        </div>
    </div>
</section>

<!-- ==================== FEATURES SECTION ==================== -->
<section class="features-section">
    <div class="container">
        <div class="text-center mb-5">
            <h2>Our <span class="text-primary">Amazing Features</span></h2>
            <p class="text-muted">Everything you need to manage your health in one place</p>
        </div>
        
        <div class="row g-4">
            <div class="col-md-4">
                <div class="card feature-box h-100">
                    <div class="card-body text-center">
                        <div class="card-icon mb-3">
                            <i class="fas fa-calculator"></i>
                        </div>
                        <h4>BMI Calculator</h4>
                        <p class="text-muted">
                            Calculate and track your Body Mass Index with 
                            detailed history and progress charts.
                        </p>
                    </div>
                </div>
            </div>
            
            <div class="col-md-4">
                <div class="card feature-box h-100">
                    <div class="card-body text-center">
                        <div class="card-icon mb-3">
                            <i class="fas fa-utensils"></i>
                        </div>
                        <h4>Smart Diet Plans</h4>
                        <p class="text-muted">
                            Get personalized meal plans based on your BMI, 
                            goals, and dietary preferences.
                        </p>
                    </div>
                </div>
            </div>
            
            <div class="col-md-4">
                <div class="card feature-box h-100">
                    <div class="card-body text-center">
                        <div class="card-icon mb-3">
                            <i class="fas fa-dumbbell"></i>
                        </div>
                        <h4>Exercise Tracker</h4>
                        <p class="text-muted">
                            Access workout plans tailored to your fitness 
                            level and track your daily progress.
                        </p>
                    </div>
                </div>
            </div>
            
            <div class="col-md-4">
                <div class="card feature-box h-100">
                    <div class="card-body text-center">
                        <div class="card-icon mb-3">
                            <i class="fas fa-chart-line"></i>
                        </div>
                        <h4>Health Dashboard</h4>
                        <p class="text-muted">
                            Monitor weight, water intake, steps, and sleep 
                            with intuitive visualizations.
                        </p>
                    </div>
                </div>
            </div>
            
            <div class="col-md-4">
                <div class="card feature-box h-100">
                    <div class="card-body text-center">
                        <div class="card-icon mb-3">
                            <i class="fas fa-bullseye"></i>
                        </div>
                        <h4>Goal Setting</h4>
                        <p class="text-muted">
                            Set achievable fitness goals and track your 
                            progress towards each milestone.
                        </p>
                    </div>
                </div>
            </div>
            
            <div class="col-md-4">
                <div class="card feature-box h-100">
                    <div class="card-body text-center">
                        <div class="card-icon mb-3">
                            <i class="fas fa-trophy"></i>
                        </div>
                        <h4>Achievements</h4>
                        <p class="text-muted">
                            Earn badges and maintain streaks to stay 
                            motivated throughout your journey.
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- ==================== HOW IT WORKS ==================== -->
<section class="features-section" style="background-color: var(--gray-100);">
    <div class="container">
        <div class="text-center mb-5">
            <h2>How It <span class="text-primary">Works</span></h2>
            <p class="text-muted">Get started in 3 simple steps</p>
        </div>
        
        <div class="row g-4">
            <div class="col-md-4 text-center">
                <div class="how-step-icon mb-4">
                    <i class="fas fa-user-plus fa-2x"></i>
                    <div class="step-number">1</div>
                </div>
                <h4>Create Account</h4>
                <p class="text-muted">
                    Sign up for free and set up your profile 
                    with basic health information.
                </p>
            </div>
            
            <div class="col-md-4 text-center">
                <div class="how-step-icon mb-4">
                    <i class="fas fa-sliders-h fa-2x"></i>
                    <div class="step-number">2</div>
                </div>
                <h4>Set Your Goals</h4>
                <p class="text-muted">
                    Define your health and fitness goals to 
                    get personalized recommendations.
                </p>
            </div>
            
            <div class="col-md-4 text-center">
                <div class="how-step-icon mb-4">
                    <i class="fas fa-rocket fa-2x"></i>
                    <div class="step-number">3</div>
                </div>
                <h4>Start Your Journey</h4>
                <p class="text-muted">
                    Follow your diet plans, track workouts, 
                    and watch your progress grow.
                </p>
            </div>
        </div>
    </div>
</section>

<!-- ==================== STATS SECTION ==================== -->
<section class="features-section" style="background: var(--white);">
    <div class="container">
        <div class="text-center mb-5">
            <h2>Trusted by <span class="text-primary">Thousands</span></h2>
            <p class="text-muted">Numbers that speak for themselves</p>
        </div>
        <div class="row g-4 text-center">
            <div class="col-md-3 col-6">
                <div class="stat-highlight">
                    <h2>500+</h2>
                    <p class="text-muted mb-0">Active Users</p>
                </div>
            </div>
            <div class="col-md-3 col-6">
                <div class="stat-highlight">
                    <h2>50+</h2>
                    <p class="text-muted mb-0">Diet Plans</p>
                </div>
            </div>
            <div class="col-md-3 col-6">
                <div class="stat-highlight">
                    <h2>100+</h2>
                    <p class="text-muted mb-0">Exercises</p>
                </div>
            </div>
            <div class="col-md-3 col-6">
                <div class="stat-highlight">
                    <h2>99%</h2>
                    <p class="text-muted mb-0">Satisfaction</p>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- ==================== CALL TO ACTION ==================== -->
<section class="features-section" 
         style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);">
    <div class="container text-center">
        <h2 class="text-white mb-3">Ready to Transform Your Health?</h2>
        <p class="text-white mb-4" style="font-size: 1.2rem; opacity: 0.92;">
            Join thousands of users already achieving their fitness goals with Health Nova.
        </p>
        <?php if(!isLoggedIn()): ?>
            <a href="auth/register.php" class="btn btn-light btn-lg me-3">
                <i class="fas fa-user-plus"></i> Start Free Today
            </a>
            <a href="auth/login.php" class="btn btn-outline-light btn-lg">
                <i class="fas fa-sign-in-alt"></i> Login
            </a>
        <?php else: ?>
            <a href="user/dashboard.php" class="btn btn-light btn-lg">
                <i class="fas fa-tachometer-alt"></i> Go to Dashboard
            </a>
        <?php endif; ?>
    </div>
</section>

<?php require_once 'includes/footer.php'; ?>