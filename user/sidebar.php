<div class="dashboard-sidebar">
    <div class="profile-card mb-4">
        <img src="<?php echo SITE_URL . 'uploads/profiles/' . ($_SESSION['user_profile_picture'] ?? 'default-avatar.png'); ?>" 
             alt="Profile" 
             class="profile-avatar">
        <h5 class="mb-1"><?php echo htmlspecialchars($_SESSION['user_name']); ?></h5>
        <p class="mb-0 opacity-75"><?php echo htmlspecialchars($_SESSION['user_email']); ?></p>
    </div>
    
    <nav class="nav flex-column">
        <a class="nav-link <?php echo basename($_SERVER['PHP_SELF']) == 'dashboard.php' ? 'active' : ''; ?>" href="dashboard.php">
            <i class="fas fa-dashboard"></i> Dashboard
        </a>
        <a class="nav-link <?php echo basename($_SERVER['PHP_SELF']) == 'profile.php' ? 'active' : ''; ?>" href="profile.php">
            <i class="fas fa-user"></i> My Profile
        </a>
        <a class="nav-link <?php echo basename($_SERVER['PHP_SELF']) == 'bmi-calculator.php' ? 'active' : ''; ?>" href="bmi-calculator.php">
            <i class="fas fa-calculator"></i> BMI Calculator
        </a>
        <a class="nav-link <?php echo basename($_SERVER['PHP_SELF']) == 'diet-plan.php' ? 'active' : ''; ?>" href="diet-plan.php">
            <i class="fas fa-utensils"></i> Diet Plans
        </a>
        <a class="nav-link <?php echo basename($_SERVER['PHP_SELF']) == 'exercises.php' ? 'active' : ''; ?>" href="exercises.php">
            <i class="fas fa-dumbbell"></i> Exercises
        </a>
        <a class="nav-link <?php echo basename($_SERVER['PHP_SELF']) == 'health-tracking.php' ? 'active' : ''; ?>" href="health-tracking.php">
            <i class="fas fa-heartbeat"></i> Health Tracking
        </a>
        <a class="nav-link <?php echo basename($_SERVER['PHP_SELF']) == 'goals.php' ? 'active' : ''; ?>" href="goals.php">
            <i class="fas fa-bullseye"></i> My Goals
        </a>
        <a class="nav-link <?php echo basename($_SERVER['PHP_SELF']) == 'achievements.php' ? 'active' : ''; ?>" href="achievements.php">
            <i class="fas fa-trophy"></i> Achievements
        </a>
        <hr>
        <a class="nav-link text-danger" href="../auth/logout.php">
            <i class="fas fa-sign-out-alt"></i> Logout
        </a>
    </nav>
</div>