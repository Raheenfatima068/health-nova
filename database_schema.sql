-- Database: health_nova

CREATE DATABASE IF NOT EXISTS health_nova;
USE health_nova;

-- Table 1: Users
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    date_of_birth DATE,
    gender ENUM('male', 'female', 'other'),
    profile_picture VARCHAR(255) DEFAULT 'default-avatar.png',
    email_verified TINYINT(1) DEFAULT 0,
    verification_token VARCHAR(255),
    reset_token VARCHAR(255),
    reset_token_expiry DATETIME,
    is_active TINYINT(1) DEFAULT 1,
    failed_login_attempts INT DEFAULT 0,
    lockout_until DATETIME,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    last_login DATETIME,
    INDEX idx_email (email),
    INDEX idx_verification (verification_token)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table 2: Admin
CREATE TABLE admin (
    admin_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    full_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login DATETIME,
    INDEX idx_username (username)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Insert default admin (password: Admin@123)
INSERT INTO admin (username, email, password, full_name) VALUES 
('admin', 'admin@healthnova.com', '$2y$12$LQv3c1yycMGcxXN.eqxjqOM8OZr3eBvXqN3gCKJdXlHV2n9xPa8GC', 'System Administrator');

-- Table 3: User Profile Details
CREATE TABLE user_profiles (
    profile_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    height DECIMAL(5,2), -- in cm
    weight DECIMAL(5,2), -- in kg
    activity_level ENUM('sedentary', 'light', 'moderate', 'very_active', 'extra_active') DEFAULT 'moderate',
    health_goal ENUM('lose_weight', 'gain_weight', 'maintain', 'build_muscle') DEFAULT 'maintain',
    allergies TEXT, -- comma-separated
    medical_conditions TEXT,
    dietary_preference ENUM('non_vegetarian', 'vegetarian', 'vegan', 'pescatarian') DEFAULT 'non_vegetarian',
    water_goal INT DEFAULT 8, -- cups
    step_goal INT DEFAULT 10000,
    sleep_goal DECIMAL(3,1) DEFAULT 8.0, -- hours
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    INDEX idx_user (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table 4: BMI Records
CREATE TABLE bmi_records (
    bmi_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    height DECIMAL(5,2) NOT NULL,
    weight DECIMAL(5,2) NOT NULL,
    age INT NOT NULL,
    bmi_value DECIMAL(4,2) NOT NULL,
    bmi_category ENUM('underweight', 'normal', 'overweight', 'obese') NOT NULL,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    INDEX idx_user_date (user_id, recorded_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table 5: Diet Plans
CREATE TABLE diet_plans (
    diet_id INT AUTO_INCREMENT PRIMARY KEY,
    plan_name VARCHAR(100) NOT NULL,
    description TEXT,
    bmi_category ENUM('underweight', 'normal', 'overweight', 'obese'),
    goal_type ENUM('lose_weight', 'gain_weight', 'maintain', 'build_muscle'),
    dietary_type ENUM('non_vegetarian', 'vegetarian', 'vegan', 'pescatarian'),
    calories_min INT,
    calories_max INT,
    protein_grams INT,
    carbs_grams INT,
    fats_grams INT,
    is_active TINYINT(1) DEFAULT 1,
    created_by INT, -- admin_id
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_category (bmi_category, goal_type)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table 6: Meal Plans
CREATE TABLE meal_plans (
    meal_id INT AUTO_INCREMENT PRIMARY KEY,
    diet_id INT NOT NULL,
    day_of_week TINYINT(1), -- 1=Monday, 7=Sunday, NULL=any day
    meal_type ENUM('breakfast', 'lunch', 'dinner', 'snack_1', 'snack_2') NOT NULL,
    meal_name VARCHAR(150) NOT NULL,
    ingredients TEXT,
    instructions TEXT,
    calories INT,
    protein DECIMAL(5,2),
    carbs DECIMAL(5,2),
    fats DECIMAL(5,2),
    preparation_time INT, -- minutes
    FOREIGN KEY (diet_id) REFERENCES diet_plans(diet_id) ON DELETE CASCADE,
    INDEX idx_diet (diet_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table 7: Exercises
CREATE TABLE exercises (
    exercise_id INT AUTO_INCREMENT PRIMARY KEY,
    exercise_name VARCHAR(150) NOT NULL,
    description TEXT,
    category ENUM('cardio', 'strength', 'flexibility', 'sports') NOT NULL,
    difficulty ENUM('beginner', 'intermediate', 'advanced') NOT NULL,
    equipment_needed VARCHAR(255),
    met_value DECIMAL(4,2), -- Metabolic Equivalent
    calories_per_minute DECIMAL(5,2),
    duration_minutes INT,
    sets INT,
    reps INT,
    video_url VARCHAR(255),
    image_url VARCHAR(255),
    instructions TEXT,
    target_muscles VARCHAR(255),
    bmi_category ENUM('underweight', 'normal', 'overweight', 'obese', 'all') DEFAULT 'all',
    is_active TINYINT(1) DEFAULT 1,
    created_by INT, -- admin_id
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_category (category, difficulty)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table 8: Workout Tracker
CREATE TABLE workout_tracker (
    workout_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    exercise_id INT NOT NULL,
    workout_date DATE NOT NULL,
    sets_completed INT,
    reps_completed INT,
    weight_used DECIMAL(5,2), -- kg
    duration_minutes INT,
    calories_burned INT,
    notes TEXT,
    is_completed TINYINT(1) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (exercise_id) REFERENCES exercises(exercise_id) ON DELETE CASCADE,
    INDEX idx_user_date (user_id, workout_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table 9: Daily Health Tracking
CREATE TABLE health_tracking (
    tracking_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    tracking_date DATE NOT NULL,
    weight DECIMAL(5,2),
    water_intake INT DEFAULT 0, -- cups
    steps_count INT DEFAULT 0,
    sleep_hours DECIMAL(3,1),
    sleep_quality TINYINT(1), -- 1-5 rating
    bedtime TIME,
    wake_time TIME,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    UNIQUE KEY unique_user_date (user_id, tracking_date),
    INDEX idx_user_date (user_id, tracking_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table 10: Goals
CREATE TABLE goals (
    goal_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    goal_type ENUM('weight_loss', 'weight_gain', 'muscle_gain', 'fitness', 'custom') NOT NULL,
    goal_name VARCHAR(150),
    current_value DECIMAL(6,2),
    target_value DECIMAL(6,2) NOT NULL,
    unit VARCHAR(20), -- kg, lbs, etc.
    start_date DATE NOT NULL,
    target_date DATE NOT NULL,
    progress_percentage DECIMAL(5,2) DEFAULT 0,
    is_achieved TINYINT(1) DEFAULT 0,
    achieved_date DATE,
    is_active TINYINT(1) DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    INDEX idx_user_active (user_id, is_active)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table 11: Achievements
CREATE TABLE achievements (
    achievement_id INT AUTO_INCREMENT PRIMARY KEY,
    achievement_name VARCHAR(100) NOT NULL,
    description TEXT,
    badge_type ENUM('weight_milestone', 'consistency', 'strength', 'nutrition', 'special') NOT NULL,
    badge_level ENUM('bronze', 'silver', 'gold', 'platinum') NOT NULL,
    badge_icon VARCHAR(255),
    requirement_value INT, -- e.g., 7 for 7-day streak
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table 12: User Achievements
CREATE TABLE user_achievements (
    user_achievement_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    achievement_id INT NOT NULL,
    earned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (achievement_id) REFERENCES achievements(achievement_id) ON DELETE CASCADE,
    UNIQUE KEY unique_user_achievement (user_id, achievement_id),
    INDEX idx_user (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table 13: Streaks
CREATE TABLE streaks (
    streak_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    streak_type ENUM('workout', 'nutrition', 'water', 'sleep') NOT NULL,
    current_streak INT DEFAULT 0,
    longest_streak INT DEFAULT 0,
    last_activity_date DATE,
    freeze_available TINYINT(1) DEFAULT 1,
    freeze_used_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    UNIQUE KEY unique_user_streak (user_id, streak_type)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table 14: Notifications
CREATE TABLE notifications (
    notification_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    notification_type ENUM('water_reminder', 'workout_reminder', 'goal_update', 'achievement', 'motivational') NOT NULL,
    title VARCHAR(150) NOT NULL,
    message TEXT NOT NULL,
    is_read TINYINT(1) DEFAULT 0,
    scheduled_for DATETIME,
    sent_at DATETIME,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    INDEX idx_user_unread (user_id, is_read)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Table 15: Activity Log (for admin monitoring)
CREATE TABLE activity_log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    admin_id INT,
    action VARCHAR(255) NOT NULL,
    table_affected VARCHAR(50),
    record_id INT,
    ip_address VARCHAR(45),
    user_agent TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_user (user_id),
    INDEX idx_date (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;