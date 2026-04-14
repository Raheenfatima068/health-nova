<?php
require_once '../config/config.php';

// Check if user is logged in
if(!isLoggedIn()) {
    redirect('auth/login.php');
}

$pageTitle = "Dashboard";
$user_id = $_SESSION['user_id'];

// Get database connection
$db = new Database();
$conn = $db->getConnection();

// Get user profile data
$stmt = $conn->prepare("SELECT u.*, up.height, up.weight, up.activity_level, up.health_goal, up.water_goal, up.step_goal, up.sleep_goal 
                        FROM users u 
                        LEFT JOIN user_profiles up ON u.user_id = up.user_id 
                        WHERE u.user_id = ?");
$stmt->bind_param("i", $user_id);
$stmt->execute();
$user = $stmt->get_result()->fetch_assoc();
$stmt->close();

// Get latest BMI
$stmt = $conn->prepare("SELECT bmi_value, bmi_category, recorded_at FROM bmi_records WHERE user_id = ? ORDER BY recorded_at DESC LIMIT 1");
$stmt->bind_param("i", $user_id);
$stmt->execute();
$latest_bmi = $stmt->get_result()->fetch_assoc();
$stmt->close();

// Get today's health tracking
$today = date('Y-m-d');
$stmt = $conn->prepare("SELECT * FROM health_tracking WHERE user_id = ? AND tracking_date = ?");
$stmt->bind_param("is", $user_id, $today);
$stmt->execute();
$today_tracking = $stmt->get_result()->fetch_assoc();
$stmt->close();

// Get active goals count
$stmt = $conn->prepare("SELECT COUNT(*) as goal_count FROM goals WHERE user_id = ? AND is_active = 1");
$stmt->bind_param("i", $user_id);
$stmt->execute();
$active_goals = $stmt->get_result()->fetch_assoc()['goal_count'];
$stmt->close();

// Get workout streak
$stmt = $conn->prepare("SELECT current_streak FROM streaks WHERE user_id = ? AND streak_type = 'workout'");
$stmt->bind_param("i", $user_id);
$stmt->execute();
$workout_streak = $stmt->get_result()->fetch_assoc()['current_streak'] ?? 0;
$stmt->close();

// Get recent activities (last 5 BMI records)
$stmt = $conn->prepare("SELECT bmi_value, bmi_category, recorded_at FROM bmi_records WHERE user_id = ? ORDER BY recorded_at DESC LIMIT 5");
$stmt->bind_param("i", $user_id);
$stmt->execute();
$recent_activities = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
$stmt->close();

// Get achievements count
$stmt = $conn->prepare("SELECT COUNT(*) as achievement_count FROM user_achievements WHERE user_id = ?");
$stmt->bind_param("i", $user_id);
$stmt->execute();
$achievement_count = $stmt->get_result()->fetch_assoc()['achievement_count'];
$stmt->close();

$db->closeConnection();

// Calculate percentages
$water_percentage = $today_tracking ? round(($today_tracking['water_intake'] / $user['water_goal']) * 100) : 0;
$water_percentage = min($water_percentage, 100);

$steps_percentage = $today_tracking ? round(($today_tracking['steps_count'] / $user['step_goal']) * 100) : 0;
$steps_percentage = min($steps_percentage, 100);

$sleep_percentage = $today_tracking ? round(($today_tracking['sleep_hours'] / $user['sleep_goal']) * 100) : 0;
$sleep_percentage = min($sleep_percentage, 100);

$additionalCSS = '<link rel="stylesheet" href="' . SITE_URL . 'assets/css/dashboard.css">';
require_once '../includes/header.php';
require_once '../includes/navbar.php';
?>

<div class="container-fluid py-4">
    <div class="row">
               <!-- Sidebar -->
        <div class="col-lg-3 col-md-4">
            <div class="dashboard-sidebar">
                <!-- Profile Section -->
                <div class="profile-card mb-4">
                    <?php 
                    // ✅ Always get fresh picture from database
                    $fresh_pic = $user['profile_picture'] ?? 'default-avatar.png';
                    $_SESSION['user_profile_picture'] = $fresh_pic;
                    ?>
                    <img src="<?php echo SITE_URL . 'uploads/profiles/' . $fresh_pic; ?>" 
                         alt="Profile" 
                         class="profile-avatar"
                         onerror="this.src='https://ui-avatars.com/api/?name=<?php echo urlencode($user['full_name']); ?>&background=7c3aed&color=fff&size=120'">
                    <h5 class="mb-1"><?php echo htmlspecialchars($user['full_name']); ?></h5>
                    <p class="mb-0 opacity-75"><?php echo htmlspecialchars($user['email']); ?></p>
                </div>
                
                <!-- Navigation Menu -->
                <nav class="nav flex-column">
                    <a class="nav-link active" href="dashboard.php">
                        <i class="fas fa-dashboard"></i> Dashboard
                    </a>
                    <a class="nav-link" href="profile.php">
                        <i class="fas fa-user"></i> My Profile
                    </a>
                    <a class="nav-link" href="bmi-calculator.php">
                        <i class="fas fa-calculator"></i> BMI Calculator
                    </a>
                    <a class="nav-link" href="diet-plan.php">
                        <i class="fas fa-utensils"></i> Diet Plans
                    </a>
                    <a class="nav-link" href="exercises.php">
                        <i class="fas fa-dumbbell"></i> Exercises
                    </a>
                    <a class="nav-link" href="health-tracking.php">
                        <i class="fas fa-heartbeat"></i> Health Tracking
                    </a>
                    <a class="nav-link" href="goals.php">
                        <i class="fas fa-bullseye"></i> My Goals
                    </a>
                    <a class="nav-link" href="achievements.php">
                        <i class="fas fa-trophy"></i> Achievements
                    </a>
                    <hr>
                    <a class="nav-link text-danger" href="../auth/logout.php">
                        <i class="fas fa-sign-out-alt"></i> Logout
                    </a>
                </nav>
            </div>
        </div>
        
        <!-- Main Content -->
        <div class="col-lg-9 col-md-8">
            <!-- Welcome Message -->
            <div class="mb-4">
                <h2>Welcome back, <?php echo htmlspecialchars(explode(' ', $user['full_name'])[0]); ?>! 👋</h2>
                <p class="text-muted">Here's your health summary for today</p>
            </div>
            
            <?php displayMessage(); ?>
            
            <!-- Quick Stats -->
            <div class="row g-3 mb-4">
                <div class="col-lg-3 col-md-6">
                    <div class="stat-card purple">
                        <div class="stat-icon">
                            <i class="fas fa-calculator"></i>
                        </div>
                        <div class="stat-value">
                            <?php echo $latest_bmi ? number_format($latest_bmi['bmi_value'], 1) : '--'; ?>
                        </div>
                        <div class="stat-label">Current BMI</div>
                        <?php if($latest_bmi): ?>
                            <small class="text-muted d-block mt-2">
                                <?php echo ucfirst($latest_bmi['bmi_category']); ?>
                            </small>
                        <?php endif; ?>
                    </div>
                </div>
                
                <div class="col-lg-3 col-md-6">
                    <div class="stat-card green">
                        <div class="stat-icon">
                            <i class="fas fa-fire"></i>
                        </div>
                        <div class="stat-value"><?php echo $workout_streak; ?></div>
                        <div class="stat-label">Day Streak</div>
                        <small class="text-muted d-block mt-2">Keep it up!</small>
                    </div>
                </div>
                
                <div class="col-lg-3 col-md-6">
                    <div class="stat-card orange">
                        <div class="stat-icon">
                            <i class="fas fa-bullseye"></i>
                        </div>
                        <div class="stat-value"><?php echo $active_goals; ?></div>
                        <div class="stat-label">Active Goals</div>
                        <small class="text-muted d-block mt-2">In progress</small>
                    </div>
                </div>
                
                <div class="col-lg-3 col-md-6">
                    <div class="stat-card blue">
                        <div class="stat-icon">
                            <i class="fas fa-trophy"></i>
                        </div>
                        <div class="stat-value"><?php echo $achievement_count; ?></div>
                        <div class="stat-label">Achievements</div>
                        <small class="text-muted d-block mt-2">Earned</small>
                    </div>
                </div>
            </div>
            
            <!-- Today's Progress -->
            <div class="row g-3 mb-4">
                <div class="col-md-12">
                    <div class="card">
                        <div class="card-header">
                            <h5 class="mb-0"><i class="fas fa-chart-line"></i> Today's Progress</h5>
                        </div>
                        <div class="card-body">
                            <div class="row">
                                <!-- Water Intake -->
                                <div class="col-md-4 text-center mb-3">
                                    <h6><i class="fas fa-tint text-info"></i> Water Intake</h6>
                                    <div class="progress-ring">
                                        <svg width="150" height="150">
                                            <circle class="progress-ring-circle" cx="75" cy="75" r="65"></circle>
                                            <circle class="progress-ring-progress" 
                                                    cx="75" cy="75" r="65"
                                                    stroke-dasharray="408.4"
                                                    stroke-dashoffset="<?php echo 408.4 - (408.4 * $water_percentage / 100); ?>"></circle>
                                        </svg>
                                        <div class="progress-ring-text"><?php echo $water_percentage; ?>%</div>
                                    </div>
                                    <p class="mb-0 mt-2">
                                        <?php echo $today_tracking['water_intake'] ?? 0; ?> / <?php echo $user['water_goal']; ?> cups
                                    </p>
                                    <a href="health-tracking.php" class="btn btn-sm btn-outline-primary mt-2">
                                        <i class="fas fa-plus"></i> Add Water
                                    </a>
                                </div>
                                
                                <!-- Steps Count -->
                                <div class="col-md-4 text-center mb-3">
                                    <h6><i class="fas fa-walking text-success"></i> Steps</h6>
                                    <div class="progress-ring">
                                        <svg width="150" height="150">
                                            <circle class="progress-ring-circle" cx="75" cy="75" r="65"></circle>
                                            <circle class="progress-ring-progress" 
                                                    cx="75" cy="75" r="65"
                                                    stroke-dasharray="408.4"
                                                    stroke-dashoffset="<?php echo 408.4 - (408.4 * $steps_percentage / 100); ?>"></circle>
                                        </svg>
                                        <div class="progress-ring-text"><?php echo $steps_percentage; ?>%</div>
                                    </div>
                                    <p class="mb-0 mt-2">
                                        <?php echo number_format($today_tracking['steps_count'] ?? 0); ?> / <?php echo number_format($user['step_goal']); ?> steps
                                    </p>
                                    <a href="health-tracking.php" class="btn btn-sm btn-outline-primary mt-2">
                                        <i class="fas fa-plus"></i> Add Steps
                                    </a>
                                </div>
                                
                                <!-- Sleep Hours -->
                                <div class="col-md-4 text-center mb-3">
                                    <h6><i class="fas fa-moon text-warning"></i> Sleep</h6>
                                    <div class="progress-ring">
                                        <svg width="150" height="150">
                                            <circle class="progress-ring-circle" cx="75" cy="75" r="65"></circle>
                                            <circle class="progress-ring-progress" 
                                                    cx="75" cy="75" r="65"
                                                    stroke-dasharray="408.4"
                                                    stroke-dashoffset="<?php echo 408.4 - (408.4 * $sleep_percentage / 100); ?>"></circle>
                                        </svg>
                                        <div class="progress-ring-text"><?php echo $sleep_percentage; ?>%</div>
                                    </div>
                                    <p class="mb-0 mt-2">
                                        <?php echo $today_tracking['sleep_hours'] ?? 0; ?> / <?php echo $user['sleep_goal']; ?> hours
                                    </p>
                                    <a href="health-tracking.php" class="btn btn-sm btn-outline-primary mt-2">
                                        <i class="fas fa-plus"></i> Log Sleep
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- Recent Activity -->
            <div class="row g-3">
                <div class="col-md-6">
                    <div class="card">
                        <div class="card-header">
                            <h5 class="mb-0"><i class="fas fa-history"></i> Recent BMI Records</h5>
                        </div>
                        <div class="card-body">
                            <?php if(count($recent_activities) > 0): ?>
                                <div class="timeline">
                                    <?php foreach($recent_activities as $activity): ?>
                                        <div class="timeline-item">
                                            <div class="timeline-date">
                                                <?php echo date('M d, Y - h:i A', strtotime($activity['recorded_at'])); ?>
                                            </div>
                                            <div>
                                                <strong>BMI: <?php echo number_format($activity['bmi_value'], 1); ?></strong>
                                                <span class="badge badge-<?php 
                                                    echo $activity['bmi_category'] == 'normal' ? 'success' : 
                                                        ($activity['bmi_category'] == 'underweight' ? 'info' : 'warning'); 
                                                ?> ms-2">
                                                    <?php echo ucfirst($activity['bmi_category']); ?>
                                                </span>
                                            </div>
                                        </div>
                                    <?php endforeach; ?>
                                </div>
                                <a href="bmi-calculator.php" class="btn btn-sm btn-primary w-100 mt-3">
                                    View All Records
                                </a>
                            <?php else: ?>
                                <div class="text-center py-4">
                                    <i class="fas fa-inbox fa-3x text-muted mb-3"></i>
                                    <p class="text-muted">No BMI records yet</p>
                                    <a href="bmi-calculator.php" class="btn btn-primary">
                                        Calculate BMI Now
                                    </a>
                                </div>
                            <?php endif; ?>
                        </div>
                    </div>
                </div>
                
                <div class="col-md-6">
                    <div class="card">
                        <div class="card-header">
                            <h5 class="mb-0"><i class="fas fa-bolt"></i> Quick Actions</h5>
                        </div>
                        <div class="card-body">
                            <div class="d-grid gap-2">
                                <a href="bmi-calculator.php" class="btn btn-outline-primary">
                                    <i class="fas fa-calculator"></i> Calculate BMI
                                </a>
                                <a href="diet-plan.php" class="btn btn-outline-primary">
                                    <i class="fas fa-utensils"></i> Get Diet Plan
                                </a>
                                <a href="exercises.php" class="btn btn-outline-primary">
                                    <i class="fas fa-dumbbell"></i> Browse Exercises
                                </a>
                                <a href="goals.php" class="btn btn-outline-primary">
                                    <i class="fas fa-bullseye"></i> Set New Goal
                                </a>
                                <a href="health-tracking.php" class="btn btn-outline-primary">
                                    <i class="fas fa-heartbeat"></i> Track Health
                                </a>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Motivational Quote -->
                    <div class="card mt-3" style="background: var(--gradient-primary); color: white;">
                        <div class="card-body text-center">
                            <i class="fas fa-quote-left fa-2x mb-3 opacity-75"></i>
                            <p class="mb-3" style="font-size: 1.1rem; font-style: italic;">
                                "The only bad workout is the one that didn't happen."
                            </p>
                            <small class="opacity-75">- Keep pushing forward!</small>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<?php require_once '../includes/footer.php'; ?>