<div class="dashboard-sidebar" style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white;">
    <div class="text-center mb-4 p-3">
        <i class="fas fa-user-shield fa-3x mb-3"></i>
        <h5 class="mb-1"><?php echo htmlspecialchars($_SESSION['admin_name'] ?? 'Admin'); ?></h5>
        <p class="mb-0 opacity-75"><small>Administrator</small></p>
    </div>
    
    <nav class="nav flex-column">
        <a class="nav-link text-white <?php echo basename($_SERVER['PHP_SELF']) == 'index.php' ? 'active' : ''; ?>" href="index.php">
            <i class="fas fa-dashboard"></i> Dashboard
        </a>
        <a class="nav-link text-white <?php echo basename($_SERVER['PHP_SELF']) == 'manage-users.php' ? 'active' : ''; ?>" href="manage-users.php">
            <i class="fas fa-users"></i> Manage Users
        </a>
        <a class="nav-link text-white <?php echo basename($_SERVER['PHP_SELF']) == 'manage-diets.php' ? 'active' : ''; ?>" href="manage-diets.php">
            <i class="fas fa-utensils"></i> Diet Plans
        </a>
        <a class="nav-link text-white <?php echo basename($_SERVER['PHP_SELF']) == 'manage-exercises.php' ? 'active' : ''; ?>" href="manage-exercises.php">
            <i class="fas fa-dumbbell"></i> Exercises
        </a>
        <a class="nav-link text-white <?php echo basename($_SERVER['PHP_SELF']) == 'analytics.php' ? 'active' : ''; ?>" href="analytics.php">
            <i class="fas fa-chart-bar"></i> Analytics
        </a>
        <a class="nav-link text-white <?php echo basename($_SERVER['PHP_SELF']) == 'activity-log.php' ? 'active' : ''; ?>" href="activity-log.php">
            <i class="fas fa-history"></i> Activity Log
        </a>
        <hr style="border-color: rgba(255,255,255,0.3);">
        <a class="nav-link text-white" href="<?php echo SITE_URL; ?>" target="_blank">
            <i class="fas fa-external-link-alt"></i> View Website
        </a>
        <a class="nav-link text-danger bg-white" href="logout.php">
            <i class="fas fa-sign-out-alt"></i> Logout
        </a>
    </nav>
</div>

<style>
.dashboard-sidebar .nav-link.text-white:hover,
.dashboard-sidebar .nav-link.text-white.active {
    background: rgba(255, 255, 255, 0.2) !important;
}
</style>