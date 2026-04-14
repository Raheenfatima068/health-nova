<?php
require_once 'config/config.php';

$pageTitle = "Home";
require_once 'includes/header.php';
require_once 'includes/navbar.php';
?>

<!-- Hero Section -->
<section class="hero-section">
    <div class="container">
        <div class="row align-items-center hero-content">
            <div class="col-lg-6">
                <h1 class="fade-in">Transform Your Health Journey</h1>
                <p class="fade-in">Track your fitness, plan your meals, and achieve your wellness goals with Health Nova - your smart health companion.</p>
                <div class="mt-4">
                    <?php if(isLoggedIn()): ?>
                        <a href="user/dashboard.php" class="btn btn-light btn-lg me-3">
                            <i class="fas fa-dashboard"></i> Go to Dashboard
                        </a>
                    <?php else: ?>
                        <a href="auth/register.php" class="btn btn-light btn-lg me-3">
                            <i class="fas fa-user-plus"></i> Get Started Free
                        </a>
                        <a href="auth/login.php" class="btn btn-outline-primary btn-lg" style="color: white; border-color: white;">
                            <i class="fas fa-sign-in-alt"></i> Login
                        </a>
                    <?php endif; ?>
                </div>
            </div>
            <div class="col-lg-6 text-center">
            <img src="https://via.placeholder.com/500x400/7c3aed/ffffff?text=Health+Nova" alt="Health Nova" class="hero-image">
            </div>
        </div>
    </div>
</section>

<!-- Features Section -->
<section class="features-section">
    <div class="container">
        <div class="text-center mb-5">
            <h2>Our <span class="text-primary">Amazing Features</span></h2>
            <p class="text-muted">Everything you need to manage your health in one place</p>
        </div>
        
        <div class="row g-4">
            <div class="col-md-4">
                <div class="card feature-box">
                    <div class="card-body">
                        <div class="card-icon">
                            <i class="fas fa-calculator"></i>
                        </div>
                        <h4>BMI Calculator</h4>
                        <p class="text-muted">Calculate and track your Body Mass Index with detailed history and progress charts.</p>
                    </div>
                </div>
            </div>
            
            <div class="col-md-4">
                <div class="card feature-box">
                    <div class="card-body">
                        <div class="card-icon">
                            <i class="fas fa-utensils"></i>
                        </div>
                        <h4>Smart Diet Plans</h4>
                        <p class="text-muted">Get personalized meal plans based on your BMI, goals, and dietary preferences.</p>
                    </div>
                </div>
            </div>
            
            <div class="col-md-4">
                <div class="card feature-box">
                    <div class="card-body">
                        <div class="card-icon">
                            <i class="fas fa-dumbbell"></i>
                        </div>
                        <h4>Exercise Tracker</h4>
                        <p class="text-muted">Access workout plans tailored to your fitness level and track your progress.</p>
                    </div>
                </div>
            </div>
            
            <div class="col-md-4">
                <div class="card feature-box">
                    <div class="card-body">
                        <div class="card-icon">
                            <i class="fas fa-chart-line"></i>
                        </div>
                        <h4>Health Dashboard</h4>
                        <p class="text-muted">Monitor weight, water intake, steps, and sleep with intuitive visualizations.</p>
                    </div>
                </div>
            </div>
            
            <div class="col-md-4">
                <div class="card feature-box">
                    <div class="card-body">
                        <div class="card-icon">
                            <i class="fas fa-bullseye"></i>
                        </div>
                        <h4>Goal Setting</h4>
                        <p class="text-muted">Set achievable fitness goals and track your progress towards them.</p>
                    </div>
                </div>
            </div>
            
            <div class="col-md-4">
                <div class="card feature-box">
                    <div class="card-body">
                        <div class="card-icon">
                            <i class="fas fa-trophy"></i>
                        </div>
                        <h4>Achievements</h4>
                        <p class="text-muted">Earn badges and maintain streaks to stay motivated on your journey.</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- How It Works Section -->
<section class="features-section bg-white">
    <div class="container">
        <div class="text-center mb-5">
            <h2>How It <span class="text-primary">Works</span></h2>
            <p class="text-muted">Get started in 3 simple steps</p>
        </div>
        
        <div class="row g-4">
            <div class="col-md-4 text-center">
                <div class="mb-3">
                    <div class="card-icon">
                        <i class="fas fa-user-plus"></i>
                    </div>
                </div>
                <h4>1. Create Account</h4>
                <p class="text-muted">Sign up for free and set up your profile with basic health information.</p>
            </div>
            
            <div class="col-md-4 text-center">
                <div class="mb-3">
                    <div class="card-icon">
                        <i class="fas fa-sliders-h"></i>
                    </div>
                </div>
                <h4>2. Set Your Goals</h4>
                <p class="text-muted">Define your health and fitness goals to get personalized recommendations.</p>
            </div>
            
            <div class="col-md-4 text-center">
                <div class="mb-3">
                    <div class="card-icon">
                        <i class="fas fa-rocket"></i>
                    </div>
                </div>
                <h4>3. Start Your Journey</h4>
                <p class="text-muted">Follow your diet plans, track workouts, and watch your progress grow!</p>
            </div>
        </div>
    </div>
</section>

<!-- Call to Action -->
<section class="features-section" style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);">
    <div class="container text-center text-white">
        <h2 class="text-white mb-4">Ready to Transform Your Health?</h2>
        <p class="mb-4" style="font-size: 1.25rem;">Join thousands of users already achieving their fitness goals</p>
        <?php if(!isLoggedIn()): ?>
            <a href="auth/register.php" class="btn btn-light btn-lg">
                <i class="fas fa-user-plus"></i> Start Your Free Journey Today
            </a>
        <?php endif; ?>
    </div>
</section>

<?php require_once 'includes/footer.php'; ?>