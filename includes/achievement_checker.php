<?php
// Function to check and award achievements
function checkAndAwardAchievements($user_id, $conn) {
    // Check First BMI Record
    $stmt = $conn->prepare("SELECT COUNT(*) as count FROM bmi_records WHERE user_id = ?");
    $stmt->bind_param("i", $user_id);
    $stmt->execute();
    $bmi_count = $stmt->get_result()->fetch_assoc()['count'];
    $stmt->close();
    
    if($bmi_count == 1) {
        awardAchievement($user_id, 1, $conn); // Achievement ID 1: First BMI Record
    } elseif($bmi_count == 5) {
        awardAchievement($user_id, 2, $conn); // Achievement ID 2: 5 BMI Records
    }
    
    // Check First Workout
    $stmt = $conn->prepare("SELECT COUNT(*) as count FROM workout_tracker WHERE user_id = ?");
    $stmt->bind_param("i", $user_id);
    $stmt->execute();
    $workout_count = $stmt->get_result()->fetch_assoc()['count'];
    $stmt->close();
    
    if($workout_count == 1) {
        awardAchievement($user_id, 9, $conn); // Achievement ID 9: First Workout
    } elseif($workout_count == 10) {
        awardAchievement($user_id, 10, $conn); // Achievement ID 10: 10 Workouts
    }
    
    // Check 7-Day Streak
    $stmt = $conn->prepare("SELECT current_streak FROM streaks WHERE user_id = ? AND streak_type = 'workout'");
    $stmt->bind_param("i", $user_id);
    $stmt->execute();
    $streak_result = $stmt->get_result()->fetch_assoc();
    $stmt->close();
    
    if($streak_result && $streak_result['current_streak'] >= 7) {
        awardAchievement($user_id, 5, $conn); // Achievement ID 5: 7-Day Streak
    }
}

function awardAchievement($user_id, $achievement_id, $conn) {
    // Check if already awarded
    $stmt = $conn->prepare("SELECT * FROM user_achievements WHERE user_id = ? AND achievement_id = ?");
    $stmt->bind_param("ii", $user_id, $achievement_id);
    $stmt->execute();
    $exists = $stmt->get_result()->num_rows > 0;
    $stmt->close();
    
    if(!$exists) {
        $stmt = $conn->prepare("INSERT INTO user_achievements (user_id, achievement_id) VALUES (?, ?)");
        $stmt->bind_param("ii", $user_id, $achievement_id);
        $stmt->execute();
        $stmt->close();
        return true;
    }
    return false;
}
?>