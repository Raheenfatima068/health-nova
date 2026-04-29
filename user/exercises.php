<?php
require_once '../config/config.php';

if(!isLoggedIn()) {
    redirect('auth/login.php');
}

$pageTitle = "Exercises";
$user_id = $_SESSION['user_id'];

$db = new Database();
$conn = $db->getConnection();

// Get user profile
$stmt = $conn->prepare("SELECT * FROM user_profiles WHERE user_id = ?");
$stmt->bind_param("i", $user_id);
$stmt->execute();
$profile = $stmt->get_result()->fetch_assoc();
$stmt->close();

// Get latest BMI
$stmt = $conn->prepare("SELECT bmi_category FROM bmi_records WHERE user_id = ? ORDER BY recorded_at DESC LIMIT 1");
$stmt->bind_param("i", $user_id);
$stmt->execute();
$bmi_result = $stmt->get_result()->fetch_assoc();
$bmi_category = $bmi_result['bmi_category'] ?? 'all';
$stmt->close();

// Filter parameters
$category_filter   = $_GET['category']   ?? 'all';
$difficulty_filter = $_GET['difficulty'] ?? 'all';

// Build query
$query  = "SELECT * FROM exercises WHERE is_active = 1 AND (bmi_category = ? OR bmi_category = 'all')";
$params = [$bmi_category];
$types  = "s";

if ($category_filter != 'all') {
    $query   .= " AND category = ?";
    $params[] = $category_filter;
    $types   .= "s";
}
if ($difficulty_filter != 'all') {
    $query   .= " AND difficulty = ?";
    $params[] = $difficulty_filter;
    $types   .= "s";
}
$query .= " ORDER BY difficulty, category";

$stmt = $conn->prepare($query);
$stmt->bind_param($types, ...$params);
$stmt->execute();
$exercises = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
$stmt->close();

// Today's workouts
$today = date('Y-m-d');
$stmt  = $conn->prepare("SELECT wt.*, e.exercise_name 
                         FROM workout_tracker wt 
                         JOIN exercises e ON wt.exercise_id = e.exercise_id 
                         WHERE wt.user_id = ? AND wt.workout_date = ?
                         ORDER BY wt.created_at DESC");
$stmt->bind_param("is", $user_id, $today);
$stmt->execute();
$todays_workouts = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
$stmt->close();

// Handle workout logging
if ($_SERVER['REQUEST_METHOD'] == 'POST' && isset($_POST['log_workout'])) {
    $exercise_id      = intval($_POST['exercise_id']);
    $sets_completed   = intval($_POST['sets_completed']);
    $reps_completed   = intval($_POST['reps_completed']);
    $duration_minutes = intval($_POST['duration_minutes']);
    $notes            = sanitize($_POST['notes'] ?? '');

    $stmt = $conn->prepare("SELECT calories_per_minute FROM exercises WHERE exercise_id = ?");
    $stmt->bind_param("i", $exercise_id);
    $stmt->execute();
    $exercise_data  = $stmt->get_result()->fetch_assoc();
    $stmt->close();

    $calories_burned = round($exercise_data['calories_per_minute'] * $duration_minutes);

    $stmt = $conn->prepare("INSERT INTO workout_tracker (user_id, exercise_id, workout_date, sets_completed, reps_completed, duration_minutes, calories_burned, notes, is_completed) VALUES (?, ?, ?, ?, ?, ?, ?, ?, 1)");
    $stmt->bind_param("iisiiiss", $user_id, $exercise_id, $today, $sets_completed, $reps_completed, $duration_minutes, $calories_burned, $notes);

    if ($stmt->execute()) {
        setMessage('success', 'Workout logged successfully! 🎉');
        header("Location: exercises.php");
        exit;
    }
    $stmt->close();
}

$db->closeConnection();

$additionalCSS = '<link rel="stylesheet" href="' . SITE_URL . 'assets/css/dashboard.css">';
require_once '../includes/header.php';
require_once '../includes/navbar.php';
?>

<style>
/* Wrapper has no overflow restriction so the panel is never clipped */
.exercise-card-wrap {
    position: relative;
}

/* Instructions panel sits OUTSIDE the Bootstrap .card */
.instructions-panel {
    display: none;
    background: #e8f4fd;
    border: 1px solid #b8daff;
    border-radius: 0 0 8px 8px;
    padding: 14px 16px;
    font-size: 0.9rem;
    line-height: 1.7;
}
.instructions-panel.open {
    display: block;
}
.btn-instructions.active {
    background-color: #0d6efd;
    color: #fff;
}
</style>

<div class="container py-4">
    <div class="row">
        <div class="col-md-3">
            <?php include 'sidebar.php'; ?>
        </div>

        <div class="col-md-9">
            <h2 class="mb-4"><i class="fas fa-dumbbell"></i> Exercise Library</h2>

            <?php displayMessage(); ?>

            <!-- Today's Workouts Summary -->
            <?php if (!empty($todays_workouts)): ?>
                <div class="card mb-4" style="background: var(--gradient-primary); color: white;">
                    <div class="card-body">
                        <h5><i class="fas fa-fire"></i> Today's Workouts</h5>
                        <div class="row mt-3">
                            <div class="col-md-4 text-center">
                                <h2><?php echo count($todays_workouts); ?></h2>
                                <p class="mb-0">Exercises Completed</p>
                            </div>
                            <div class="col-md-4 text-center">
                                <h2><?php echo array_sum(array_column($todays_workouts, 'duration_minutes')); ?></h2>
                                <p class="mb-0">Total Minutes</p>
                            </div>
                            <div class="col-md-4 text-center">
                                <h2><?php echo array_sum(array_column($todays_workouts, 'calories_burned')); ?></h2>
                                <p class="mb-0">Calories Burned</p>
                            </div>
                        </div>
                    </div>
                </div>
            <?php endif; ?>

            <!-- Filters -->
            <div class="card mb-4">
                <div class="card-body">
                    <form method="GET" class="row g-3">
                        <div class="col-md-5">
                            <label class="form-label">Category</label>
                            <select name="category" class="form-control" onchange="this.form.submit()">
                                <option value="all"        <?php echo $category_filter=='all'         ? 'selected':''; ?>>All Categories</option>
                                <option value="cardio"     <?php echo $category_filter=='cardio'      ? 'selected':''; ?>>Cardio</option>
                                <option value="strength"   <?php echo $category_filter=='strength'    ? 'selected':''; ?>>Strength</option>
                                <option value="flexibility"<?php echo $category_filter=='flexibility' ? 'selected':''; ?>>Flexibility</option>
                                <option value="sports"     <?php echo $category_filter=='sports'      ? 'selected':''; ?>>Sports</option>
                            </select>
                        </div>
                        <div class="col-md-5">
                            <label class="form-label">Difficulty</label>
                            <select name="difficulty" class="form-control" onchange="this.form.submit()">
                                <option value="all"          <?php echo $difficulty_filter=='all'          ? 'selected':''; ?>>All Levels</option>
                                <option value="beginner"     <?php echo $difficulty_filter=='beginner'     ? 'selected':''; ?>>Beginner</option>
                                <option value="intermediate" <?php echo $difficulty_filter=='intermediate' ? 'selected':''; ?>>Intermediate</option>
                                <option value="advanced"     <?php echo $difficulty_filter=='advanced'     ? 'selected':''; ?>>Advanced</option>
                            </select>
                        </div>
                        <div class="col-md-2 d-flex align-items-end">
                            <a href="exercises.php" class="btn btn-outline-secondary w-100">
                                <i class="fas fa-redo"></i> Reset
                            </a>
                        </div>
                    </form>
                </div>
            </div>

            <!-- Exercise Cards -->
            <?php if (!empty($exercises)): ?>
                <div class="row g-4">
                    <?php foreach ($exercises as $exercise): ?>

                        <div class="col-md-6">
                            <!--
                                exercise-card-wrap is a plain div with no overflow:hidden.
                                The instructions-panel is placed AFTER the closing </div> of the
                                Bootstrap .card, so it is never clipped by the card's overflow.
                            -->
                            <div class="exercise-card-wrap">

                                <div class="card h-100">
                                    <div class="card-body">

                                        <!-- Header row -->
                                        <div class="d-flex justify-content-between align-items-start mb-2">
                                            <h5 class="card-title mb-0">
                                                <i class="fas fa-dumbbell text-primary"></i>
                                                <?php echo htmlspecialchars($exercise['exercise_name']); ?>
                                            </h5>
                                            <span class="badge bg-<?php
                                                echo $exercise['difficulty'] == 'beginner'     ? 'success' :
                                                    ($exercise['difficulty'] == 'intermediate' ? 'warning' : 'danger');
                                            ?>">
                                                <?php echo ucfirst($exercise['difficulty']); ?>
                                            </span>
                                        </div>

                                        <p class="text-muted mb-3 small">
                                            <?php echo htmlspecialchars($exercise['description']); ?>
                                        </p>

                                        <!-- Badges -->
                                        <div class="mb-3">
                                            <span class="badge bg-info me-1">
                                                <i class="fas fa-tag"></i> <?php echo ucfirst($exercise['category']); ?>
                                            </span>
                                            <?php if (!empty($exercise['equipment_needed']) && $exercise['equipment_needed'] != 'None'): ?>
                                                <span class="badge bg-secondary">
                                                    <i class="fas fa-tools"></i> <?php echo htmlspecialchars($exercise['equipment_needed']); ?>
                                                </span>
                                            <?php else: ?>
                                                <span class="badge bg-success">
                                                    <i class="fas fa-check"></i> No Equipment
                                                </span>
                                            <?php endif; ?>
                                        </div>

                                        <!-- Stats row -->
                                        <div class="row text-center mb-3">
                                            <div class="col-4">
                                                <strong class="text-primary"><?php echo $exercise['duration_minutes']; ?></strong>
                                                <br><small class="text-muted">Minutes</small>
                                            </div>
                                            <div class="col-4">
                                                <strong class="text-success"><?php echo $exercise['calories_per_minute']; ?></strong>
                                                <br><small class="text-muted">Cal/min</small>
                                            </div>
                                            <div class="col-4">
                                                <strong class="text-warning">
                                                    <?php echo $exercise['sets'] ? $exercise['sets'].'x'.$exercise['reps'] : 'N/A'; ?>
                                                </strong>
                                                <br><small class="text-muted">Sets × Reps</small>
                                            </div>
                                        </div>

                                        <!-- View Instructions button -->
                                        <?php if (!empty($exercise['instructions'])): ?>
                                            <button
                                                class="btn btn-outline-primary btn-sm w-100 mb-2 btn-instructions"
                                                type="button"
                                                onclick="toggleInstructions(this, 'instr-<?php echo $exercise['exercise_id']; ?>')">
                                                <i class="fas fa-info-circle"></i> View Instructions
                                            </button>
                                        <?php endif; ?>

                                        <!-- Log Workout button -->
                                        <button
                                            class="btn btn-primary w-100"
                                            data-bs-toggle="modal"
                                            data-bs-target="#logWorkoutModal<?php echo $exercise['exercise_id']; ?>">
                                            <i class="fas fa-plus"></i> Log This Workout
                                        </button>

                                    </div><!-- /card-body -->
                                </div><!-- /card  ← overflow:hidden ends here -->

                                <!-- Instructions panel is OUTSIDE .card — never clipped -->
                                <?php if (!empty($exercise['instructions'])): ?>
                                    <div class="instructions-panel" id="instr-<?php echo $exercise['exercise_id']; ?>">
                                        <?php if (!empty($exercise['target_muscles'])): ?>
                                            <p class="mb-2">
                                                <strong><i class="fas fa-bullseye text-danger"></i> Target Muscles:</strong>
                                                <?php echo htmlspecialchars($exercise['target_muscles']); ?>
                                            </p>
                                            <hr class="my-2">
                                        <?php endif; ?>
                                        <strong><i class="fas fa-list-ol text-primary"></i> Instructions:</strong>
                                        <div class="mt-1">
                                            <?php echo nl2br(htmlspecialchars($exercise['instructions'])); ?>
                                        </div>
                                    </div>
                                <?php endif; ?>

                            </div><!-- /exercise-card-wrap -->
                        </div><!-- /col -->

                        <!-- Log Workout Modal -->
                        <div class="modal fade" id="logWorkoutModal<?php echo $exercise['exercise_id']; ?>" tabindex="-1">
                            <div class="modal-dialog">
                                <div class="modal-content">
                                    <div class="modal-header">
                                        <h5 class="modal-title">
                                            Log Workout: <?php echo htmlspecialchars($exercise['exercise_name']); ?>
                                        </h5>
                                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                    </div>
                                    <form method="POST">
                                        <div class="modal-body">
                                            <input type="hidden" name="exercise_id" value="<?php echo $exercise['exercise_id']; ?>">

                                            <div class="mb-3">
                                                <label class="form-label">Sets Completed</label>
                                                <input type="number" class="form-control" name="sets_completed"
                                                       value="<?php echo $exercise['sets'] ?? 0; ?>" min="0" required>
                                            </div>
                                            <div class="mb-3">
                                                <label class="form-label">Reps Completed</label>
                                                <input type="number" class="form-control" name="reps_completed"
                                                       value="<?php echo $exercise['reps'] ?? 0; ?>" min="0" required>
                                            </div>
                                            <div class="mb-3">
                                                <label class="form-label">Duration (minutes)</label>
                                                <input type="number" class="form-control" name="duration_minutes"
                                                       value="<?php echo $exercise['duration_minutes']; ?>" min="1" required>
                                            </div>
                                            <div class="mb-3">
                                                <label class="form-label">Notes (Optional)</label>
                                                <textarea class="form-control" name="notes" rows="3"
                                                          placeholder="How did it feel? Any challenges?"></textarea>
                                            </div>
                                            <div class="alert alert-info mb-0">
                                                <i class="fas fa-fire"></i>
                                                Estimated calories burned:
                                                <strong>
                                                    <?php echo round($exercise['calories_per_minute'] * $exercise['duration_minutes']); ?> cal
                                                </strong>
                                            </div>
                                        </div>
                                        <div class="modal-footer">
                                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                                            <button type="submit" name="log_workout" class="btn btn-primary">
                                                <i class="fas fa-save"></i> Log Workout
                                            </button>
                                        </div>
                                    </form>
                                </div>
                            </div>
                        </div>

                    <?php endforeach; ?>
                </div><!-- /row -->

            <?php else: ?>
                <div class="card">
                    <div class="card-body text-center py-5">
                        <i class="fas fa-dumbbell fa-4x text-muted mb-3"></i>
                        <h5>No exercises found</h5>
                        <p class="text-muted">Try adjusting your filters</p>
                        <a href="exercises.php" class="btn btn-outline-primary">
                            <i class="fas fa-redo"></i> Reset Filters
                        </a>
                    </div>
                </div>
            <?php endif; ?>

        </div><!-- /col-md-9 -->
    </div><!-- /row -->
</div><!-- /container -->

<script>
/**
 * Toggle the instructions panel for an exercise card.
 * The panel sits OUTSIDE the Bootstrap .card so it is never
 * clipped by the card's overflow:hidden.
 */
function toggleInstructions(btn, panelId) {
    var panel = document.getElementById(panelId);
    if (!panel) return;

    var isOpen = panel.classList.contains('open');

    if (isOpen) {
        panel.classList.remove('open');
        btn.classList.remove('active');
        btn.innerHTML = '<i class="fas fa-info-circle"></i> View Instructions';
    } else {
        panel.classList.add('open');
        btn.classList.add('active');
        btn.innerHTML = '<i class="fas fa-times"></i> Hide Instructions';
        panel.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
    }
}
</script>

<?php require_once '../includes/footer.php'; ?>