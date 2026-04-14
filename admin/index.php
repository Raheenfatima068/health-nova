<?php
session_start();
require_once '../config/config.php';

// Check if admin is logged in
if(!isset($_SESSION['admin_id'])) {
    header("Location: login.php");
    exit;
}

$pageTitle = "Admin Dashboard";
$admin_id = $_SESSION['admin_id'];

$db = new Database();
$conn = $db->getConnection();

// Get statistics
// Total users
$stmt = $conn->prepare("SELECT COUNT(*) as total FROM users WHERE is_active = 1");
$stmt->execute();
$total_users = $stmt->get_result()->fetch_assoc()['total'];
$stmt->close();

// New users this month
$stmt = $conn->prepare("SELECT COUNT(*) as total FROM users WHERE MONTH(created_at) = MONTH(CURRENT_DATE()) AND YEAR(created_at) = YEAR(CURRENT_DATE())");
$stmt->execute();
$new_users_month = $stmt->get_result()->fetch_assoc()['total'];
$stmt->close();

// Total BMI records
$stmt = $conn->prepare("SELECT COUNT(*) as total FROM bmi_records");
$stmt->execute();
$total_bmi_records = $stmt->get_result()->fetch_assoc()['total'];
$stmt->close();

// Total workouts
$stmt = $conn->prepare("SELECT COUNT(*) as total FROM workout_tracker");
$stmt->execute();
$total_workouts = $stmt->get_result()->fetch_assoc()['total'];
$stmt->close();

// Total diet plans
$stmt = $conn->prepare("SELECT COUNT(*) as total FROM diet_plans WHERE is_active = 1");
$stmt->execute();
$total_diet_plans = $stmt->get_result()->fetch_assoc()['total'];
$stmt->close();

// Total exercises
$stmt = $conn->prepare("SELECT COUNT(*) as total FROM exercises WHERE is_active = 1");
$stmt->execute();
$total_exercises = $stmt->get_result()->fetch_assoc()['total'];
$stmt->close();

// Active goals
$stmt = $conn->prepare("SELECT COUNT(*) as total FROM goals WHERE is_active = 1");
$stmt->execute();
$active_goals = $stmt->get_result()->fetch_assoc()['total'];
$stmt->close();

// Total achievements awarded
$stmt = $conn->prepare("SELECT COUNT(*) as total FROM user_achievements");
$stmt->execute();
$total_achievements = $stmt->get_result()->fetch_assoc()['total'];
$stmt->close();

// Recent users
$stmt = $conn->prepare("SELECT * FROM users ORDER BY created_at DESC LIMIT 5");
$stmt->execute();
$recent_users = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
$stmt->close();

// Recent activity
$stmt = $conn->prepare("SELECT al.*, u.full_name as user_name, a.username as admin_name 
                        FROM activity_log al 
                        LEFT JOIN users u ON al.user_id = u.user_id 
                        LEFT JOIN admin a ON al.admin_id = a.admin_id 
                        ORDER BY al.created_at DESC LIMIT 10");
$stmt->execute();
$recent_activity = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
$stmt->close();

// User registration trend (last 7 days)
$stmt = $conn->prepare("SELECT DATE(created_at) as date, COUNT(*) as count 
                        FROM users 
                        WHERE created_at >= DATE_SUB(CURRENT_DATE(), INTERVAL 7 DAY) 
                        GROUP BY DATE(created_at) 
                        ORDER BY date ASC");
$stmt->execute();
$registration_trend = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
$stmt->close();

$db->closeConnection();

$additionalCSS = '<link rel="stylesheet" href="' . SITE_URL . 'assets/css/dashboard.css">';
$additionalJS = '<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>';

require_once '../includes/header.php';
?>

<div class="container-fluid py-4">
    <div class="row">
        <div class="col-lg-3 col-md-4">
            <?php include 'sidebar.php'; ?>
        </div>
        
        <div class="col-lg-9 col-md-8">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h2><i class="fas fa-dashboard"></i> Admin Dashboard</h2>
                    <p class="text-muted mb-0">Welcome back, <?php echo htmlspecialchars($_SESSION['admin_name']); ?>!</p>
                </div>
                <div>
                    <span class="text-muted">
                        <i class="fas fa-clock"></i> <?php echo date('F d, Y - h:i A'); ?>
                    </span>
                </div>
            </div>
            
            <!-- Statistics Cards -->
            <div class="row g-3 mb-4">
                <div class="col-lg-3 col-md-6">
                    <div class="stat-card purple">
                        <div class="stat-icon">
                            <i class="fas fa-users"></i>
                        </div>
                        <div class="stat-value"><?php echo number_format($total_users); ?></div>
                        <div class="stat-label">Total Users</div>
                        <small class="text-muted d-block mt-2">+<?php echo $new_users_month; ?> this month</small>
                    </div>
                </div>
                
                <div class="col-lg-3 col-md-6">
                    <div class="stat-card green">
                        <div class="stat-icon">
                            <i class="fas fa-calculator"></i>
                        </div>
                        <div class="stat-value"><?php echo number_format($total_bmi_records); ?></div>
                        <div class="stat-label">BMI Records</div>
                        <small class="text-muted d-block mt-2">All time</small>
                    </div>
                </div>
                
                <div class="col-lg-3 col-md-6">
                    <div class="stat-card orange">
                        <div class="stat-icon">
                            <i class="fas fa-dumbbell"></i>
                        </div>
                        <div class="stat-value"><?php echo number_format($total_workouts); ?></div>
                        <div class="stat-label">Workouts Logged</div>
                        <small class="text-muted d-block mt-2">All time</small>
                    </div>
                </div>
                
                <div class="col-lg-3 col-md-6">
                    <div class="stat-card blue">
                        <div class="stat-icon">
                            <i class="fas fa-trophy"></i>
                        </div>
                        <div class="stat-value"><?php echo number_format($total_achievements); ?></div>
                        <div class="stat-label">Achievements</div>
                        <small class="text-muted d-block mt-2">Awarded</small>
                    </div>
                </div>
            </div>
            
            <!-- Secondary Stats -->
            <div class="row g-3 mb-4">
                <div class="col-md-4">
                    <div class="card">
                        <div class="card-body text-center">
                            <i class="fas fa-utensils fa-2x text-primary mb-2"></i>
                            <h3 class="mb-0"><?php echo $total_diet_plans; ?></h3>
                            <p class="text-muted mb-0">Diet Plans</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card">
                        <div class="card-body text-center">
                            <i class="fas fa-running fa-2x text-success mb-2"></i>
                            <h3 class="mb-0"><?php echo $total_exercises; ?></h3>
                            <p class="text-muted mb-0">Exercises</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card">
                        <div class="card-body text-center">
                            <i class="fas fa-bullseye fa-2x text-warning mb-2"></i>
                            <h3 class="mb-0"><?php echo $active_goals; ?></h3>
                            <p class="text-muted mb-0">Active Goals</p>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- Charts Row -->
            <div class="row g-3 mb-4">
                <div class="col-md-8">
                    <div class="card">
                        <div class="card-header">
                            <h5 class="mb-0"><i class="fas fa-chart-line"></i> User Registration Trend (Last 7 Days)</h5>
                        </div>
                        <div class="card-body">
                            <canvas id="registrationChart" height="80"></canvas>
                        </div>
                    </div>
                </div>
                
                <div class="col-md-4">
                    <div class="card h-100">
                        <div class="card-header">
                            <h5 class="mb-0"><i class="fas fa-info-circle"></i> Quick Stats</h5>
                        </div>
                        <div class="card-body">
                            <div class="mb-3">
                                <div class="d-flex justify-content-between mb-1">
                                    <span>Active Users</span>
                                    <strong><?php echo $total_users; ?></strong>
                                </div>
                                <div class="progress">
                                    <div class="progress-bar bg-success" style="width: 100%"></div>
                                </div>
                            </div>
                            
                            <div class="mb-3">
                                <div class="d-flex justify-content-between mb-1">
                                    <span>Diet Plans</span>
                                    <strong><?php echo $total_diet_plans; ?></strong>
                                </div>
                                <div class="progress">
                                    <div class="progress-bar bg-primary" style="width: <?php echo min(100, ($total_diet_plans / 20) * 100); ?>%"></div>
                                </div>
                            </div>
                            
                            <div class="mb-3">
                                <div class="d-flex justify-content-between mb-1">
                                    <span>Exercises</span>
                                    <strong><?php echo $total_exercises; ?></strong>
                                </div>
                                <div class="progress">
                                    <div class="progress-bar bg-warning" style="width: <?php echo min(100, ($total_exercises / 50) * 100); ?>%"></div>
                                </div>
                            </div>
                            
                            <div>
                                <div class="d-flex justify-content-between mb-1">
                                    <span>Achievements</span>
                                    <strong><?php echo $total_achievements; ?></strong>
                                </div>
                                <div class="progress">
                                    <div class="progress-bar bg-info" style="width: <?php echo min(100, ($total_achievements / 100) * 100); ?>%"></div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- Recent Users and Activity -->
            <div class="row g-3">
                <div class="col-md-6">
                    <div class="card">
                        <div class="card-header">
                            <h5 class="mb-0"><i class="fas fa-user-plus"></i> Recent Users</h5>
                        </div>
                        <div class="card-body">
                            <div class="table-responsive">
                                <table class="table table-hover">
                                    <thead>
                                        <tr>
                                            <th>Name</th>
                                            <th>Email</th>
                                            <th>Joined</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <?php foreach($recent_users as $user): ?>
                                            <tr>
                                                <td><?php echo htmlspecialchars($user['full_name']); ?></td>
                                                <td><?php echo htmlspecialchars($user['email']); ?></td>
                                                <td><?php echo date('M d, Y', strtotime($user['created_at'])); ?></td>
                                            </tr>
                                        <?php endforeach; ?>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="col-md-6">
                    <div class="card">
                        <div class="card-header">
                            <h5 class="mb-0"><i class="fas fa-history"></i> Recent Activity</h5>
                        </div>
                        <div class="card-body" style="max-height: 400px; overflow-y: auto;">
                            <?php foreach($recent_activity as $activity): ?>
                                <div class="d-flex mb-3 pb-3 border-bottom">
                                    <div class="flex-shrink-0">
                                        <i class="fas fa-circle fa-xs text-primary mt-2"></i>
                                    </div>
                                    <div class="flex-grow-1 ms-3">
                                        <div>
                                            <strong><?php echo $activity['user_name'] ?? $activity['admin_name'] ?? 'System'; ?></strong>
                                        </div>
                                        <div class="text-muted small">
                                            <?php echo htmlspecialchars($activity['action']); ?>
                                        </div>
                                        <div class="text-muted small">
                                            <i class="fas fa-clock"></i> 
                                            <?php echo date('M d, Y - h:i A', strtotime($activity['created_at'])); ?>
                                        </div>
                                    </div>
                                </div>
                            <?php endforeach; ?>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
// Registration Trend Chart
const ctx = document.getElementById('registrationChart').getContext('2d');
const registrationChart = new Chart(ctx, {
    type: 'line',
    data: {
        labels: <?php echo json_encode(array_column($registration_trend, 'date')); ?>,
        datasets: [{
            label: 'New Users',
            data: <?php echo json_encode(array_column($registration_trend, 'count')); ?>,
            borderColor: '#7c3aed',
            backgroundColor: 'rgba(124, 58, 237, 0.1)',
            borderWidth: 3,
            tension: 0.4,
            fill: true,
            pointBackgroundColor: '#7c3aed',
            pointBorderColor: '#fff',
            pointBorderWidth: 2,
            pointRadius: 5,
            pointHoverRadius: 7
        }]
    },
    options: {
        responsive: true,
        maintainAspectRatio: true,
        plugins: {
            legend: {
                display: false
            }
        },
        scales: {
            y: {
                beginAtZero: true,
                ticks: {
                    stepSize: 1
                }
            }
        }
    }
});
</script>

<?php require_once '../includes/footer.php'; ?>