<?php
require_once '../config/config.php';

if(!isLoggedIn()) {
    redirect('auth/login.php');
}

$pageTitle = "BMI Calculator";
$user_id = $_SESSION['user_id'];
$errors = [];
$bmi_result = null;

$db = new Database();
$conn = $db->getConnection();

// Get user profile for defaults
$stmt = $conn->prepare("SELECT height, weight FROM user_profiles WHERE user_id = ?");
$stmt->bind_param("i", $user_id);
$stmt->execute();
$profile = $stmt->get_result()->fetch_assoc();
$stmt->close();

// Handle BMI calculation
if($_SERVER['REQUEST_METHOD'] == 'POST') {
    $height = floatval($_POST['height']);
    $weight = floatval($_POST['weight']);
    $age = intval($_POST['age']);
    $height_unit = $_POST['height_unit'] ?? 'cm';
    $weight_unit = $_POST['weight_unit'] ?? 'kg';
    
    // Convert to metric if needed
    if($height_unit == 'feet') {
        $feet = intval($_POST['height_feet']);
        $inches = intval($_POST['height_inches']);
        $height = (($feet * 12) + $inches) * 2.54; // Convert to cm
    }
    
    if($weight_unit == 'lbs') {
        $weight = $weight * 0.453592; // Convert to kg
    }
    
    // Validation
    if($height < 50 || $height > 250) {
        $errors[] = "Height must be between 50 and 250 cm.";
    }
    
    if($weight < 10 || $weight > 300) {
        $errors[] = "Weight must be between 10 and 300 kg.";
    }
    
    if($age < 2 || $age > 120) {
        $errors[] = "Age must be between 2 and 120 years.";
    }
    
    if(empty($errors)) {
        // Calculate BMI: weight(kg) / (height(m) * height(m))
        $height_m = $height / 100;
        $bmi_value = $weight / ($height_m * $height_m);
        
        // Determine category
        if($bmi_value < BMI_UNDERWEIGHT) {
            $bmi_category = 'underweight';
            $category_text = 'Underweight';
            $category_class = 'underweight';
        } elseif($bmi_value >= BMI_UNDERWEIGHT && $bmi_value <= BMI_NORMAL) {
            $bmi_category = 'normal';
            $category_text = 'Normal Weight';
            $category_class = 'normal';
        } elseif($bmi_value > BMI_NORMAL && $bmi_value <= BMI_OVERWEIGHT) {
            $bmi_category = 'overweight';
            $category_text = 'Overweight';
            $category_class = 'overweight';
        } else {
            $bmi_category = 'obese';
            $category_text = 'Obese';
            $category_class = 'obese';
        }
        
        // Save to database
        $stmt = $conn->prepare("INSERT INTO bmi_records (user_id, height, weight, age, bmi_value, bmi_category) VALUES (?, ?, ?, ?, ?, ?)");
        $stmt->bind_param("idddds", $user_id, $height, $weight, $age, $bmi_value, $bmi_category);
        $stmt->execute();
        $stmt->close();
        
        // Update user profile
        $stmt = $conn->prepare("UPDATE user_profiles SET height = ?, weight = ? WHERE user_id = ?");
        $stmt->bind_param("ddi", $height, $weight, $user_id);
        $stmt->execute();
        $stmt->close();
        
        $bmi_result = [
            'value' => $bmi_value,
            'category' => $bmi_category,
            'category_text' => $category_text,
            'category_class' => $category_class,
            'height' => $height,
            'weight' => $weight
        ];
    }
}

// Get BMI history
$stmt = $conn->prepare("SELECT * FROM bmi_records WHERE user_id = ? ORDER BY recorded_at DESC LIMIT 10");
$stmt->bind_param("i", $user_id);
$stmt->execute();
$bmi_history = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
$stmt->close();

// Get BMI data for chart (last 30 records)
$stmt = $conn->prepare("SELECT bmi_value, DATE_FORMAT(recorded_at, '%b %d') as date FROM bmi_records WHERE user_id = ? ORDER BY recorded_at DESC LIMIT 30");
$stmt->bind_param("i", $user_id);
$stmt->execute();
$chart_data = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
$stmt->close();

// Reverse for chronological order in chart
$chart_data = array_reverse($chart_data);

$db->closeConnection();

$additionalCSS = '<link rel="stylesheet" href="' . SITE_URL . 'assets/css/dashboard.css">';
$additionalJS = '<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>';

require_once '../includes/header.php';
require_once '../includes/navbar.php';
?>

<div class="container py-4">
    <div class="row">
        <div class="col-md-3">
            <?php include 'sidebar.php'; ?>
        </div>
        
        <div class="col-md-9">
            <h2 class="mb-4"><i class="fas fa-calculator"></i> BMI Calculator</h2>
            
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
            
            <!-- BMI Result Display -->
            <?php if($bmi_result): ?>
                <div class="bmi-result <?php echo $bmi_result['category_class']; ?> fade-in">
                    <h3>Your BMI Result</h3>
                    <div class="bmi-value-display"><?php echo number_format($bmi_result['value'], 1); ?></div>
                    <div class="bmi-category-display"><?php echo $bmi_result['category_text']; ?></div>
                    <p class="mt-3 mb-0">
                        Based on height: <?php echo number_format($bmi_result['height'], 1); ?> cm 
                        and weight: <?php echo number_format($bmi_result['weight'], 1); ?> kg
                    </p>
                    
                    <!-- Health Recommendations -->
                    <div class="mt-4 p-3" style="background: rgba(255,255,255,0.2); border-radius: var(--radius-md);">
                        <h5><i class="fas fa-info-circle"></i> Recommendations</h5>
                        <?php if($bmi_result['category'] == 'underweight'): ?>
                            <p class="mb-0">Your BMI indicates you are underweight. Consider:</p>
                            <ul class="mb-0 mt-2">
                                <li>Eating more frequently with nutrient-rich foods</li>
                                <li>Adding healthy fats and proteins to your diet</li>
                                <li>Consulting with a healthcare provider or dietitian</li>
                            </ul>
                        <?php elseif($bmi_result['category'] == 'normal'): ?>
                            <p class="mb-0">Excellent! Your BMI is in the healthy range. Keep it up by:</p>
                            <ul class="mb-0 mt-2">
                                <li>Maintaining a balanced diet</li>
                                <li>Regular physical activity (150 minutes/week)</li>
                                <li>Getting adequate sleep and managing stress</li>
                            </ul>
                        <?php elseif($bmi_result['category'] == 'overweight'): ?>
                            <p class="mb-0">Your BMI indicates you are overweight. Consider:</p>
                            <ul class="mb-0 mt-2">
                                <li>Creating a calorie deficit through diet and exercise</li>
                                <li>Increasing physical activity gradually</li>
                                <li>Choosing whole foods over processed options</li>
                            </ul>
                        <?php else: ?>
                            <p class="mb-0">Your BMI indicates obesity. It's important to:</p>
                            <ul class="mb-0 mt-2">
                                <li>Consult with a healthcare provider for personalized advice</li>
                                <li>Make gradual, sustainable lifestyle changes</li>
                                <li>Focus on overall health, not just weight</li>
                            </ul>
                        <?php endif; ?>
                    </div>
                    
                    <div class="mt-4">
                        <a href="diet-plan.php" class="btn btn-light btn-lg me-2">
                            <i class="fas fa-utensils"></i> Get Diet Plan
                        </a>
                        <a href="exercises.php" class="btn btn-light btn-lg">
                            <i class="fas fa-dumbbell"></i> View Exercises
                        </a>
                    </div>
                </div>
            <?php endif; ?>
            
            <!-- BMI Calculator Form -->
            <div class="card mb-4">
                <div class="card-header">
                    <h5 class="mb-0"><i class="fas fa-calculator"></i> Calculate Your BMI</h5>
                </div>
                <div class="card-body">
                    <form method="POST" id="bmiForm">
                        <div class="row">
                            <!-- Height -->
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Height</label>
                                <div class="input-group">
                                    <select class="form-select" id="heightUnit" name="height_unit" style="max-width: 100px;">
                                        <option value="cm" selected>cm</option>
                                        <option value="feet">ft/in</option>
                                    </select>
                                    <input type="number" 
                                           class="form-control" 
                                           id="heightCm" 
                                           name="height" 
                                           step="0.1" 
                                           placeholder="Height in cm"
                                           value="<?php echo $profile['height'] ?? ''; ?>">
                                </div>
                                <div id="heightFeet" style="display: none;" class="mt-2">
                                    <div class="row">
                                        <div class="col-6">
                                            <input type="number" class="form-control" name="height_feet" placeholder="Feet" min="1" max="8">
                                        </div>
                                        <div class="col-6">
                                            <input type="number" class="form-control" name="height_inches" placeholder="Inches" min="0" max="11">
                                        </div>
                                    </div>
                                </div>
                            </div>
                            
                            <!-- Weight -->
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Weight</label>
                                <div class="input-group">
                                    <select class="form-select" id="weightUnit" name="weight_unit" style="max-width: 100px;">
                                        <option value="kg" selected>kg</option>
                                        <option value="lbs">lbs</option>
                                    </select>
                                    <input type="number" 
                                           class="form-control" 
                                           name="weight" 
                                           step="0.1" 
                                           placeholder="Weight"
                                           value="<?php echo $profile['weight'] ?? ''; ?>"
                                           required>
                                </div>
                            </div>
                            
                            <!-- Age -->
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Age (years)</label>
                                <input type="number" 
                                       class="form-control" 
                                       name="age" 
                                       min="2" 
                                       max="120" 
                                       placeholder="Your age"
                                       required>
                            </div>
                        </div>
                        
                        <button type="submit" class="btn btn-primary btn-lg w-100">
                            <i class="fas fa-calculator"></i> Calculate BMI
                        </button>
                    </form>
                    
                    <!-- BMI Reference Chart -->
                    <div class="mt-4">
                        <h6 class="mb-3">BMI Reference Chart</h6>
                        <div class="table-responsive">
                            <table class="table table-sm">
                                <thead>
                                    <tr>
                                        <th>Category</th>
                                        <th>BMI Range</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <tr>
                                        <td><span class="badge" style="background: #667eea;">Underweight</span></td>
                                        <td>&lt; 18.5</td>
                                    </tr>
                                    <tr>
                                        <td><span class="badge" style="background: #11998e;">Normal</span></td>
                                        <td>18.5 - 24.9</td>
                                    </tr>
                                    <tr>
                                        <td><span class="badge" style="background: #f5576c;">Overweight</span></td>
                                        <td>25.0 - 29.9</td>
                                    </tr>
                                    <tr>
                                        <td><span class="badge" style="background: #fa709a;">Obese</span></td>
                                        <td>&ge; 30.0</td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- BMI Progress Chart -->
            <?php if(count($chart_data) > 1): ?>
                <div class="card mb-4">
                    <div class="card-header">
                        <h5 class="mb-0"><i class="fas fa-chart-line"></i> BMI Progress Chart</h5>
                    </div>
                    <div class="card-body">
                        <canvas id="bmiChart" height="80"></canvas>
                    </div>
                </div>
            <?php endif; ?>
            
            <!-- BMI History Table -->
            <?php if(count($bmi_history) > 0): ?>
                <div class="card">
                    <div class="card-header">
                        <h5 class="mb-0"><i class="fas fa-history"></i> BMI History</h5>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table table-striped">
                                <thead>
                                    <tr>
                                        <th>Date & Time</th>
                                        <th>Height (cm)</th>
                                        <th>Weight (kg)</th>
                                        <th>Age</th>
                                        <th>BMI Value</th>
                                        <th>Category</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <?php foreach($bmi_history as $record): ?>
                                        <tr>
                                            <td><?php echo date('M d, Y - h:i A', strtotime($record['recorded_at'])); ?></td>
                                            <td><?php echo number_format($record['height'], 1); ?></td>
                                            <td><?php echo number_format($record['weight'], 1); ?></td>
                                            <td><?php echo $record['age']; ?></td>
                                            <td><strong><?php echo number_format($record['bmi_value'], 1); ?></strong></td>
                                            <td>
                                                <?php
                                                $badge_class = 'secondary';
                                                if($record['bmi_category'] == 'normal') $badge_class = 'success';
                                                elseif($record['bmi_category'] == 'underweight') $badge_class = 'info';
                                                elseif($record['bmi_category'] == 'overweight') $badge_class = 'warning';
                                                elseif($record['bmi_category'] == 'obese') $badge_class = 'danger';
                                                ?>
                                                <span class="badge bg-<?php echo $badge_class; ?>">
                                                    <?php echo ucfirst($record['bmi_category']); ?>
                                                </span>
                                            </td>
                                        </tr>
                                    <?php endforeach; ?>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            <?php else: ?>
                <div class="card">
                    <div class="card-body text-center py-5">
                        <i class="fas fa-chart-line fa-4x text-muted mb-3"></i>
                        <h5>No BMI History Yet</h5>
                        <p class="text-muted">Calculate your BMI to start tracking your progress</p>
                    </div>
                </div>
            <?php endif; ?>
        </div>
    </div>
</div>

<script>
// Height unit switcher
document.getElementById('heightUnit').addEventListener('change', function() {
    const heightCm = document.getElementById('heightCm');
    const heightFeet = document.getElementById('heightFeet');
    
    if(this.value === 'feet') {
        heightCm.style.display = 'none';
        heightCm.removeAttribute('required');
        heightFeet.style.display = 'block';
        heightFeet.querySelectorAll('input').forEach(input => input.setAttribute('required', 'required'));
    } else {
        heightCm.style.display = 'block';
        heightCm.setAttribute('required', 'required');
        heightFeet.style.display = 'none';
        heightFeet.querySelectorAll('input').forEach(input => input.removeAttribute('required'));
    }
});

// BMI Chart
<?php if(count($chart_data) > 1): ?>
const ctx = document.getElementById('bmiChart').getContext('2d');
const bmiChart = new Chart(ctx, {
    type: 'line',
    data: {
        labels: <?php echo json_encode(array_column($chart_data, 'date')); ?>,
        datasets: [{
            label: 'BMI Value',
            data: <?php echo json_encode(array_column($chart_data, 'bmi_value')); ?>,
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
                display: true,
                position: 'top'
            },
            tooltip: {
                backgroundColor: 'rgba(0, 0, 0, 0.8)',
                titleColor: '#fff',
                bodyColor: '#fff',
                borderColor: '#7c3aed',
                borderWidth: 1,
                callbacks: {
                    label: function(context) {
                        let label = context.dataset.label || '';
                        if (label) {
                            label += ': ';
                        }
                        label += context.parsed.y.toFixed(1);
                        
                        // Add category
                        const bmi = context.parsed.y;
                        let category = '';
                        if(bmi < 18.5) category = ' (Underweight)';
                        else if(bmi < 25) category = ' (Normal)';
                        else if(bmi < 30) category = ' (Overweight)';
                        else category = ' (Obese)';
                        
                        return label + category;
                    }
                }
            }
        },
        scales: {
            y: {
                beginAtZero: false,
                min: 15,
                max: 40,
                ticks: {
                    callback: function(value) {
                        return value.toFixed(1);
                    }
                },
                grid: {
                    color: 'rgba(124, 58, 237, 0.1)'
                }
            },
            x: {
                grid: {
                    display: false
                }
            }
        }
    }
});

// Add horizontal lines for BMI categories
bmiChart.options.plugins.annotation = {
    annotations: {
        underweight: {
            type: 'line',
            yMin: 18.5,
            yMax: 18.5,
            borderColor: '#667eea',
            borderWidth: 2,
            borderDash: [5, 5],
            label: {
                content: 'Underweight',
                enabled: true,
                position: 'end'
            }
        },
        normal: {
            type: 'line',
            yMin: 24.9,
            yMax: 24.9,
            borderColor: '#11998e',
            borderWidth: 2,
            borderDash: [5, 5],
            label: {
                content: 'Normal',
                enabled: true,
                position: 'end'
            }
        },
        overweight: {
            type: 'line',
            yMin: 29.9,
            yMax: 29.9,
            borderColor: '#f5576c',
            borderWidth: 2,
            borderDash: [5, 5],
            label: {
                content: 'Overweight',
                enabled: true,
                position: 'end'
            }
        }
    }
};
<?php endif; ?>
</script>

<?php require_once '../includes/footer.php'; ?>