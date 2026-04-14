<?php
session_start();
require_once '../config/config.php';

if(!isset($_SESSION['admin_id'])) {
    header("Location: login.php");
    exit;
}

$pageTitle = "Manage Exercises";
$admin_id = $_SESSION['admin_id'];
$errors = [];

$db = new Database();
$conn = $db->getConnection();

// Handle exercise creation
if($_SERVER['REQUEST_METHOD'] == 'POST' && isset($_POST['create_exercise'])) {
    $exercise_name = sanitize($_POST['exercise_name']);
    $description = sanitize($_POST['description']);
    $category = sanitize($_POST['category']);
    $difficulty = sanitize($_POST['difficulty']);
    $equipment_needed = sanitize($_POST['equipment_needed']);
    $met_value = floatval($_POST['met_value']);
    $calories_per_minute = floatval($_POST['calories_per_minute']);
    $duration_minutes = intval($_POST['duration_minutes']);
    $sets = intval($_POST['sets']);
    $reps = intval($_POST['reps']);
    $instructions = sanitize($_POST['instructions']);
    $target_muscles = sanitize($_POST['target_muscles']);
    $bmi_category = sanitize($_POST['bmi_category']);
    
    if(empty($exercise_name)) {
        $errors[] = "Exercise name is required.";
    }
    
    if(empty($errors)) {
        $stmt = $conn->prepare("INSERT INTO exercises (exercise_name, description, category, difficulty, equipment_needed, met_value, calories_per_minute, duration_minutes, sets, reps, instructions, target_muscles, bmi_category, created_by) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)");
        $stmt->bind_param("sssssddiissssi", $exercise_name, $description, $category, $difficulty, $equipment_needed, $met_value, $calories_per_minute, $duration_minutes, $sets, $reps, $instructions, $target_muscles, $bmi_category, $admin_id);
        
        if($stmt->execute()) {
            $exercise_id = $conn->insert_id;
            
            // Log activity
            $ip_address = $_SERVER['REMOTE_ADDR'];
            $user_agent = $_SERVER['HTTP_USER_AGENT'];
            $stmt2 = $conn->prepare("INSERT INTO activity_log (admin_id, action, table_affected, record_id, ip_address, user_agent) VALUES (?, 'Exercise Created', 'exercises', ?, ?, ?)");
            $stmt2->bind_param("iiss", $admin_id, $exercise_id, $ip_address, $user_agent);
            $stmt2->execute();
            $stmt2->close();
            
            setMessage('success', 'Exercise created successfully!');
            header("Location: manage-exercises.php");
            exit;
        } else {
            $errors[] = "Failed to create exercise.";
        }
        $stmt->close();
    }
}

// Handle exercise deletion
if(isset($_GET['delete']) && isset($_GET['exercise_id'])) {
    $exercise_id = intval($_GET['exercise_id']);
    
    $stmt = $conn->prepare("UPDATE exercises SET is_active = 0 WHERE exercise_id = ?");
    $stmt->bind_param("i", $exercise_id);
    
    if($stmt->execute()) {
        setMessage('success', 'Exercise deactivated successfully.');
    }
    $stmt->close();
    header("Location: manage-exercises.php");
    exit;
}

// Handle exercise activation
if(isset($_GET['activate']) && isset($_GET['exercise_id'])) {
    $exercise_id = intval($_GET['exercise_id']);
    
    $stmt = $conn->prepare("UPDATE exercises SET is_active = 1 WHERE exercise_id = ?");
    $stmt->bind_param("i", $exercise_id);
    
    if($stmt->execute()) {
        setMessage('success', 'Exercise activated successfully.');
    }
    $stmt->close();
    header("Location: manage-exercises.php");
    exit;
}

// Get all exercises
$stmt = $conn->prepare("SELECT e.*, 
                        (SELECT COUNT(*) FROM workout_tracker WHERE exercise_id = e.exercise_id) as usage_count
                        FROM exercises e 
                        ORDER BY e.created_at DESC");
$stmt->execute();
$exercises = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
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
                <h2><i class="fas fa-dumbbell"></i> Manage Exercises</h2>
                <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#createExerciseModal">
                    <i class="fas fa-plus"></i> Add Exercise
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
            
            <!-- Exercises Table -->
            <div class="card">
                <div class="card-header">
                    <h5 class="mb-0">All Exercises (<?php echo count($exercises); ?>)</h5>
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-striped">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Exercise Name</th>
                                    <th>Category</th>
                                    <th>Difficulty</th>
                                    <th>Equipment</th>
                                    <th>Duration</th>
                                    <th>Cal/min</th>
                                    <th>Usage</th>
                                    <th>Status</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <?php foreach($exercises as $exercise): ?>
                                    <tr>
                                        <td><?php echo $exercise['exercise_id']; ?></td>
                                        <td><strong><?php echo htmlspecialchars($exercise['exercise_name']); ?></strong></td>
                                        <td>
                                            <span class="badge bg-info">
                                                <?php echo ucfirst($exercise['category']); ?>
                                            </span>
                                        </td>
                                        <td>
                                            <span class="badge bg-<?php 
                                                echo $exercise['difficulty'] == 'beginner' ? 'success' : 
                                                    ($exercise['difficulty'] == 'intermediate' ? 'warning' : 'danger'); 
                                            ?>">
                                                <?php echo ucfirst($exercise['difficulty']); ?>
                                            </span>
                                        </td>
                                        <td><?php echo htmlspecialchars($exercise['equipment_needed']); ?></td>
                                        <td><?php echo $exercise['duration_minutes']; ?> min</td>
                                        <td><?php echo $exercise['calories_per_minute']; ?></td>
                                        <td><?php echo $exercise['usage_count']; ?> times</td>
                                        <td>
                                            <?php if($exercise['is_active']): ?>
                                                <span class="badge bg-success">Active</span>
                                            <?php else: ?>
                                                <span class="badge bg-danger">Inactive</span>
                                            <?php endif; ?>
                                        </td>
                                        <td>
                                            <div class="btn-group btn-group-sm">
                                                <button class="btn btn-info" 
                                                        data-bs-toggle="modal" 
                                                        data-bs-target="#viewExerciseModal<?php echo $exercise['exercise_id']; ?>">
                                                    <i class="fas fa-eye"></i>
                                                </button>
                                                
                                                <?php if($exercise['is_active']): ?>
                                                    <a href="?delete=1&exercise_id=<?php echo $exercise['exercise_id']; ?>" 
                                                       class="btn btn-danger"
                                                       onclick="return confirm('Deactivate this exercise?')">
                                                        <i class="fas fa-ban"></i>
                                                    </a>
                                                <?php else: ?>
                                                    <a href="?activate=1&exercise_id=<?php echo $exercise['exercise_id']; ?>" 
                                                       class="btn btn-success">
                                                        <i class="fas fa-check"></i>
                                                    </a>
                                                <?php endif; ?>
                                            </div>
                                        </td>
                                    </tr>
                                    
                                    <!-- View Exercise Modal -->
                                    <div class="modal fade" id="viewExerciseModal<?php echo $exercise['exercise_id']; ?>" tabindex="-1">
                                        <div class="modal-dialog modal-lg">
                                            <div class="modal-content">
                                                <div class="modal-header">
                                                    <h5 class="modal-title"><?php echo htmlspecialchars($exercise['exercise_name']); ?></h5>
                                                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                                </div>
                                                <div class="modal-body">
                                                    <p><strong>Description:</strong> <?php echo htmlspecialchars($exercise['description']); ?></p>
                                                    
                                                    <div class="row mb-3">
                                                        <div class="col-md-6">
                                                            <p><strong>Category:</strong> <?php echo ucfirst($exercise['category']); ?></p>
                                                            <p><strong>Difficulty:</strong> <?php echo ucfirst($exercise['difficulty']); ?></p>
                                                            <p><strong>Equipment:</strong> <?php echo htmlspecialchars($exercise['equipment_needed']); ?></p>
                                                            <p><strong>BMI Category:</strong> <?php echo ucfirst($exercise['bmi_category']); ?></p>
                                                        </div>
                                                        <div class="col-md-6">
                                                            <p><strong>MET Value:</strong> <?php echo $exercise['met_value']; ?></p>
                                                            <p><strong>Calories/min:</strong> <?php echo $exercise['calories_per_minute']; ?></p>
                                                            <p><strong>Duration:</strong> <?php echo $exercise['duration_minutes']; ?> minutes</p>
                                                            <p><strong>Sets x Reps:</strong> <?php echo $exercise['sets']; ?> x <?php echo $exercise['reps']; ?></p>
                                                        </div>
                                                    </div>
                                                    
                                                    <hr>
                                                    
                                                    <p><strong>Target Muscles:</strong> <?php echo htmlspecialchars($exercise['target_muscles']); ?></p>
                                                    
                                                    <p><strong>Instructions:</strong></p>
                                                    <div class="alert alert-info">
                                                        <?php echo nl2br(htmlspecialchars($exercise['instructions'])); ?>
                                                    </div>
                                                    
                                                    <p><strong>Times Used:</strong> <?php echo $exercise['usage_count']; ?></p>
                                                    <p><strong>Created:</strong> <?php echo date('M d, Y', strtotime($exercise['created_at'])); ?></p>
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

<!-- Create Exercise Modal -->
<div class="modal fade" id="createExerciseModal" tabindex="-1">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title"><i class="fas fa-plus"></i> Add New Exercise</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form method="POST">
                <div class="modal-body">
                    <div class="row">
                        <div class="col-md-12 mb-3">
                            <label class="form-label">Exercise Name *</label>
                            <input type="text" class="form-control" name="exercise_name" required>
                        </div>
                        
                        <div class="col-md-12 mb-3">
                            <label class="form-label">Description</label>
                            <textarea class="form-control" name="description" rows="2"></textarea>
                        </div>
                        
                        <div class="col-md-4 mb-3">
                            <label class="form-label">Category *</label>
                            <select class="form-control" name="category" required>
                                <option value="cardio">Cardio</option>
                                <option value="strength">Strength</option>
                                <option value="flexibility">Flexibility</option>
                                <option value="sports">Sports</option>
                            </select>
                        </div>
                        
                        <div class="col-md-4 mb-3">
                            <label class="form-label">Difficulty *</label>
                            <select class="form-control" name="difficulty" required>
                                <option value="beginner">Beginner</option>
                                <option value="intermediate">Intermediate</option>
                                <option value="advanced">Advanced</option>
                            </select>
                        </div>
                        
                        <div class="col-md-4 mb-3">
                            <label class="form-label">BMI Category</label>
                            <select class="form-control" name="bmi_category">
                                <option value="all">All</option>
                                <option value="underweight">Underweight</option>
                                <option value="normal">Normal</option>
                                <option value="overweight">Overweight</option>
                                <option value="obese">Obese</option>
                            </select>
                        </div>
                        
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Equipment Needed</label>
                            <input type="text" class="form-control" name="equipment_needed" placeholder="None / Dumbbells / etc.">
                        </div>
                        
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Target Muscles</label>
                            <input type="text" class="form-control" name="target_muscles" placeholder="Chest, Arms, etc.">
                        </div>
                        
                        <div class="col-md-3 mb-3">
                            <label class="form-label">MET Value *</label>
                            <input type="number" step="0.1" class="form-control" name="met_value" required>
                        </div>
                        
                        <div class="col-md-3 mb-3">
                            <label class="form-label">Cal/min *</label>
                            <input type="number" step="0.1" class="form-control" name="calories_per_minute" required>
                        </div>
                        
                        <div class="col-md-2 mb-3">
                            <label class="form-label">Duration (min)</label>
                            <input type="number" class="form-control" name="duration_minutes" value="15">
                        </div>
                        
                        <div class="col-md-2 mb-3">
                            <label class="form-label">Sets</label>
                            <input type="number" class="form-control" name="sets" value="3">
                        </div>
                        
                        <div class="col-md-2 mb-3">
                            <label class="form-label">Reps</label>
                            <input type="number" class="form-control" name="reps" value="10">
                        </div>
                        
                        <div class="col-md-12 mb-3">
                            <label class="form-label">Instructions</label>
                            <textarea class="form-control" name="instructions" rows="4" placeholder="Step-by-step instructions..."></textarea>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" name="create_exercise" class="btn btn-primary">
                        <i class="fas fa-plus"></i> Add Exercise
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<?php require_once '../includes/footer.php'; ?>