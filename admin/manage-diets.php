<?php
session_start();
require_once '../config/config.php';

if(!isset($_SESSION['admin_id'])) {
    header("Location: login.php");
    exit;
}

$pageTitle = "Manage Diet Plans";
$admin_id = $_SESSION['admin_id'];
$errors = [];

$db = new Database();
$conn = $db->getConnection();

// Handle diet plan creation
if($_SERVER['REQUEST_METHOD'] == 'POST' && isset($_POST['create_diet'])) {
    $plan_name = sanitize($_POST['plan_name']);
    $description = sanitize($_POST['description']);
    $bmi_category = sanitize($_POST['bmi_category']);
    $goal_type = sanitize($_POST['goal_type']);
    $dietary_type = sanitize($_POST['dietary_type']);
    $calories_min = intval($_POST['calories_min']);
    $calories_max = intval($_POST['calories_max']);
    $protein_grams = intval($_POST['protein_grams']);
    $carbs_grams = intval($_POST['carbs_grams']);
    $fats_grams = intval($_POST['fats_grams']);
    
    if(empty($plan_name)) {
        $errors[] = "Plan name is required.";
    }
    
    if($calories_min >= $calories_max) {
        $errors[] = "Maximum calories must be greater than minimum.";
    }
    
    if(empty($errors)) {
        $stmt = $conn->prepare("INSERT INTO diet_plans (plan_name, description, bmi_category, goal_type, dietary_type, calories_min, calories_max, protein_grams, carbs_grams, fats_grams, created_by) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)");
        $stmt->bind_param("sssssiiiii", $plan_name, $description, $bmi_category, $goal_type, $dietary_type, $calories_min, $calories_max, $protein_grams, $carbs_grams, $fats_grams, $admin_id);
        
        if($stmt->execute()) {
            $diet_id = $conn->insert_id;
            
            // Log activity
            $ip_address = $_SERVER['REMOTE_ADDR'];
            $user_agent = $_SERVER['HTTP_USER_AGENT'];
            $stmt2 = $conn->prepare("INSERT INTO activity_log (admin_id, action, table_affected, record_id, ip_address, user_agent) VALUES (?, 'Diet Plan Created', 'diet_plans', ?, ?, ?)");
            $stmt2->bind_param("iiss", $admin_id, $diet_id, $ip_address, $user_agent);
            $stmt2->execute();
            $stmt2->close();
            
            setMessage('success', 'Diet plan created successfully!');
            header("Location: manage-diets.php");
            exit;
        } else {
            $errors[] = "Failed to create diet plan.";
        }
        $stmt->close();
    }
}

// Handle diet plan deletion
if(isset($_GET['delete']) && isset($_GET['diet_id'])) {
    $diet_id = intval($_GET['diet_id']);
    
    $stmt = $conn->prepare("UPDATE diet_plans SET is_active = 0 WHERE diet_id = ?");
    $stmt->bind_param("i", $diet_id);
    
    if($stmt->execute()) {
        setMessage('success', 'Diet plan deactivated successfully.');
    }
    $stmt->close();
    header("Location: manage-diets.php");
    exit;
}

// Handle diet plan activation
if(isset($_GET['activate']) && isset($_GET['diet_id'])) {
    $diet_id = intval($_GET['diet_id']);
    
    $stmt = $conn->prepare("UPDATE diet_plans SET is_active = 1 WHERE diet_id = ?");
    $stmt->bind_param("i", $diet_id);
    
    if($stmt->execute()) {
        setMessage('success', 'Diet plan activated successfully.');
    }
    $stmt->close();
    header("Location: manage-diets.php");
    exit;
}

// Get all diet plans
$stmt = $conn->prepare("SELECT d.*, 
                        (SELECT COUNT(*) FROM meal_plans WHERE diet_id = d.diet_id) as meal_count
                        FROM diet_plans d 
                        ORDER BY d.created_at DESC");
$stmt->execute();
$diet_plans = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
$stmt->close();

$db->closeConnection();

$additionalCSS = '<link rel="stylesheet" href="' . SITE_URL . 'assets/css/dashboard.css">';
require_once '../includes/header.php';
?>

<div class="container-fluid py-4">
    <div class="row">
        <div class="col-lg-3 col-md-4">
            <?php include 'sidebar.php'; ?>
        </div>
        
        <div class="col-lg-9 col-md-8">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2><i class="fas fa-utensils"></i> Manage Diet Plans</h2>
                <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#createDietModal">
                    <i class="fas fa-plus"></i> Create Diet Plan
                </button>
            </div>
            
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
            
            <!-- Diet Plans Table -->
            <div class="card">
                <div class="card-header">
                    <h5 class="mb-0">All Diet Plans (<?php echo count($diet_plans); ?>)</h5>
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-striped">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Plan Name</th>
                                    <th>Category</th>
                                    <th>Goal</th>
                                    <th>Dietary Type</th>
                                    <th>Calories</th>
                                    <th>Meals</th>
                                    <th>Status</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <?php foreach($diet_plans as $plan): ?>
                                    <tr>
                                        <td><?php echo $plan['diet_id']; ?></td>
                                        <td><strong><?php echo htmlspecialchars($plan['plan_name']); ?></strong></td>
                                        <td>
                                            <span class="badge bg-info">
                                                <?php echo ucfirst($plan['bmi_category'] ?? 'All'); ?>
                                            </span>
                                        </td>
                                        <td>
                                            <span class="badge bg-success">
                                                <?php echo ucwords(str_replace('_', ' ', $plan['goal_type'] ?? 'All')); ?>
                                            </span>
                                        </td>
                                        <td>
                                            <span class="badge bg-warning">
                                                <?php echo ucwords(str_replace('_', ' ', $plan['dietary_type'] ?? 'All')); ?>
                                            </span>
                                        </td>
                                        <td><?php echo $plan['calories_min']; ?> - <?php echo $plan['calories_max']; ?></td>
                                        <td><?php echo $plan['meal_count']; ?> meals</td>
                                        <td>
                                            <?php if($plan['is_active']): ?>
                                                <span class="badge bg-success">Active</span>
                                            <?php else: ?>
                                                <span class="badge bg-danger">Inactive</span>
                                            <?php endif; ?>
                                        </td>
                                        <td>
                                            <div class="btn-group btn-group-sm">
                                                <button class="btn btn-info" 
                                                        data-bs-toggle="modal" 
                                                        data-bs-target="#viewDietModal<?php echo $plan['diet_id']; ?>">
                                                    <i class="fas fa-eye"></i>
                                                </button>
                                                
                                                <?php if($plan['is_active']): ?>
                                                    <a href="?delete=1&diet_id=<?php echo $plan['diet_id']; ?>" 
                                                       class="btn btn-danger"
                                                       onclick="return confirm('Deactivate this diet plan?')">
                                                        <i class="fas fa-ban"></i>
                                                    </a>
                                                <?php else: ?>
                                                    <a href="?activate=1&diet_id=<?php echo $plan['diet_id']; ?>" 
                                                       class="btn btn-success">
                                                        <i class="fas fa-check"></i>
                                                    </a>
                                                <?php endif; ?>
                                            </div>
                                        </td>
                                    </tr>
                                    
                                    <!-- View Diet Modal -->
                                    <div class="modal fade" id="viewDietModal<?php echo $plan['diet_id']; ?>" tabindex="-1">
                                        <div class="modal-dialog modal-lg">
                                            <div class="modal-content">
                                                <div class="modal-header">
                                                    <h5 class="modal-title"><?php echo htmlspecialchars($plan['plan_name']); ?></h5>
                                                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                                </div>
                                                <div class="modal-body">
                                                    <p><strong>Description:</strong> <?php echo htmlspecialchars($plan['description']); ?></p>
                                                    
                                                    <div class="row">
                                                        <div class="col-md-6">
                                                            <p><strong>BMI Category:</strong> <?php echo ucfirst($plan['bmi_category'] ?? 'All'); ?></p>
                                                            <p><strong>Goal Type:</strong> <?php echo ucwords(str_replace('_', ' ', $plan['goal_type'] ?? 'All')); ?></p>
                                                            <p><strong>Dietary Type:</strong> <?php echo ucwords(str_replace('_', ' ', $plan['dietary_type'] ?? 'All')); ?></p>
                                                        </div>
                                                        <div class="col-md-6">
                                                            <p><strong>Calories:</strong> <?php echo $plan['calories_min']; ?> - <?php echo $plan['calories_max']; ?></p>
                                                            <p><strong>Protein:</strong> <?php echo $plan['protein_grams']; ?>g</p>
                                                            <p><strong>Carbs:</strong> <?php echo $plan['carbs_grams']; ?>g</p>
                                                            <p><strong>Fats:</strong> <?php echo $plan['fats_grams']; ?>g</p>
                                                        </div>
                                                    </div>
                                                    
                                                    <hr>
                                                    
                                                    <p><strong>Total Meals:</strong> <?php echo $plan['meal_count']; ?></p>
                                                    <p><strong>Created:</strong> <?php echo date('M d, Y', strtotime($plan['created_at'])); ?></p>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                <?php endforeach; ?>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Create Diet Plan Modal -->
<div class="modal fade" id="createDietModal" tabindex="-1">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title"><i class="fas fa-plus"></i> Create New Diet Plan</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form method="POST">
                <div class="modal-body">
                    <div class="row">
                        <div class="col-md-12 mb-3">
                            <label class="form-label">Plan Name *</label>
                            <input type="text" class="form-control" name="plan_name" required>
                        </div>
                        
                        <div class="col-md-12 mb-3">
                            <label class="form-label">Description</label>
                            <textarea class="form-control" name="description" rows="3"></textarea>
                        </div>
                        
                        <div class="col-md-4 mb-3">
                            <label class="form-label">BMI Category</label>
                            <select class="form-control" name="bmi_category">
                                <option value="">All</option>
                                <option value="underweight">Underweight</option>
                                <option value="normal">Normal</option>
                                <option value="overweight">Overweight</option>
                                <option value="obese">Obese</option>
                            </select>
                        </div>
                        
                        <div class="col-md-4 mb-3">
                            <label class="form-label">Goal Type</label>
                            <select class="form-control" name="goal_type">
                                <option value="">All</option>
                                <option value="lose_weight">Lose Weight</option>
                                <option value="gain_weight">Gain Weight</option>
                                <option value="maintain">Maintain</option>
                                <option value="build_muscle">Build Muscle</option>
                            </select>
                        </div>
                        
                        <div class="col-md-4 mb-3">
                            <label class="form-label">Dietary Type</label>
                            <select class="form-control" name="dietary_type">
                                <option value="">All</option>
                                <option value="non_vegetarian">Non-Vegetarian</option>
                                <option value="vegetarian">Vegetarian</option>
                                <option value="vegan">Vegan</option>
                                <option value="pescatarian">Pescatarian</option>
                            </select>
                        </div>
                        
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Minimum Calories *</label>
                            <input type="number" class="form-control" name="calories_min" required>
                        </div>
                        
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Maximum Calories *</label>
                            <input type="number" class="form-control" name="calories_max" required>
                        </div>
                        
                        <div class="col-md-4 mb-3">
                            <label class="form-label">Protein (grams) *</label>
                            <input type="number" class="form-control" name="protein_grams" required>
                        </div>
                        
                        <div class="col-md-4 mb-3">
                            <label class="form-label">Carbs (grams) *</label>
                            <input type="number" class="form-control" name="carbs_grams" required>
                        </div>
                        
                        <div class="col-md-4 mb-3">
                            <label class="form-label">Fats (grams) *</label>
                            <input type="number" class="form-control" name="fats_grams" required>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" name="create_diet" class="btn btn-primary">
                        <i class="fas fa-plus"></i> Create Diet Plan
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<?php require_once '../includes/footer.php'; ?>