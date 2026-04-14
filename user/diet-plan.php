<?php
require_once '../config/config.php';

if(!isLoggedIn()) {
    redirect('auth/login.php');
}

$pageTitle = "Diet Plans";
$user_id = $_SESSION['user_id'];

$db = new Database();
$conn = $db->getConnection();

// Get user profile
$stmt = $conn->prepare("SELECT up.*, u.gender, u.date_of_birth 
                        FROM user_profiles up 
                        JOIN users u ON up.user_id = u.user_id 
                        WHERE up.user_id = ?");
$stmt->bind_param("i", $user_id);
$stmt->execute();
$profile = $stmt->get_result()->fetch_assoc();
$stmt->close();

// Get latest BMI
$stmt = $conn->prepare("SELECT bmi_category FROM bmi_records WHERE user_id = ? ORDER BY recorded_at DESC LIMIT 1");
$stmt->bind_param("i", $user_id);
$stmt->execute();
$bmi_result = $stmt->get_result()->fetch_assoc();
$bmi_category = $bmi_result['bmi_category'] ?? 'normal';
$stmt->close();

// Calculate age
$age = 25; // default
if($profile['date_of_birth']) {
    $dob = new DateTime($profile['date_of_birth']);
    $now = new DateTime();
    $age = $now->diff($dob)->y;
}

// Calculate BMR (Basal Metabolic Rate) using Harris-Benedict Equation
$bmr = 0;
if($profile['height'] && $profile['weight']) {
    if($profile['gender'] == 'male') {
        $bmr = 88.362 + (13.397 * $profile['weight']) + (4.799 * $profile['height']) - (5.677 * $age);
    } else {
        $bmr = 447.593 + (9.247 * $profile['weight']) + (3.098 * $profile['height']) - (4.330 * $age);
    }
    
    // Apply activity multiplier
    $activity_multipliers = [
        'sedentary' => 1.2,
        'light' => 1.375,
        'moderate' => 1.55,
        'very_active' => 1.725,
        'extra_active' => 1.9
    ];
    
    $activity_level = $profile['activity_level'] ?? 'moderate';
    $tdee = $bmr * $activity_multipliers[$activity_level];
    
    // Adjust for goal
    if($profile['health_goal'] == 'lose_weight') {
        $recommended_calories = $tdee - 500; // 500 calorie deficit
    } elseif($profile['health_goal'] == 'gain_weight') {
        $recommended_calories = $tdee + 500; // 500 calorie surplus
    } else {
        $recommended_calories = $tdee;
    }
} else {
    $recommended_calories = 2000; // default
}

// Get diet plans based on user profile
$dietary_preference = $profile['dietary_preference'] ?? 'non_vegetarian';
$health_goal = $profile['health_goal'] ?? 'maintain';

$stmt = $conn->prepare("SELECT * FROM diet_plans 
                        WHERE (bmi_category = ? OR bmi_category IS NULL)
                        AND (goal_type = ? OR goal_type IS NULL)
                        AND (dietary_type = ? OR dietary_type IS NULL)
                        AND is_active = 1
                        LIMIT 5");
$stmt->bind_param("sss", $bmi_category, $health_goal, $dietary_preference);
$stmt->execute();
$diet_plans = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
$stmt->close();

// Get selected plan meals
$selected_plan_id = $_GET['plan_id'] ?? null;
$meal_plan = [];

if($selected_plan_id) {
    $stmt = $conn->prepare("SELECT * FROM meal_plans WHERE diet_id = ? ORDER BY day_of_week, FIELD(meal_type, 'breakfast', 'snack_1', 'lunch', 'snack_2', 'dinner')");
    $stmt->bind_param("i", $selected_plan_id);
    $stmt->execute();
    $meal_plan = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
    $stmt->close();
    
    // Get plan details
    $stmt = $conn->prepare("SELECT * FROM diet_plans WHERE diet_id = ?");
    $stmt->bind_param("i", $selected_plan_id);
    $stmt->execute();
    $selected_plan = $stmt->get_result()->fetch_assoc();
    $stmt->close();
}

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
            <h2 class="mb-4"><i class="fas fa-utensils"></i> Diet Plans</h2>
            
            <?php displayMessage(); ?>
            
            <!-- Calorie Calculator Card -->
            <div class="card mb-4" style="background: var(--gradient-primary); color: white;">
                <div class="card-body">
                    <h4><i class="fas fa-fire"></i> Your Daily Calorie Needs</h4>
                    <div class="row mt-4">
                        <div class="col-md-4 text-center">
                            <h2><?php echo round($bmr); ?></h2>
                            <p class="mb-0">Basal Metabolic Rate (BMR)</p>
                            <small class="opacity-75">Calories burned at rest</small>
                        </div>
                        <div class="col-md-4 text-center">
                            <h2><?php echo round($tdee ?? $bmr * 1.55); ?></h2>
                            <p class="mb-0">Total Daily Energy Expenditure</p>
                            <small class="opacity-75">Including activity level</small>
                        </div>
                        <div class="col-md-4 text-center">
                            <h2><?php echo round($recommended_calories); ?></h2>
                            <p class="mb-0">Recommended Daily Intake</p>
                            <small class="opacity-75">Based on your goal: <?php echo ucwords(str_replace('_', ' ', $health_goal)); ?></small>
                        </div>
                    </div>
                    
                    <?php if(!$profile['height'] || !$profile['weight']): ?>
                        <div class="alert alert-warning mt-3 mb-0">
                            <i class="fas fa-exclamation-triangle"></i> 
                            Please update your height and weight in <a href="profile.php" class="text-dark"><u>profile settings</u></a> for accurate calculations.
                        </div>
                    <?php endif; ?>
                </div>
            </div>
            
            <!-- Available Diet Plans -->
            <div class="card mb-4">
                <div class="card-header">
                    <h5 class="mb-0"><i class="fas fa-list"></i> Recommended Diet Plans for You</h5>
                </div>
                <div class="card-body">
                    <?php if(count($diet_plans) > 0): ?>
                        <div class="row g-3">
                            <?php foreach($diet_plans as $plan): ?>
                                <div class="col-md-6">
                                    <div class="card h-100">
                                        <div class="card-body">
                                            <h5 class="card-title text-primary">
                                                <i class="fas fa-book"></i> <?php echo htmlspecialchars($plan['plan_name']); ?>
                                            </h5>
                                            <p class="card-text text-muted">
                                                <?php echo htmlspecialchars($plan['description']); ?>
                                            </p>
                                            
                                            <div class="mb-3">
                                                <span class="badge bg-info">
                                                    <?php echo ucfirst($plan['bmi_category'] ?? 'All'); ?>
                                                </span>
                                                <span class="badge bg-success">
                                                    <?php echo ucwords(str_replace('_', ' ', $plan['goal_type'] ?? 'All')); ?>
                                                </span>
                                                <span class="badge bg-warning">
                                                    <?php echo ucwords(str_replace('_', ' ', $plan['dietary_type'] ?? 'All')); ?>
                                                </span>
                                            </div>
                                            
                                            <div class="row text-center mb-3">
                                                <div class="col-4">
                                                    <strong><?php echo $plan['calories_min']; ?>-<?php echo $plan['calories_max']; ?></strong>
                                                    <br><small class="text-muted">Calories</small>
                                                </div>
                                                <div class="col-4">
                                                    <strong><?php echo $plan['protein_grams']; ?>g</strong>
                                                    <br><small class="text-muted">Protein</small>
                                                </div>
                                                <div class="col-4">
                                                    <strong><?php echo $plan['carbs_grams']; ?>g</strong>
                                                    <br><small class="text-muted">Carbs</small>
                                                </div>
                                            </div>
                                            
                                            <a href="?plan_id=<?php echo $plan['diet_id']; ?>" class="btn btn-primary w-100">
                                                <i class="fas fa-eye"></i> View Meal Plan
                                            </a>
                                        </div>
                                    </div>
                                </div>
                            <?php endforeach; ?>
                        </div>
                    <?php else: ?>
                        <div class="text-center py-5">
                            <i class="fas fa-utensils fa-4x text-muted mb-3"></i>
                            <h5>No diet plans available</h5>
                            <p class="text-muted">Please update your profile to get personalized diet plans</p>
                            <a href="profile.php" class="btn btn-primary">Update Profile</a>
                        </div>
                    <?php endif; ?>
                </div>
            </div>
            
            <!-- Weekly Meal Plan -->
            <?php if($selected_plan_id && count($meal_plan) > 0): ?>
                <div class="card">
                    <div class="card-header">
                        <h5 class="mb-0">
                            <i class="fas fa-calendar-week"></i> 
                            Weekly Meal Plan: <?php echo htmlspecialchars($selected_plan['plan_name']); ?>
                        </h5>
                    </div>
                    <div class="card-body">
                        <?php
                        $days = ['', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
                        $meal_types = [
                            'breakfast' => ['name' => 'Breakfast', 'icon' => 'fa-coffee'],
                            'snack_1' => ['name' => 'Morning Snack', 'icon' => 'fa-apple-alt'],
                            'lunch' => ['name' => 'Lunch', 'icon' => 'fa-hamburger'],
                            'snack_2' => ['name' => 'Evening Snack', 'icon' => 'fa-cookie'],
                            'dinner' => ['name' => 'Dinner', 'icon' => 'fa-pizza-slice']
                        ];
                        
                        // Group meals by day
                        $meals_by_day = [];
                        foreach($meal_plan as $meal) {
                            $meals_by_day[$meal['day_of_week']][$meal['meal_type']] = $meal;
                        }
                        
                        foreach($meals_by_day as $day_num => $day_meals):
                        ?>
                            <div class="mb-4">
                                <h5 class="text-primary mb-3">
                                    <i class="fas fa-calendar-day"></i> <?php echo $days[$day_num]; ?>
                                </h5>
                                
                                <div class="row g-3">
                                    <?php foreach($meal_types as $type => $type_info): ?>
                                        <?php if(isset($day_meals[$type])): 
                                            $meal = $day_meals[$type];
                                        ?>
                                            <div class="col-md-6">
                                                <div class="card border-start border-primary border-4">
                                                    <div class="card-body">
                                                        <h6 class="text-muted mb-2">
                                                            <i class="fas <?php echo $type_info['icon']; ?>"></i> 
                                                            <?php echo $type_info['name']; ?>
                                                        </h6>
                                                        <h5 class="mb-3"><?php echo htmlspecialchars($meal['meal_name']); ?></h5>
                                                        
                                                        <p class="mb-2">
                                                            <strong>Ingredients:</strong><br>
                                                            <small class="text-muted"><?php echo nl2br(htmlspecialchars($meal['ingredients'])); ?></small>
                                                        </p>
                                                        
                                                        <div class="row text-center mb-2">
                                                            <div class="col-3">
                                                                <strong class="text-primary"><?php echo $meal['calories']; ?></strong>
                                                                <br><small>Cal</small>
                                                            </div>
                                                            <div class="col-3">
                                                                <strong class="text-success"><?php echo $meal['protein']; ?>g</strong>
                                                                <br><small>Protein</small>
                                                            </div>
                                                            <div class="col-3">
                                                                <strong class="text-warning"><?php echo $meal['carbs']; ?>g</strong>
                                                                <br><small>Carbs</small>
                                                            </div>
                                                            <div class="col-3">
                                                                <strong class="text-info"><?php echo $meal['fats']; ?>g</strong>
                                                                <br><small>Fats</small>
                                                            </div>
                                                        </div>
                                                        
                                                        <button class="btn btn-sm btn-outline-primary w-100" 
                                                                type="button" 
                                                                data-bs-toggle="collapse" 
                                                                data-bs-target="#instructions-<?php echo $meal['meal_id']; ?>">
                                                            <i class="fas fa-book-open"></i> View Instructions
                                                        </button>
                                                        
                                                        <div class="collapse mt-2" id="instructions-<?php echo $meal['meal_id']; ?>">
                                                            <div class="alert alert-info mb-0">
                                                                <strong>Preparation Time:</strong> <?php echo $meal['preparation_time']; ?> minutes
                                                                <hr>
                                                                <?php echo nl2br(htmlspecialchars($meal['instructions'])); ?>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        <?php endif; ?>
                                    <?php endforeach; ?>
                                </div>
                            </div>
                            <hr>
                        <?php endforeach; ?>
                        
                        <div class="text-center mt-4">
                            <a href="diet-plan.php" class="btn btn-outline-primary">
                                <i class="fas fa-arrow-left"></i> View Other Plans
                            </a>
                            <button class="btn btn-primary" onclick="window.print()">
                                <i class="fas fa-print"></i> Print Meal Plan
                            </button>
                        </div>
                    </div>
                </div>
            <?php endif; ?>
        </div>
    </div>
</div>

<?php require_once '../includes/footer.php'; ?>