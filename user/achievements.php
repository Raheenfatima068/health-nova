<?php
require_once '../config/config.php';

if(!isLoggedIn()) {
    redirect('auth/login.php');
}

$pageTitle = "Achievements";
$user_id = $_SESSION['user_id'];

$db = new Database();
$conn = $db->getConnection();

// Get user's earned achievements
$stmt = $conn->prepare("SELECT a.*, ua.earned_at 
                        FROM user_achievements ua 
                        JOIN achievements a ON ua.achievement_id = a.achievement_id 
                        WHERE ua.user_id = ? 
                        ORDER BY ua.earned_at DESC");
$stmt->bind_param("i", $user_id);
$stmt->execute();
$earned_achievements = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
$stmt->close();

// Get all available achievements
$stmt = $conn->prepare("SELECT * FROM achievements ORDER BY badge_type, badge_level");
$stmt->execute();
$all_achievements = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
$stmt->close();

// Get user's streaks
$stmt = $conn->prepare("SELECT * FROM streaks WHERE user_id = ?");
$stmt->bind_param("i", $user_id);
$stmt->execute();
$streaks = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
$stmt->close();

// Organize streaks by type
$streak_data = [];
foreach($streaks as $streak) {
    $streak_data[$streak['streak_type']] = $streak;
}

$db->closeConnection();

// Badge level colors
$badge_colors = [
    'bronze' => '#cd7f32',
    'silver' => '#c0c0c0',
    'gold' => '#ffd700',
    'platinum' => '#e5e4e2'
];

// Badge type icons
$badge_icons = [
    'weight_milestone' => 'fa-weight',
    'consistency' => 'fa-calendar-check',
    'strength' => 'fa-dumbbell',
    'nutrition' => 'fa-apple-alt',
    'special' => 'fa-star'
];

$additionalCSS = '<link rel="stylesheet" href="' . SITE_URL . 'assets/css/dashboard.css">
<style>
.achievement-badge {
    text-align: center;
    padding: 2rem 1rem;
    border-radius: var(--radius-lg);
    transition: var(--transition-base);
    position: relative;
    overflow: hidden;
}

.achievement-badge.locked {
    opacity: 0.5;
    filter: grayscale(100%);
}

.achievement-badge:not(.locked):hover {
    transform: translateY(-5px);
    box-shadow: var(--shadow-xl);
}

.badge-icon {
    font-size: 3rem;
    margin-bottom: 1rem;
}

.badge-glow {
    position: absolute;
    top: -50%;
    left: -50%;
    width: 200%;
    height: 200%;
    background: radial-gradient(circle, rgba(255,255,255,0.3) 0%, transparent 70%);
    opacity: 0;
    transition: opacity 0.3s;
}

.achievement-badge:hover .badge-glow {
    opacity: 1;
}

.streak-card {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    border-radius: var(--radius-lg);
    padding: 1.5rem;
    text-align: center;
}
</style>';

require_once '../includes/header.php';
require_once '../includes/navbar.php';
?>

<div class="container py-4">
    <div class="row">
        <div class="col-md-3">
            <?php include 'sidebar.php'; ?>
        </div>
        
        <div class="col-md-9">
            <h2 class="mb-4"><i class="fas fa-trophy"></i> Achievements & Badges</h2>
            
            <?php displayMessage(); ?>
            
            <!-- Achievement Summary -->
            <div class="row g-3 mb-4">
                <div class="col-md-3">
                    <div class="stat-card purple">
                        <div class="stat-icon">
                            <i class="fas fa-trophy"></i>
                        </div>
                        <div class="stat-value"><?php echo count($earned_achievements); ?></div>
                        <div class="stat-label">Badges Earned</div>
                    </div>
                </div>
                
                <div class="col-md-3">
                    <div class="stat-card green">
                        <div class="stat-icon">
                            <i class="fas fa-fire"></i>
                        </div>
                        <div class="stat-value">
                            <?php echo $streak_data['workout']['current_streak'] ?? 0; ?>
                        </div>
                        <div class="stat-label">Workout Streak</div>
                    </div>
                </div>
                
                <div class="col-md-3">
                    <div class="stat-card orange">
                        <div class="stat-icon">
                            <i class="fas fa-crown"></i>
                        </div>
                        <div class="stat-value">
                            <?php echo $streak_data['workout']['longest_streak'] ?? 0; ?>
                        </div>
                        <div class="stat-label">Longest Streak</div>
                    </div>
                </div>
                
                <div class="col-md-3">
                    <div class="stat-card blue">
                        <div class="stat-icon">
                            <i class="fas fa-percentage"></i>
                        </div>
                        <div class="stat-value">
                            <?php echo count($all_achievements) > 0 ? round((count($earned_achievements) / count($all_achievements)) * 100) : 0; ?>%
                        </div>
                        <div class="stat-label">Completion</div>
                    </div>
                </div>
            </div>
            
            <!-- Current Streaks -->
            <div class="card mb-4">
                <div class="card-header">
                    <h5 class="mb-0"><i class="fas fa-fire"></i> Your Streaks</h5>
                </div>
                <div class="card-body">
                    <div class="row g-3">
                        <?php
                        $streak_types = [
                            'workout' => ['name' => 'Workout', 'icon' => 'fa-dumbbell', 'color' => '#667eea'],
                            'nutrition' => ['name' => 'Nutrition', 'icon' => 'fa-utensils', 'color' => '#11998e'],
                            'water' => ['name' => 'Hydration', 'icon' => 'fa-tint', 'color' => '#4facfe'],
                            'sleep' => ['name' => 'Sleep', 'icon' => 'fa-moon', 'color' => '#f093fb']
                        ];
                        
                        foreach($streak_types as $type => $info):
                            $streak = $streak_data[$type] ?? ['current_streak' => 0, 'longest_streak' => 0];
                        ?>
                            <div class="col-md-3">
                                <div class="streak-card" style="background: linear-gradient(135deg, <?php echo $info['color']; ?> 0%, <?php echo $info['color']; ?>dd 100%);">
                                    <i class="fas <?php echo $info['icon']; ?> fa-2x mb-2"></i>
                                    <h3 class="mb-0"><?php echo $streak['current_streak']; ?></h3>
                                    <p class="mb-1"><?php echo $info['name']; ?> Streak</p>
                                    <small class="opacity-75">Best: <?php echo $streak['longest_streak']; ?> days</small>
                                </div>
                            </div>
                        <?php endforeach; ?>
                    </div>
                </div>
            </div>
            
            <!-- Achievements Grid -->
            <div class="card">
                <div class="card-header">
                    <h5 class="mb-0"><i class="fas fa-medal"></i> All Achievements</h5>
                </div>
                <div class="card-body">
                    <?php
                    // Group achievements by type
                    $grouped_achievements = [];
                    foreach($all_achievements as $achievement) {
                        $grouped_achievements[$achievement['badge_type']][] = $achievement;
                    }
                    
                    // Check if user has earned each achievement
                    $earned_ids = array_column($earned_achievements, 'achievement_id');
                    
                    foreach($grouped_achievements as $type => $achievements):
                    ?>
                        <h6 class="text-primary mb-3 mt-4">
                            <i class="fas <?php echo $badge_icons[$type]; ?>"></i>
                            <?php echo ucwords(str_replace('_', ' ', $type)); ?> Achievements
                        </h6>
                        
                        <div class="row g-3 mb-4">
                            <?php foreach($achievements as $achievement): 
                                $is_earned = in_array($achievement['achievement_id'], $earned_ids);
                                $earned_data = null;
                                if($is_earned) {
                                    foreach($earned_achievements as $ea) {
                                        if($ea['achievement_id'] == $achievement['achievement_id']) {
                                            $earned_data = $ea;
                                            break;
                                        }
                                    }
                                }
                            ?>
                                <div class="col-md-3 col-sm-6">
                                    <div class="achievement-badge <?php echo !$is_earned ? 'locked' : ''; ?>" 
                                         style="background: <?php echo $badge_colors[$achievement['badge_level']]; ?>20; border: 2px solid <?php echo $badge_colors[$achievement['badge_level']]; ?>;">
                                        <div class="badge-glow"></div>
                                        <div class="badge-icon" style="color: <?php echo $badge_colors[$achievement['badge_level']]; ?>;">
                                            <?php if($is_earned): ?>
                                                <i class="fas fa-trophy"></i>
                                            <?php else: ?>
                                                <i class="fas fa-lock"></i>
                                            <?php endif; ?>
                                        </div>
                                        <h6 class="mb-2"><?php echo htmlspecialchars($achievement['achievement_name']); ?></h6>
                                        <p class="text-muted small mb-2">
                                            <?php echo htmlspecialchars($achievement['description']); ?>
                                        </p>
                                        <span class="badge" style="background: <?php echo $badge_colors[$achievement['badge_level']]; ?>;">
                                            <?php echo ucfirst($achievement['badge_level']); ?>
                                        </span>
                                        <?php if($is_earned && $earned_data): ?>
                                            <div class="mt-2">
                                                <small class="text-success">
                                                    <i class="fas fa-check-circle"></i>
                                                    Earned: <?php echo date('M d, Y', strtotime($earned_data['earned_at'])); ?>
                                                </small>
                                            </div>
                                        <?php else: ?>
                                            <div class="mt-2">
                                                <small class="text-muted">
                                                    Requirement: <?php echo $achievement['requirement_value']; ?>
                                                </small>
                                            </div>
                                        <?php endif; ?>
                                    </div>
                                </div>
                            <?php endforeach; ?>
                        </div>
                    <?php endforeach; ?>
                </div>
            </div>
            
            <!-- Recent Achievements -->
            <?php if(count($earned_achievements) > 0): ?>
                <div class="card mt-4">
                    <div class="card-header">
                        <h5 class="mb-0"><i class="fas fa-history"></i> Recent Achievements</h5>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table table-striped">
                                <thead>
                                    <tr>
                                        <th>Achievement</th>
                                        <th>Type</th>
                                        <th>Level</th>
                                        <th>Earned On</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <?php foreach(array_slice($earned_achievements, 0, 10) as $achievement): ?>
                                        <tr>
                                            <td>
                                                <i class="fas fa-trophy text-warning"></i>
                                                <strong><?php echo htmlspecialchars($achievement['achievement_name']); ?></strong>
                                                <br>
                                                <small class="text-muted"><?php echo htmlspecialchars($achievement['description']); ?></small>
                                            </td>
                                            <td>
                                                <span class="badge bg-info">
                                                    <?php echo ucwords(str_replace('_', ' ', $achievement['badge_type'])); ?>
                                                </span>
                                            </td>
                                            <td>
                                                <span class="badge" style="background: <?php echo $badge_colors[$achievement['badge_level']]; ?>;">
                                                    <?php echo ucfirst($achievement['badge_level']); ?>
                                                </span>
                                            </td>
                                            <td><?php echo date('M d, Y - h:i A', strtotime($achievement['earned_at'])); ?></td>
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