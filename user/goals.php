<?php
require_once '../config/config.php';

if(!isLoggedIn()) {
    redirect('auth/login.php');
}

$pageTitle = "My Goals";
$user_id = $_SESSION['user_id'];
$errors = [];

$db = new Database();
$conn = $db->getConnection();

// Handle goal creation
if($_SERVER['REQUEST_METHOD'] == 'POST' && isset($_POST['create_goal'])) {
    $goal_type = sanitize($_POST['goal_type']);
    $goal_name = sanitize($_POST['goal_name']);
    $current_value = floatval($_POST['current_value']);
    $target_value = floatval($_POST['target_value']);
    $unit = sanitize($_POST['unit']);
    $target_date = sanitize($_POST['target_date']);
    
    // Validation
    if(empty($goal_name)) {
        $errors[] = "Goal name is required.";
    }
    
    if($target_value <= 0) {
        $errors[] = "Target value must be greater than 0.";
    }
    
    if(strtotime($target_date) <= time()) {
        $errors[] = "Target date must be in the future.";
    }
    
    // Check for safe weight loss/gain rate (0.5-1 kg per week)
    if($goal_type == 'weight_loss' || $goal_type == 'weight_gain') {
        $weeks = (strtotime($target_date) - time()) / (7 * 24 * 60 * 60);
        $weight_change = abs($current_value - $target_value);
        $weekly_change = $weight_change / $weeks;
        
        if($weekly_change > 1) {
            $errors[] = "For safe results, aim for 0.5-1 kg weight change per week.";
        }
    }
    
    if(empty($errors)) {
        $today = date('Y-m-d');
        $progress_percentage = 0;
        
        $stmt = $conn->prepare("INSERT INTO goals (user_id, goal_type, goal_name, current_value, target_value, unit, start_date, target_date, progress_percentage) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)");
        $stmt->bind_param("issddsssd", $user_id, $goal_type, $goal_name, $current_value, $target_value, $unit, $today, $target_date, $progress_percentage);
        
        if($stmt->execute()) {
            setMessage('success', 'Goal created successfully! 🎯');
            header("Location: goals.php");
            exit;
        } else {
            $errors[] = "Failed to create goal.";
        }
        $stmt->close();
    }
}

// Handle goal update
if($_SERVER['REQUEST_METHOD'] == 'POST' && isset($_POST['update_progress'])) {
    $goal_id = intval($_POST['goal_id']);
    $current_value = floatval($_POST['current_value']);
    
    // Get goal details
    $stmt = $conn->prepare("SELECT target_value, start_date FROM goals WHERE goal_id = ? AND user_id = ?");
    $stmt->bind_param("ii", $goal_id, $user_id);
    $stmt->execute();
    $goal = $stmt->get_result()->fetch_assoc();
    $stmt->close();
    
    if($goal) {
        // Calculate progress percentage
        $initial_value = floatval($_POST['initial_value']);
        $target_value = $goal['target_value'];
        
        $total_change_needed = abs($target_value - $initial_value);
        $change_achieved = abs($current_value - $initial_value);
        $progress_percentage = min(100, ($change_achieved / $total_change_needed) * 100);
        
        // Check if achieved
        $is_achieved = 0;
        $achieved_date = null;
        
        if($progress_percentage >= 100) {
            $is_achieved = 1;
            $achieved_date = date('Y-m-d');
        }
        
        $stmt = $conn->prepare("UPDATE goals SET current_value = ?, progress_percentage = ?, is_achieved = ?, achieved_date = ? WHERE goal_id = ?");
        $stmt->bind_param("ddisi", $current_value, $progress_percentage, $is_achieved, $achieved_date, $goal_id);
        
        if($stmt->execute()) {
            if($is_achieved) {
                setMessage('success', 'Congratulations! 🎉 You achieved your goal!');
            } else {
                setMessage('success', 'Progress updated successfully!');
            }
            header("Location: goals.php");
            exit;
        }
        $stmt->close();
    }
}

// Handle goal deletion
if(isset($_GET['delete_goal'])) {
    $goal_id = intval($_GET['delete_goal']);
    
    $stmt = $conn->prepare("UPDATE goals SET is_active = 0 WHERE goal_id = ? AND user_id = ?");
    $stmt->bind_param("ii", $goal_id, $user_id);
    
    if($stmt->execute()) {
        setMessage('success', 'Goal deleted successfully.');
        header("Location: goals.php");
        exit;
    }
    $stmt->close();
}

// Get active goals
$stmt = $conn->prepare("SELECT * FROM goals WHERE user_id = ? AND is_active = 1 ORDER BY target_date ASC");
$stmt->bind_param("i", $user_id);
$stmt->execute();
$active_goals = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
$stmt->close();

// Get achieved goals
$stmt = $conn->prepare("SELECT * FROM goals WHERE user_id = ? AND is_achieved = 1 ORDER BY achieved_date DESC LIMIT 5");
$stmt->bind_param("i", $user_id);
$stmt->execute();
$achieved_goals = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
$stmt->close();

// Get user's current weight for default
$stmt = $conn->prepare("SELECT weight FROM user_profiles WHERE user_id = ?");
$stmt->bind_param("i", $user_id);
$stmt->execute();
$profile = $stmt->get_result()->fetch_assoc();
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
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h2><i class="fas fa-bullseye"></i> My Goals</h2>
                <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#createGoalModal">
                    <i class="fas fa-plus"></i> Create New Goal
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
            
            <!-- Active Goals -->
            <div class="card mb-4">
                <div class="card-header">
                    <h5 class="mb-0"><i class="fas fa-target"></i> Active Goals</h5>
                </div>
                <div class="card-body">
                    <?php if(count($active_goals) > 0): ?>
                        <div class="row g-3">
                            <?php foreach($active_goals as $goal): 
                                $days_remaining = ceil((strtotime($goal['target_date']) - time()) / (60 * 60 * 24));
                                $is_behind = $days_remaining < 0;
                            ?>
                                <div class="col-md-6">
                                    <div class="card border-start border-primary border-4 h-100">
                                        <div class="card-body">
                                            <div class="d-flex justify-content-between align-items-start mb-3">
                                                <div>
                                                    <h5 class="mb-1"><?php echo htmlspecialchars($goal['goal_name']); ?></h5>
                                                    <span class="badge bg-<?php 
                                                        echo $goal['goal_type'] == 'weight_loss' ? 'warning' : 
                                                            ($goal['goal_type'] == 'weight_gain' ? 'success' : 'info'); 
                                                    ?>">
                                                        <?php echo ucwords(str_replace('_', ' ', $goal['goal_type'])); ?>
                                                    </span>
                                                </div>
                                                <div class="dropdown">
                                                    <button class="btn btn-sm btn-outline-secondary" data-bs-toggle="dropdown">
                                                        <i class="fas fa-ellipsis-v"></i>
                                                    </button>
                                                    <ul class="dropdown-menu">
                                                        <li>
                                                            <button class="dropdown-item" data-bs-toggle="modal" data-bs-target="#updateGoalModal<?php echo $goal['goal_id']; ?>">
                                                                <i class="fas fa-edit"></i> Update Progress
                                                            </button>
                                                        </li>
                                                        <li><hr class="dropdown-divider"></li>
                                                        <li>
                                                            <a class="dropdown-item text-danger" href="?delete_goal=<?php echo $goal['goal_id']; ?>" 
                                                               onclick="return confirm('Are you sure you want to delete this goal?')">
                                                                <i class="fas fa-trash"></i> Delete
                                                            </a>
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                            
                                            <div class="mb-3">
                                                <div class="d-flex justify-content-between mb-2">
                                                    <span>Progress</span>
                                                    <strong class="text-primary"><?php echo round($goal['progress_percentage'], 1); ?>%</strong>
                                                </div>
                                                <div class="progress" style="height: 25px;">
                                                    <div class="progress-bar" role="progressbar" 
                                                         style="width: <?php echo $goal['progress_percentage']; ?>%"
                                                         aria-valuenow="<?php echo $goal['progress_percentage']; ?>" 
                                                         aria-valuemin="0" 
                                                         aria-valuemax="100">
                                                        <?php echo round($goal['progress_percentage']); ?>%
                                                    </div>
                                                </div>
                                            </div>
                                            
                                            <div class="row text-center mb-3">
                                                <div class="col-4">
                                                    <small class="text-muted">Current</small>
                                                    <br><strong><?php echo $goal['current_value']; ?> <?php echo $goal['unit']; ?></strong>
                                                </div>
                                                <div class="col-4">
                                                    <small class="text-muted">Target</small>
                                                    <br><strong class="text-primary"><?php echo $goal['target_value']; ?> <?php echo $goal['unit']; ?></strong>
                                                </div>
                                                <div class="col-4">
                                                    <small class="text-muted">Remaining</small>
                                                    <br><strong><?php echo abs($goal['target_value'] - $goal['current_value']); ?> <?php echo $goal['unit']; ?></strong>
                                                </div>
                                            </div>
                                            
                                            <div class="alert alert-<?php echo $is_behind ? 'warning' : 'info'; ?> mb-0">
                                                <small>
                                                    <i class="fas fa-calendar-alt"></i> 
                                                    <strong>Target Date:</strong> <?php echo date('M d, Y', strtotime($goal['target_date'])); ?>
                                                    <br>
                                                    <i class="fas fa-clock"></i> 
                                                    <?php if($is_behind): ?>
                                                        <span class="text-danger">
                                                            <strong><?php echo abs($days_remaining); ?> days overdue</strong>
                                                        </span>
                                                    <?php else: ?>
                                                        <?php echo $days_remaining; ?> days remaining
                                                    <?php endif; ?>
                                                </small>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                
                                <!-- Update Progress Modal -->
                                <div class="modal fade" id="updateGoalModal<?php echo $goal['goal_id']; ?>" tabindex="-1">
                                    <div class="modal-dialog">
                                        <div class="modal-content">
                                            <div class="modal-header">
                                                <h5 class="modal-title">Update: <?php echo htmlspecialchars($goal['goal_name']); ?></h5>
                                                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                            </div>
                                            <form method="POST">
                                                <div class="modal-body">
                                                    <input type="hidden" name="goal_id" value="<?php echo $goal['goal_id']; ?>">
                                                    <input type="hidden" name="initial_value" value="<?php echo $goal['current_value']; ?>">
                                                    
                                                    <div class="mb-3">
                                                        <label class="form-label">Current Value (<?php echo $goal['unit']; ?>)</label>
                                                        <input type="number" 
                                                               class="form-control form-control-lg" 
                                                               name="current_value" 
                                                               step="0.1" 
                                                               value="<?php echo $goal['current_value']; ?>" 
                                                               required>
                                                    </div>
                                                    
                                                    <div class="alert alert-info">
                                                        <strong>Target:</strong> <?php echo $goal['target_value']; ?> <?php echo $goal['unit']; ?>
                                                    </div>
                                                </div>
                                                <div class="modal-footer">
                                                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                                                    <button type="submit" name="update_progress" class="btn btn-primary">
                                                        <i class="fas fa-save"></i> Update Progress
                                                    </button>
                                                </div>
                                            </form>
                                        </div>
                                    </div>
                                </div>
                            <?php endforeach; ?>
                        </div>
                    <?php else: ?>
                        <div class="text-center py-5">
                            <i class="fas fa-bullseye fa-4x text-muted mb-3"></i>
                            <h5>No Active Goals</h5>
                            <p class="text-muted">Create your first goal to start tracking your progress!</p>
                            <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#createGoalModal">
                                <i class="fas fa-plus"></i> Create Goal
                            </button>
                        </div>
                    <?php endif; ?>
                </div>
            </div>
            
            <!-- Achieved Goals -->
            <?php if(count($achieved_goals) > 0): ?>
                <div class="card">
                    <div class="card-header">
                        <h5 class="mb-0"><i class="fas fa-trophy"></i> Achieved Goals</h5>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table table-striped">
                                <thead>
                                    <tr>
                                        <th>Goal Name</th>
                                        <th>Type</th>
                                        <th>Target</th>
                                        <th>Achieved</th>
                                        <th>Date Achieved</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <?php foreach($achieved_goals as $goal): ?>
                                        <tr>
                                            <td>
                                                <i class="fas fa-check-circle text-success"></i>
                                                <?php echo htmlspecialchars($goal['goal_name']); ?>
                                            </td>
                                            <td>
                                                <span class="badge bg-success">
                                                    <?php echo ucwords(str_replace('_', ' ', $goal['goal_type'])); ?>
                                                </span>
                                            </td>
                                            <td><?php echo $goal['target_value']; ?> <?php echo $goal['unit']; ?></td>
                                            <td><?php echo $goal['current_value']; ?> <?php echo $goal['unit']; ?></td>
                                            <td><?php echo date('M d, Y', strtotime($goal['achieved_date'])); ?></td>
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

<!-- Create Goal Modal -->
<div class="modal fade" id="createGoalModal" tabindex="-1">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title"><i class="fas fa-plus-circle"></i> Create New Goal</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form method="POST">
                <div class="modal-body">
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Goal Type <span class="text-danger">*</span></label>
                            <select class="form-control" name="goal_type" id="goalType" required>
                                <option value="">Select Type</option>
                                <option value="weight_loss">Weight Loss</option>
                                <option value="weight_gain">Weight Gain</option>
                                <option value="muscle_gain">Muscle Gain</option>
                                <option value="fitness">Fitness Goal</option>
                                <option value="custom">Custom Goal</option>
                            </select>
                        </div>
                        
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Goal Name <span class="text-danger">*</span></label>
                            <input type="text" 
                                   class="form-control" 
                                   name="goal_name" 
                                   placeholder="e.g., Lose 10 kg"
                                   required>
                        </div>
                        
                        <div class="col-md-4 mb-3">
                            <label class="form-label">Current Value <span class="text-danger">*</span></label>
                            <input type="number" 
                                   class="form-control" 
                                   name="current_value" 
                                   step="0.1" 
                                   value="<?php echo $profile['weight'] ?? ''; ?>"
                                   required>
                        </div>
                        
                        <div class="col-md-4 mb-3">
                            <label class="form-label">Target Value <span class="text-danger">*</span></label>
                            <input type="number" 
                                   class="form-control" 
                                   name="target_value" 
                                   step="0.1" 
                                   required>
                        </div>
                        
                        <div class="col-md-4 mb-3">
                            <label class="form-label">Unit <span class="text-danger">*</span></label>
                            <select class="form-control" name="unit" required>
                                <option value="kg">kg (Kilograms)</option>
                                <option value="lbs">lbs (Pounds)</option>
                                <option value="cm">cm (Centimeters)</option>
                                <option value="%">% (Percentage)</option>
                                <option value="reps">Reps</option>
                                <option value="mins">Minutes</option>
                            </select>
                        </div>
                        
                        <div class="col-md-12 mb-3">
                            <label class="form-label">Target Date <span class="text-danger">*</span></label>
                            <input type="date" 
                                   class="form-control" 
                                   name="target_date" 
                                   min="<?php echo date('Y-m-d', strtotime('+1 day')); ?>"
                                   required>
                        </div>
                        
                        <div class="col-md-12">
                            <div class="alert alert-warning">
                                <i class="fas fa-exclamation-triangle"></i> 
                                <strong>Safe Weight Change:</strong> For healthy results, aim for 0.5-1 kg weight change per week.
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" name="create_goal" class="btn btn-primary">
                        <i class="fas fa-plus"></i> Create Goal
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<?php require_once '../includes/footer.php'; ?>