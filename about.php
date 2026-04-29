<?php
require_once 'config/config.php';
$pageTitle = "About Us";
require_once 'includes/header.php';
require_once 'includes/navbar.php';
?>

<section class="features-section" style="padding-top:80px;">
    <div class="container">
        <div class="text-center mb-5">
            <h2>About <span class="text-primary">Health Nova</span></h2>
            <p class="text-muted">Your smart companion for a healthier life</p>
        </div>

        <div class="row align-items-center mb-5 g-4">
            <div class="col-lg-6">
                <h3>Our Mission</h3>
                <p>Health Nova is a smart health and fitness management platform designed to help individuals monitor their health, calculate BMI, receive personalized diet and exercise recommendations, and track their fitness goals — all in one place.</p>
                <p>We believe that good health is the foundation of a fulfilling life. Our platform makes it easy, intuitive, and motivating to stay on top of your wellness journey.</p>
                <div class="alert alert-warning">
                    <i class="fas fa-exclamation-triangle"></i>
                    <strong>Health Disclaimer:</strong> Health Nova provides general health information for educational purposes only. It is not a substitute for professional medical advice.
                </div>
            </div>
            <div class="col-lg-6 text-center">
                <div style="font-size:7rem; opacity:0.15; color:var(--primary-purple);">
                    <i class="fas fa-heartbeat"></i>
                </div>
            </div>
        </div>

        <div class="row g-4 mb-5">
            <div class="col-md-4">
                <div class="card feature-box h-100">
                    <div class="card-body text-center">
                        <div class="card-icon mb-3"><i class="fas fa-bullseye"></i></div>
                        <h5>Our Vision</h5>
                        <p class="text-muted">To make personalized health management accessible to everyone, everywhere.</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card feature-box h-100">
                    <div class="card-body text-center">
                        <div class="card-icon mb-3"><i class="fas fa-shield-alt"></i></div>
                        <h5>Privacy First</h5>
                        <p class="text-muted">Your health data is yours. We follow strict privacy standards and GDPR principles.</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card feature-box h-100">
                    <div class="card-body text-center">
                        <div class="card-icon mb-3"><i class="fas fa-users"></i></div>
                        <h5>Community</h5>
                        <p class="text-muted">Join thousands of users already transforming their health with Health Nova.</p>
                    </div>
                </div>
            </div>
        </div>

        <div class="text-center mb-4">
            <h3>Meet the <span class="text-primary">Team</span></h3>
            <p class="text-muted">The developers behind Health Nova</p>
        </div>
        <div class="row g-4 justify-content-center mb-5">
            <div class="col-md-4">
                <div class="card feature-box h-100">
                    <div class="card-body text-center">
                        <div class="card-icon mb-3"><i class="fas fa-palette"></i></div>
                        <h5>Syeda Malaika Fatima</h5>
                        <p class="text-muted">Frontend UI Design &bull; Dashboard Design &bull; Responsive Implementation</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card feature-box h-100">
                    <div class="card-body text-center">
                        <div class="card-icon mb-3"><i class="fas fa-server"></i></div>
                        <h5>Raheen Fatima</h5>
                        <p class="text-muted">Backend Development &bull; Database Management &bull; Authentication System</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card feature-box h-100">
                    <div class="card-body text-center">
                        <div class="card-icon mb-3"><i class="fas fa-flask"></i></div>
                        <h5>Zainab Alvi</h5>
                        <p class="text-muted">BMI &amp; Diet Logic &bull; Exercise Module &bull; Testing &amp; Documentation</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<?php require_once 'includes/footer.php'; ?>