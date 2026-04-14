<?php
require_once '../config/config.php';

if(!isLoggedIn()) {
    redirect('auth/login.php');
}

$pageTitle = "Health Tracking";
$user_id = $_SESSION['user_id'];
$errors = [];

$db = new Database();
$conn = $db->getConnection();

// Get user goals
$stmt = $conn->prepare("SELECT water_goal, step_goal, sleep_goal FROM user_profiles WHERE user_id = ?");
$stmt->bind_param("i", $user_id);
$stmt->execute();
$goals = $stmt->get_result()->fetch_assoc();
$stmt->close();

// Get today's tracking data
$today = date('Y-m-d');
$stmt = $conn->prepare("SELECT * FROM health_tracking WHERE user_id = ? AND tracking_date = ?");
$stmt->bind_param("is", $user_id, $today);
$stmt->execute();
$today_data = $stmt->get_result()->fetch_assoc();
$stmt->close();

// Handle form submission
if($_SERVER['REQUEST_METHOD'] == 'POST') {
    $tracking_date = $today;
    $weight = floatval($_POST['weight'] ?? 0);
    $water_intake = intval($_POST['water_intake'] ?? 0);
    $steps_count = intval($_POST['steps_count'] ?? 0);
    $sleep_hours = floatval($_POST['sleep_hours'] ?? 0);
    $sleep_quality = intval($_POST['sleep_quality'] ?? 0);
    $notes = sanitize($_POST['notes'] ?? '');
    
    if($today_data) {
        // Update existing record
        $stmt = $conn->prepare("UPDATE health_tracking SET weight = ?, water_intake = ?, steps_count = ?, sleep_hours = ?, sleep_quality = ?, notes = ? WHERE user_id = ? AND tracking_date = ?");
        $stmt->bind_param("ddiiisis", $weight, $water_intake, $steps_count, $sleep_hours, $sleep_quality, $notes, $user_id, $tracking_date);
    } else {
        // Insert new record
        $stmt = $conn->prepare("INSERT INTO health_tracking (user_id, tracking_date, weight, water_intake, steps_count, sleep_hours, sleep_quality, notes) VALUES (?, ?, ?, ?, ?, ?, ?, ?)");
        $stmt->bind_param("isddiiis", $user_id, $tracking_date, $weight, $water_intake, $steps_count, $sleep_hours, $sleep_quality, $notes);
    }
    
    if($stmt->execute()) {
        setMessage('success', 'Health data tracked successfully!');
        header("Location: health-tracking.php");
        exit;
    } else {
        $errors[] = "Failed to save health data.";
    }
    $stmt->close();
}

// Get last 7 days data
$stmt = $conn->prepare("SELECT * FROM health_tracking WHERE user_id = ? ORDER BY tracking_date DESC LIMIT 7");
$stmt->bind_param("i", $user_id);
$stmt->execute();
$recent_data = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
$stmt->close();

$db->closeConnection();

$additionalCSS = '<link rel="stylesheet" href="' . SITE_URL . 'assets/css/dashboard.css">';
require_once '../includes/header.php';
require_once '../includes/navbar.php';
?>

<div class="container py-4">
    <div class="row">
        <div class="col-md-3">
            <?php include 'sidebar.php'; ?>
        </div>
        
        <div class="col-md-9">
            <h2 class="mb-4"><i class="fas fa-heartbeat"></i> Health Tracking</h2>
            
            <?php if(!empty($errors)): ?>
                <div class="alert alert-danger">
                    <ul class="mb-0">
                        <?php foreach($errors as $error): ?>
                            <li><?php echo htmlspecialchars($error); ?></li>
                        <?php endforeach; ?>
                    </ul>
                </div>
            <?php endif; ?>
            
            <?php displayMessage(); ?>
            
            <!-- Today's Tracking Form -->
            <div class="card mb-4">
                <div class="card-header">
                    <h5 class="mb-0"><i class="fas fa-plus-circle"></i> Track Today's Health Data</h5>
                </div>
                <div class="card-body">
                    <form method="POST">
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">
                                    <i class="fas fa-weight"></i> Weight (kg)
                                </label>
                                <input type="number" 
                                       class="form-control" 
                                       name="weight" 
                                       step="0.1" 
                                       value="<?php echo $today_data['weight'] ?? ''; ?>"
                                       placeholder="Enter your weight">
                            </div>
                            
                            <div class="col-md-6 mb-3">
                                <label class="form-label">
                                    <i class="fas fa-tint"></i> Water Intake (cups)
                                    <small class="text-muted">Goal: <?php echo $goals['water_goal']; ?> cups</small>
                                </label>
                                <input type="number" 
                                       class="form-control" 
                                       name="water_intake" 
                                       value="<?php echo $today_data['water_intake'] ?? 0; ?>"
                                       min="0" 
                                       max="30">
                            </div>
                            
                            <div class="col-md-6 mb-3">
                                <label class="form-label">
                                    <i class="fas fa-walking"></i> Steps Count
                                    <small class="text-muted">Goal: <?php echo number_format($goals['step_goal']); ?> steps</small>
                                </label>
                                <input type="number" 
                                       class="form-control" 
                                       name="steps_count" 
                                       value="<?php echo $today_data['steps_count'] ?? 0; ?>"
                                       min="0">
                            </div>
                            
                            <div class="col-md-6 mb-3">
                                <label class="form-label">
                                    <i class="fas fa-moon"></i> Sleep Hours
                                    <small class="text-muted">Goal: <?php echo $goals['sleep_goal']; ?> hours</small>
                                </label>
                                <input type="number" 
                                       class="form-control" 
                                       name="sleep_hours" 
                                       step="0.5" 
                                       value="<?php echo $today_data['sleep_hours'] ?? ''; ?>"
                                       min="0" 
                                       max="24"
                                       placeholder="Hours of sleep">
                            </div>
                            
                            <div class="col-md-6 mb-3">
                                <label class="form-label">
                                    <i class="fas fa-star"></i> Sleep Quality (1-5)
                                </label>
                                <select class="form-control" name="sleep_quality">
                                    <option value="0">Not tracked</option>
                                    <option value="1" <?php echo ($today_data['sleep_quality'] ?? 0) == 1 ? 'selected' : ''; ?>>1 - Poor</option>
                                    <option value="2" <?php echo ($today_data['sleep_quality'] ?? 0) == 2 ? 'selected' : ''; ?>>2 - Fair</option>
                                    <option value="3" <?php echo ($today_data['sleep_quality'] ?? 0) == 3 ? 'selected' : ''; ?>>3 - Good</option>
                                    <option value="4" <?php echo ($today_data['sleep_quality'] ?? 0) == 4 ? 'selected' : ''; ?>>4 - Very Good</option>
                                    <option value="5" <?php echo ($today_data['sleep_quality'] ?? 0) == 5 ? 'selected' : ''; ?>>5 - Excellent</option>
                                </select>
                            </div>
                            
                            <div class="col-md-12 mb-3">
                                <label class="form-label">
                                    <i class="fas fa-sticky-note"></i> Notes (Optional)
                                </label>
                                <textarea class="form-control" 
                                          name="notes" 
                                          rows="3" 
                                          placeholder="Any additional notes about your day..."><?php echo $today_data['notes'] ?? ''; ?></textarea>
                            </div>
                        </div>
                        
                        <button type="submit" class="btn btn-primary btn-lg">
                            <i class="fas fa-save"></i> Save Today's Data
                        </button>
                    </form>
                </div>
            </div>
            
            <!-- Recent History -->
            <?php if(count($recent_data) > 0): ?>
                <div class="card">
                    <div class="card-header">
                        <h5 class="mb-0"><i class="fas fa-history"></i> Recent History (Last 7 Days)</h5>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table table-striped">
                                <thead>
                                    <tr>
                                        <th>Date</th>
                                        <th>Weight (kg)</th>
                                        <th>Water (cups)</th>
                                        <th>Steps</th>
                                        <th>Sleep (hrs)</th>
                                        <th>Sleep Quality</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <?php foreach($recent_data as $data): ?>
                                        <tr>
                                            <td><?php echo date('M d, Y', strtotime($data['tracking_date'])); ?></td>
                                            <td><?php echo $data['weight'] ? number_format($data['weight'], 1) : '-'; ?></td>
                                            <td>
                                                <?php echo $data['water_intake']; ?> / <?php echo $goals['water_goal']; ?>
                                                <small class="text-muted">
                                                    (<?php echo round(($data['water_intake'] / $goals['water_goal']) * 100); ?>%)
                                                </small>
                                            </td>
                                            <td><?php echo number_format($data['steps_count']); ?></td>
                                            <td><?php echo $data['sleep_hours'] ?: '-'; ?></td>
                                            <td>
                                                <?php 
                                                if($data['sleep_quality']) {
                                                    for($i = 0; $i < 5; $i++) {
                                                        echo $i < $data['sleep_quality'] ? '<i class="fas fa-star text-warning"></i>' : '<i class="far fa-star text-muted"></i>';
                                                    }
                                                } else {
                                                    echo '-';
                                                }
                                                ?>
                                            </td>
                                        </tr>
                                    <?php endforeach; ?>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            <?php endif; ?>
        </div>
    </div>
</div>

<?php require_once '../includes/footer.php'; ?>