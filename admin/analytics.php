<?php
session_start();
require_once '../config/config.php';

if(!isset($_SESSION['admin_id'])) {
    header("Location: login.php");
    exit;
}

$pageTitle = "Analytics";

$db = new Database();
$conn = $db->getConnection();

// Get user growth (last 30 days)
$stmt = $conn->prepare("SELECT DATE(created_at) as date, COUNT(*) as count 
                        FROM users 
                        WHERE created_at >= DATE_SUB(CURRENT_DATE(), INTERVAL 30 DAY) 
                        GROUP BY DATE(created_at) 
                        ORDER BY date ASC");
$stmt->execute();
$user_growth = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
$stmt->close();

// BMI category distribution
$stmt = $conn->prepare("SELECT bmi_category, COUNT(*) as count 
                        FROM (SELECT user_id, bmi_category, 
                              ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY recorded_at DESC) as rn 
                              FROM bmi_records) as latest_bmi 
                        WHERE rn = 1 
                        GROUP BY bmi_category");
$stmt->execute();
$bmi_distribution = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
$stmt->close();

// Most popular exercises
$stmt = $conn->prepare("SELECT e.exercise_name, COUNT(wt.workout_id) as usage_count 
                        FROM workout_tracker wt 
                        JOIN exercises e ON wt.exercise_id = e.exercise_id 
                        GROUP BY e.exercise_id 
                        ORDER BY usage_count DESC 
                        LIMIT 5");
$stmt->execute();
$popular_exercises = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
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
            <h2 class="mb-4"><i class="fas fa-chart-bar"></i> Analytics & Reports</h2>
            
            <div class="row g-3 mb-4">
                <div class="col-md-6">
                    <div class="card">
                        <div class="card-header">
                            <h5 class="mb-0">User Growth (Last 30 Days)</h5>
                        </div>
                        <div class="card-body">
                            <canvas id="userGrowthChart" height="100"></canvas>
                        </div>
                    </div>
                </div>
                
                <div class="col-md-6">
                    <div class="card">
                        <div class="card-header">
                            <h5 class="mb-0">BMI Category Distribution</h5>
                        </div>
                        <div class="card-body">
                            <canvas id="bmiDistributionChart" height="100"></canvas>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="card">
                <div class="card-header">
                    <h5 class="mb-0">Most Popular Exercises</h5>
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table">
                            <thead>
                                <tr>
                                    <th>Exercise Name</th>
                                    <th>Usage Count</th>
                                </tr>
                            </thead>
                            <tbody>
                                <?php foreach($popular_exercises as $exercise): ?>
                                    <tr>
                                        <td><?php echo htmlspecialchars($exercise['exercise_name']); ?></td>
                                        <td><strong><?php echo $exercise['usage_count']; ?></strong></td>
                                    </tr>
                                <?php endforeach; ?>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
// User Growth Chart
const ctxGrowth = document.getElementById('userGrowthChart').getContext('2d');
new Chart(ctxGrowth, {
    type: 'line',
    data: {
        labels: <?php echo json_encode(array_column($user_growth, 'date')); ?>,
        datasets: [{
            label: 'New Users',
            data: <?php echo json_encode(array_column($user_growth, 'count')); ?>,
            borderColor: '#7c3aed',
            backgroundColor: 'rgba(124, 58, 237, 0.1)',
            borderWidth: 3,
            fill: true
        }]
    }
});

// BMI Distribution Chart
const ctxBMI = document.getElementById('bmiDistributionChart').getContext('2d');
new Chart(ctxBMI, {
    type: 'pie',
    data: {
        labels: <?php echo json_encode(array_map('ucfirst', array_column($bmi_distribution, 'bmi_category'))); ?>,
        datasets: [{
            data: <?php echo json_encode(array_column($bmi_distribution, 'count')); ?>,
            backgroundColor: ['#667eea', '#11998e', '#f5576c', '#fa709a']
        }]
    }
});
</script>

<?php require_once '../includes/footer.php'; ?>