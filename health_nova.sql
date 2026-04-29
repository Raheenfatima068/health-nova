-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 29, 2026 at 11:00 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `health_nova`
--

-- --------------------------------------------------------

--
-- Table structure for table `achievements`
--

CREATE TABLE `achievements` (
  `achievement_id` int(11) NOT NULL,
  `achievement_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `badge_type` enum('weight_milestone','consistency','strength','nutrition','special') NOT NULL,
  `badge_level` enum('bronze','silver','gold','platinum') NOT NULL,
  `badge_icon` varchar(255) DEFAULT NULL,
  `requirement_value` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `achievements`
--

INSERT INTO `achievements` (`achievement_id`, `achievement_name`, `description`, `badge_type`, `badge_level`, `badge_icon`, `requirement_value`, `created_at`) VALUES
(1, 'First BMI Record', 'Recorded your first BMI measurement', 'weight_milestone', 'bronze', NULL, 1, '2026-04-29 04:31:39'),
(2, '5 BMI Records', 'Tracked BMI 5 times', 'weight_milestone', 'bronze', NULL, 5, '2026-04-29 04:31:39'),
(3, '10 BMI Records', 'Tracked BMI 10 times', 'weight_milestone', 'silver', NULL, 10, '2026-04-29 04:31:39'),
(4, 'Weight Goal Achiever', 'Reached your weight goal', 'weight_milestone', 'gold', NULL, 1, '2026-04-29 04:31:39'),
(5, '5 kg Lost', 'Lost 5 kg from starting weight', 'weight_milestone', 'silver', NULL, 5, '2026-04-29 04:31:39'),
(6, '10 kg Lost', 'Lost 10 kg from starting weight', 'weight_milestone', 'platinum', NULL, 10, '2026-04-29 04:31:39'),
(7, '5 kg Gained', 'Gained 5 kg of healthy weight', 'weight_milestone', 'silver', NULL, 5, '2026-04-29 04:31:39'),
(8, '7-Day Streak', 'Logged health data for 7 consecutive days', 'consistency', 'bronze', NULL, 7, '2026-04-29 04:31:39'),
(9, '30-Day Streak', 'Logged health data for 30 consecutive days', 'consistency', 'silver', NULL, 30, '2026-04-29 04:31:39'),
(10, '100-Day Streak', 'Logged health data for 100 consecutive days', 'consistency', 'gold', NULL, 100, '2026-04-29 04:31:39'),
(11, '365-Day Warrior', 'Logged health data for a full year', 'consistency', 'platinum', NULL, 365, '2026-04-29 04:31:39'),
(12, 'First Workout', 'Completed your first workout', 'strength', 'bronze', NULL, 1, '2026-04-29 04:31:39'),
(13, '10 Workouts', 'Completed 10 workouts', 'strength', 'bronze', NULL, 10, '2026-04-29 04:31:39'),
(14, '50 Workouts', 'Completed 50 workouts', 'strength', 'silver', NULL, 50, '2026-04-29 04:31:39'),
(15, '100 Workouts Strong', 'Completed 100 workouts', 'strength', 'gold', NULL, 100, '2026-04-29 04:31:39'),
(16, 'Water Warrior', 'Met water intake goal for 7 days', 'nutrition', 'bronze', NULL, 7, '2026-04-29 04:31:39'),
(17, 'Hydration Hero', 'Met water intake goal for 30 days', 'nutrition', 'silver', NULL, 30, '2026-04-29 04:31:39'),
(18, 'Nutrition Novice', 'Followed a diet plan for 7 days', 'nutrition', 'bronze', NULL, 7, '2026-04-29 04:31:39'),
(19, 'Meal Master', 'Followed a diet plan for 30 days', 'nutrition', 'gold', NULL, 30, '2026-04-29 04:31:39'),
(20, 'Early Bird', 'Logged activity before 7 AM', 'special', 'bronze', NULL, 1, '2026-04-29 04:31:39'),
(21, 'Night Owl', 'Logged workout after 9 PM', 'special', 'bronze', NULL, 1, '2026-04-29 04:31:39'),
(22, 'Weekend Warrior', 'Maintained routine over weekend', 'special', 'silver', NULL, 2, '2026-04-29 04:31:39'),
(23, 'Health Nova Champion', 'Used all features of the app', 'special', 'platinum', NULL, 1, '2026-04-29 04:31:39');

-- --------------------------------------------------------

--
-- Table structure for table `activity_log`
--

CREATE TABLE `activity_log` (
  `log_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `admin_id` int(11) DEFAULT NULL,
  `action` varchar(255) NOT NULL,
  `table_affected` varchar(50) DEFAULT NULL,
  `record_id` int(11) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `activity_log`
--

INSERT INTO `activity_log` (`log_id`, `user_id`, `admin_id`, `action`, `table_affected`, `record_id`, `ip_address`, `user_agent`, `created_at`) VALUES
(1, 1, NULL, 'User Login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-07 10:14:18'),
(2, 1, NULL, 'User Logout', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-07 10:20:56'),
(3, NULL, 2, 'Admin Login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-07 10:21:53'),
(4, 1, NULL, 'User Login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-07 10:23:49'),
(5, 1, NULL, 'User Logout', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-07 10:24:23'),
(6, NULL, 2, 'Admin Login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-07 10:24:44'),
(7, 1, NULL, 'User Login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-12 06:41:01'),
(8, 1, NULL, 'User Login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-12 12:51:02'),
(9, 1, NULL, 'User Login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-13 09:52:02'),
(10, 2, NULL, 'User Login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-14 09:33:04'),
(11, 2, NULL, 'User Logout', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-14 09:34:40'),
(12, NULL, 2, 'Admin Login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-14 10:22:45'),
(13, 1, NULL, 'User Login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-15 06:04:33'),
(14, 1, NULL, 'User Logout', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-15 06:05:22'),
(15, 1, NULL, 'User Login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-15 06:05:58'),
(16, 1, NULL, 'User Logout', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-15 06:24:18'),
(17, NULL, 2, 'Admin Login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-15 06:24:27'),
(18, NULL, 2, 'Admin Logout', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', '2026-04-15 06:30:25'),
(19, 1, NULL, 'User Login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-28 15:31:21'),
(20, 1, NULL, 'User Login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-29 04:32:37'),
(21, 1, NULL, 'User Login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', '2026-04-29 08:47:06');

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `admin_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `last_login` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`admin_id`, `username`, `email`, `password`, `full_name`, `created_at`, `last_login`) VALUES
(2, 'admin', 'admin@healthnova.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'System Administrator', '2026-04-07 10:19:11', '2026-04-15 11:24:26');

-- --------------------------------------------------------

--
-- Table structure for table `bmi_records`
--

CREATE TABLE `bmi_records` (
  `bmi_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `height` decimal(5,2) NOT NULL,
  `weight` decimal(5,2) NOT NULL,
  `age` int(11) NOT NULL,
  `bmi_value` decimal(4,2) NOT NULL,
  `bmi_category` enum('underweight','normal','overweight','obese') NOT NULL,
  `recorded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bmi_records`
--

INSERT INTO `bmi_records` (`bmi_id`, `user_id`, `height`, `weight`, `age`, `bmi_value`, `bmi_category`, `recorded_at`) VALUES
(1, 1, 167.64, 49.00, 20, 17.44, 'underweight', '2026-04-12 06:48:04'),
(2, 1, 172.72, 52.00, 23, 17.43, 'underweight', '2026-04-12 06:49:41'),
(3, 1, 162.56, 53.00, 20, 20.06, 'normal', '2026-04-13 09:53:11'),
(4, 2, 153.00, 47.00, 19, 20.08, 'normal', '2026-04-14 09:33:56');

-- --------------------------------------------------------

--
-- Table structure for table `diet_plans`
--

CREATE TABLE `diet_plans` (
  `diet_id` int(11) NOT NULL,
  `plan_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `bmi_category` enum('underweight','normal','overweight','obese') DEFAULT NULL,
  `goal_type` enum('lose_weight','gain_weight','maintain','build_muscle') DEFAULT NULL,
  `dietary_type` enum('non_vegetarian','vegetarian','vegan','pescatarian') DEFAULT NULL,
  `calories_min` int(11) DEFAULT NULL,
  `calories_max` int(11) DEFAULT NULL,
  `protein_grams` int(11) DEFAULT NULL,
  `carbs_grams` int(11) DEFAULT NULL,
  `fats_grams` int(11) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `diet_plans`
--

INSERT INTO `diet_plans` (`diet_id`, `plan_name`, `description`, `bmi_category`, `goal_type`, `dietary_type`, `calories_min`, `calories_max`, `protein_grams`, `carbs_grams`, `fats_grams`, `is_active`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 'Healthy Weight Gain', 'High-calorie nutrient-rich plan with lean meats to gain weight healthily', 'underweight', 'gain_weight', 'non_vegetarian', 2600, 3100, 155, 360, 85, 1, 1, '2026-04-29 04:31:36', '2026-04-29 04:31:36'),
(2, 'Vegetarian Weight Gain', 'Calorie-dense plant-based meals with dairy and eggs to build healthy weight', 'underweight', 'gain_weight', 'vegetarian', 2500, 3000, 130, 370, 80, 1, 1, '2026-04-29 04:31:36', '2026-04-29 04:31:36'),
(3, 'Vegan Bulking Plan', 'Whole-food plant-based high-calorie plan using legumes, nuts and grains', 'underweight', 'gain_weight', 'vegan', 2400, 2900, 120, 375, 75, 1, 1, '2026-04-29 04:31:36', '2026-04-29 04:31:36'),
(4, 'Pescatarian Weight Gain', 'Fish and seafood based calorie-surplus plan for healthy weight gain', 'underweight', 'gain_weight', 'pescatarian', 2500, 3000, 145, 355, 80, 1, 1, '2026-04-29 04:31:36', '2026-04-29 04:31:36'),
(5, 'Balanced Maintenance', 'Balanced non-veg meals to maintain your ideal weight and energy levels', 'normal', 'maintain', 'non_vegetarian', 2000, 2200, 125, 255, 62, 1, 1, '2026-04-29 04:31:36', '2026-04-29 04:31:36'),
(6, 'Vegetarian Balanced', 'Well-rounded vegetarian meals with complete proteins for maintenance', 'normal', 'maintain', 'vegetarian', 1900, 2100, 95, 248, 58, 1, 1, '2026-04-29 04:31:36', '2026-04-29 04:31:36'),
(7, 'Vegan Balanced', 'Whole-plant balanced meals with diverse nutrients for weight maintenance', 'normal', 'maintain', 'vegan', 1850, 2050, 88, 252, 55, 1, 1, '2026-04-29 04:31:36', '2026-04-29 04:31:36'),
(8, 'Pescatarian Balanced', 'Seafood-rich balanced plan for optimal weight maintenance', 'normal', 'maintain', 'pescatarian', 2000, 2200, 120, 245, 60, 1, 1, '2026-04-29 04:31:36', '2026-04-29 04:31:36'),
(9, 'Muscle Building', 'High-protein plan with complex carbs to support muscle growth', 'normal', 'build_muscle', 'non_vegetarian', 2500, 2900, 185, 285, 72, 1, 1, '2026-04-29 04:31:36', '2026-04-29 04:31:36'),
(10, 'Vegetarian Muscle Building', 'Plant protein-rich plan with dairy and eggs for muscle development', 'normal', 'build_muscle', 'vegetarian', 2400, 2800, 165, 280, 68, 1, 1, '2026-04-29 04:31:36', '2026-04-29 04:31:36'),
(11, 'Weight Loss - Non Veg', 'Calorie-controlled lean protein meals for sustainable fat loss', 'overweight', 'lose_weight', 'non_vegetarian', 1500, 1800, 108, 155, 52, 1, 1, '2026-04-29 04:31:36', '2026-04-29 04:31:36'),
(12, 'Weight Loss - Vegetarian', 'Calorie-controlled vegetarian meals high in fibre to support fat loss', 'overweight', 'lose_weight', 'vegetarian', 1450, 1750, 90, 158, 48, 1, 1, '2026-04-29 04:31:36', '2026-04-29 04:31:36'),
(13, 'Weight Loss - Vegan', 'Whole plant foods, high fibre, low calorie for effective fat loss', 'overweight', 'lose_weight', 'vegan', 1400, 1700, 85, 162, 44, 1, 1, '2026-04-29 04:31:36', '2026-04-29 04:31:36'),
(14, 'Weight Loss - Pescatarian', 'Lean fish and vegetable focused calorie-deficit plan', 'overweight', 'lose_weight', 'pescatarian', 1500, 1750, 105, 150, 50, 1, 1, '2026-04-29 04:31:36', '2026-04-29 04:31:36'),
(15, 'Low-Carb Fat Loss', 'High protein, low carb plan for significant calorie deficit and fat loss', 'obese', 'lose_weight', 'non_vegetarian', 1350, 1600, 125, 80, 72, 1, 1, '2026-04-29 04:31:36', '2026-04-29 04:31:36'),
(16, 'Low-Carb Vegetarian', 'Low-carb vegetarian plan with protein-rich eggs and dairy for fat loss', 'obese', 'lose_weight', 'vegetarian', 1300, 1550, 100, 85, 65, 1, 1, '2026-04-29 04:31:36', '2026-04-29 04:31:36');

-- --------------------------------------------------------

--
-- Table structure for table `exercises`
--

CREATE TABLE `exercises` (
  `exercise_id` int(11) NOT NULL,
  `exercise_name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `category` enum('cardio','strength','flexibility','sports') NOT NULL,
  `difficulty` enum('beginner','intermediate','advanced') NOT NULL,
  `equipment_needed` varchar(255) DEFAULT NULL,
  `met_value` decimal(4,2) DEFAULT NULL,
  `calories_per_minute` decimal(5,2) DEFAULT NULL,
  `duration_minutes` int(11) DEFAULT NULL,
  `sets` int(11) DEFAULT NULL,
  `reps` int(11) DEFAULT NULL,
  `video_url` varchar(255) DEFAULT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `instructions` text DEFAULT NULL,
  `target_muscles` varchar(255) DEFAULT NULL,
  `bmi_category` enum('underweight','normal','overweight','obese','all') DEFAULT 'all',
  `is_active` tinyint(1) DEFAULT 1,
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `exercises`
--

INSERT INTO `exercises` (`exercise_id`, `exercise_name`, `description`, `category`, `difficulty`, `equipment_needed`, `met_value`, `calories_per_minute`, `duration_minutes`, `sets`, `reps`, `video_url`, `image_url`, `instructions`, `target_muscles`, `bmi_category`, `is_active`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 'Brisk Walking', 'Low-impact cardio for all fitness levels', 'cardio', 'beginner', 'None', 3.50, 4.50, 30, 1, 0, NULL, NULL, '1. Stand tall, engage core\n2. Swing arms naturally\n3. Walk at 5-6 km/h\n4. Breathe rhythmically', 'Legs, Cardiovascular', 'all', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(2, 'Slow Walking', 'Very gentle cardio for beginners and obese individuals', 'cardio', 'beginner', 'None', 2.50, 3.00, 20, 1, 0, NULL, NULL, '1. Walk at a comfortable pace\n2. Focus on posture\n3. Breathe deeply', 'Legs, Cardiovascular', 'obese', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(3, 'Water Aerobics', 'Low joint impact cardio in water, ideal for high BMI', 'cardio', 'beginner', 'Swimming pool', 4.00, 5.00, 30, 1, 0, NULL, NULL, '1. Join a water aerobics class or follow routine\n2. Focus on controlled movements\n3. Stay hydrated', 'Full body, Cardiovascular', 'obese', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(4, 'Jogging', 'Moderate intensity cardiovascular exercise', 'cardio', 'intermediate', 'Running shoes', 7.00, 8.50, 25, 1, 0, NULL, NULL, '1. Warm up with 5 min walk\n2. Maintain steady conversational pace\n3. Land mid-foot\n4. Cool down', 'Legs, Cardiovascular, Core', 'all', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(5, 'Running', 'High intensity cardio for fit individuals', 'cardio', 'advanced', 'Running shoes', 9.80, 11.00, 20, 1, 0, NULL, NULL, '1. Dynamic warm-up\n2. Maintain proper form\n3. Control breathing\n4. Stretch after', 'Legs, Core, Cardiovascular', 'normal', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(6, 'Cycling', 'Steady-state cardio on bike or stationary bike', 'cardio', 'intermediate', 'Bicycle or stationary', 6.80, 8.00, 30, 1, 0, NULL, NULL, '1. Set seat to hip height\n2. Keep smooth cadence\n3. Alternate gears\n4. Hydrate', 'Legs, Cardiovascular', 'all', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(7, 'Stationary Bike Low', 'Very gentle cycling for high BMI beginners', 'cardio', 'beginner', 'Stationary bike', 3.50, 4.50, 20, 1, 0, NULL, NULL, '1. Set to lowest resistance\n2. Sit comfortably upright\n3. Pedal slowly and steadily', 'Legs, Cardiovascular', 'obese', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(8, 'Jump Rope', 'High-intensity cardio for normal weight individuals', 'cardio', 'intermediate', 'Jump rope', 11.00, 12.00, 15, 3, 100, NULL, NULL, '1. Use proper rope length\n2. Jump on balls of feet\n3. Keep elbows close\n4. Start with slow pace', 'Legs, Shoulders, Cardiovascular', 'normal', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(9, 'Swimming', 'Full body low-impact cardio, excellent for all BMI levels', 'cardio', 'intermediate', 'Swimming pool', 8.00, 10.00, 30, 1, 0, NULL, NULL, '1. Warm up with easy lap\n2. Focus on breathing\n3. Maintain form\n4. Increase distance gradually', 'Full body, Cardiovascular', 'all', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(10, 'Elliptical Trainer', 'Low-impact cardio with upper and lower body movement', 'cardio', 'beginner', 'Elliptical machine', 5.00, 6.00, 25, 1, 0, NULL, NULL, '1. Set low resistance first\n2. Keep upright posture\n3. Push and pull handles\n4. Increase resistance slowly', 'Full body, Cardiovascular', 'overweight', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(11, 'Rowing Machine', 'Full body cardio with low joint impact', 'cardio', 'intermediate', 'Rowing machine', 7.00, 8.50, 20, 1, 0, NULL, NULL, '1. Strap feet in\n2. Drive with legs first\n3. Pull handle to chest\n4. Maintain steady pace', 'Back, Arms, Legs, Core', 'all', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(12, 'HIIT Cardio', 'High intensity intervals for maximum calorie burn', 'cardio', 'advanced', 'None', 10.00, 12.00, 20, 6, 0, NULL, NULL, '1. 30 sec max effort\n2. 30 sec rest\n3. Repeat 6 rounds\n4. Full warm-up required', 'Full body, Cardiovascular', 'normal', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(13, 'Aerobic Dance', 'Fun cardio through dance movements', 'cardio', 'beginner', 'None', 5.00, 6.00, 30, 1, 0, NULL, NULL, '1. Follow dance routine\n2. Keep energy up\n3. Modify moves as needed\n4. Stay hydrated', 'Full body, Cardiovascular, Coordination', 'all', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(14, 'Stair Climbing', 'Bodyweight cardio using stairs', 'cardio', 'intermediate', 'Stairs or machine', 8.00, 9.00, 20, 1, 0, NULL, NULL, '1. Take one step at a time\n2. Push through heel\n3. Maintain upright posture\n4. Use railing if needed', 'Legs, Glutes, Cardiovascular', 'overweight', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(15, 'Chair Cardio', 'Seated cardio exercises for very high BMI', 'cardio', 'beginner', 'Chair', 2.50, 3.00, 20, 1, 0, NULL, NULL, '1. Sit in sturdy chair\n2. March in place with arms\n3. Do seated punches\n4. Gentle seated twists', 'Arms, Core, Cardiovascular', 'obese', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(16, 'Wall Push-Ups', 'Modified push-up against wall for beginners and high BMI', 'strength', 'beginner', 'Wall', 3.00, 3.50, 10, 2, 15, NULL, NULL, '1. Stand 2 feet from wall\n2. Place hands at shoulder height\n3. Lean in and push back\n4. Keep body straight', 'Chest, Shoulders, Triceps', 'obese', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(17, 'Knee Push-Ups', 'Modified push-up on knees, easier than full push-up', 'strength', 'beginner', 'None', 4.00, 4.50, 12, 3, 12, NULL, NULL, '1. Kneel on floor\n2. Hands slightly wider than shoulders\n3. Lower chest to floor\n4. Push back up', 'Chest, Triceps, Shoulders', 'overweight', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(18, 'Push-Ups', 'Classic upper body strength exercise', 'strength', 'intermediate', 'None', 8.00, 7.00, 15, 3, 15, NULL, NULL, '1. Plank position\n2. Hands shoulder-width apart\n3. Lower until chest near floor\n4. Push back up', 'Chest, Triceps, Shoulders, Core', 'normal', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(19, 'Diamond Push-Ups', 'Close-grip push-up for tricep emphasis', 'strength', 'advanced', 'None', 8.50, 7.50, 12, 3, 12, NULL, NULL, '1. Hands in diamond shape under chest\n2. Lower with control\n3. Push back up\n4. Elbows track back', 'Triceps, Chest, Shoulders', 'normal', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(20, 'Seated Leg Raises', 'Core and leg exercise suitable for high BMI', 'strength', 'beginner', 'Chair', 2.50, 3.00, 8, 2, 12, NULL, NULL, '1. Sit upright in chair\n2. Hold edges for support\n3. Lift knees to chest\n4. Lower slowly', 'Core, Hip Flexors, Quads', 'obese', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(21, 'Chair Squats', 'Modified squat to standing from chair, good for beginners', 'strength', 'beginner', 'Chair', 3.50, 4.00, 10, 2, 12, NULL, NULL, '1. Sit at edge of chair\n2. Place feet shoulder-width\n3. Stand using legs\n4. Slowly sit back', 'Quads, Glutes, Hamstrings', 'obese', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(22, 'Squats', 'Fundamental lower body strength movement', 'strength', 'beginner', 'None', 5.00, 5.50, 15, 3, 20, NULL, NULL, '1. Feet shoulder-width apart\n2. Lower hips back and down\n3. Keep chest up\n4. Drive through heels to stand', 'Quads, Glutes, Hamstrings, Core', 'all', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(23, 'Goblet Squat', 'Squat variation holding weight at chest', 'strength', 'intermediate', 'Dumbbell or kettlebell', 5.50, 6.00, 12, 3, 15, NULL, NULL, '1. Hold weight at chest\n2. Squat deep\n3. Keep elbows inside knees\n4. Drive through heels', 'Quads, Glutes, Core', 'all', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(24, 'Jump Squats', 'Plyometric squat for power and calorie burn', 'strength', 'advanced', 'None', 8.00, 8.50, 10, 4, 15, NULL, NULL, '1. Squat down\n2. Explode upward\n3. Land softly\n4. Absorb impact and repeat', 'Quads, Glutes, Calves, Cardiovascular', 'normal', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(25, 'Lunges', 'Single leg strength and balance exercise', 'strength', 'intermediate', 'None or dumbbells', 4.00, 4.50, 15, 3, 12, NULL, NULL, '1. Step forward\n2. Lower back knee to floor\n3. Push back to start\n4. Alternate legs', 'Quads, Glutes, Hamstrings, Balance', 'all', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(26, 'Reverse Lunges', 'Easier on knees than forward lunges', 'strength', 'beginner', 'None', 3.50, 4.00, 12, 3, 12, NULL, NULL, '1. Step backward\n2. Lower front knee to 90°\n3. Return to standing\n4. Alternate legs', 'Quads, Glutes, Balance', 'overweight', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(27, 'Glute Bridges', 'Hip extension exercise for glutes and lower back', 'strength', 'beginner', 'None', 3.00, 3.50, 12, 3, 15, NULL, NULL, '1. Lie on back, knees bent\n2. Drive hips upward\n3. Squeeze glutes at top\n4. Lower with control', 'Glutes, Hamstrings, Core, Lower back', 'all', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(28, 'Hip Thrusts', 'Advanced glute exercise with barbell', 'strength', 'advanced', 'Barbell, bench', 5.50, 6.00, 15, 4, 12, NULL, NULL, '1. Back on bench, feet flat\n2. Load barbell on hips\n3. Drive hips upward\n4. Squeeze and lower', 'Glutes, Hamstrings', 'normal', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(29, 'Plank', 'Core stabilisation hold exercise', 'strength', 'beginner', 'None', 4.00, 4.00, 10, 3, 45, NULL, NULL, '1. Forearms on floor\n2. Body straight from head to heels\n3. Engage core\n4. Hold for time', 'Core, Shoulders, Back', 'all', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(30, 'Side Plank', 'Lateral core stability exercise', 'strength', 'intermediate', 'None', 4.00, 4.00, 8, 3, 30, NULL, NULL, '1. Side-lying on forearm\n2. Raise hips to straight line\n3. Hold position\n4. Repeat other side', 'Obliques, Core, Shoulders', 'all', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(31, 'Dead Bug', 'Core control exercise safe for back issues', 'strength', 'beginner', 'None', 3.00, 3.50, 10, 3, 10, NULL, NULL, '1. Lie on back, arms up\n2. Lower opposite arm and leg\n3. Keep lower back flat\n4. Return and switch', 'Core, Hip Flexors', 'overweight', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(32, 'Superman Hold', 'Lower back and posterior chain exercise', 'strength', 'beginner', 'None', 3.00, 3.00, 8, 3, 12, NULL, NULL, '1. Lie face down\n2. Lift arms and legs simultaneously\n3. Squeeze back muscles\n4. Hold 2 sec, lower', 'Lower back, Glutes, Rear deltoids', 'all', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(33, 'Dumbbell Rows', 'Upper back pulling exercise', 'strength', 'intermediate', 'Dumbbells', 4.50, 5.00, 15, 3, 12, NULL, NULL, '1. Hinge at hips\n2. Pull dumbbell to hip\n3. Keep elbow close\n4. Lower with control', 'Back, Biceps, Shoulders', 'all', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(34, 'Resistance Band Row', 'Low-resistance back exercise for beginners', 'strength', 'beginner', 'Resistance band', 3.00, 3.50, 12, 3, 15, NULL, NULL, '1. Sit with band anchored\n2. Pull elbows back\n3. Squeeze shoulder blades\n4. Return with control', 'Back, Biceps', 'overweight', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(35, 'Lat Pulldown', 'Upper back and lat development exercise', 'strength', 'intermediate', 'Cable machine', 4.50, 5.00, 15, 3, 12, NULL, NULL, '1. Grip bar wide\n2. Pull to upper chest\n3. Control the return\n4. Avoid swinging', 'Lats, Biceps, Upper back', 'all', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(36, 'Pull-Ups', 'Bodyweight upper body pulling exercise', 'strength', 'advanced', 'Pull-up bar', 8.00, 7.50, 12, 3, 10, NULL, NULL, '1. Hang with full extension\n2. Pull chin over bar\n3. Lower slowly\n4. Avoid kipping', 'Back, Biceps, Core', 'normal', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(37, 'Assisted Pull-Ups', 'Supported pull-up using machine or bands', 'strength', 'intermediate', 'Machine or band', 5.00, 5.50, 12, 3, 10, NULL, NULL, '1. Set assistance level\n2. Grip bar\n3. Pull to chin level\n4. Control descent', 'Back, Biceps', 'overweight', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(38, 'Shoulder Press', 'Overhead pressing for shoulder development', 'strength', 'intermediate', 'Dumbbells', 4.00, 4.50, 15, 3, 12, NULL, NULL, '1. Hold weights at shoulders\n2. Press overhead\n3. Fully extend\n4. Lower with control', 'Shoulders, Triceps, Core', 'all', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(39, 'Lateral Raises', 'Shoulder width exercise', 'strength', 'beginner', 'Dumbbells or bands', 3.00, 3.50, 12, 3, 15, NULL, NULL, '1. Hold weights at sides\n2. Raise to shoulder height\n3. Control the return\n4. Slight elbow bend', 'Lateral deltoids, Traps', 'all', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(40, 'Bicep Curls', 'Arm flexion exercise for biceps', 'strength', 'beginner', 'Dumbbells', 3.00, 3.50, 12, 3, 15, NULL, NULL, '1. Arms at sides\n2. Curl up to shoulders\n3. Keep elbows fixed\n4. Lower slowly', 'Biceps, Forearms', 'all', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(41, 'Tricep Dips', 'Arm extension exercise for triceps', 'strength', 'intermediate', 'Chair or bench', 4.50, 5.00, 12, 3, 12, NULL, NULL, '1. Hands on chair edge\n2. Lower body by bending elbows\n3. Push back up\n4. Keep back close to chair', 'Triceps, Shoulders', 'all', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(42, 'Deadlifts', 'Compound posterior chain movement', 'strength', 'advanced', 'Barbell or dumbbells', 6.00, 6.50, 20, 4, 10, NULL, NULL, '1. Hip width stance\n2. Hinge at hips to grip bar\n3. Keep back flat\n4. Drive hips forward to stand', 'Hamstrings, Glutes, Back, Core', 'normal', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(43, 'Romanian Deadlift', 'Hamstring focused hinge movement', 'strength', 'intermediate', 'Dumbbells or barbell', 5.00, 5.50, 15, 3, 12, NULL, NULL, '1. Hold weights in front\n2. Hinge at hips, keeping legs nearly straight\n3. Feel hamstring stretch\n4. Return to standing', 'Hamstrings, Glutes, Lower back', 'normal', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(44, 'Calf Raises', 'Lower leg isolation exercise', 'strength', 'beginner', 'None or step', 3.00, 3.50, 15, 3, 20, NULL, NULL, '1. Stand on edge of step\n2. Rise on to tiptoes\n3. Hold at top\n4. Lower below step level', 'Calves', 'all', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(45, 'Wall Sit', 'Isometric quad exercise', 'strength', 'beginner', 'Wall', 4.00, 4.50, 5, 3, 45, NULL, NULL, '1. Lean back against wall\n2. Slide down to 90° knee angle\n3. Hold with arms crossed\n4. Rest and repeat', 'Quads, Glutes, Core', 'overweight', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(46, 'Step-Ups', 'Functional leg exercise using a step', 'strength', 'beginner', 'Step or box', 4.50, 5.00, 12, 3, 12, NULL, NULL, '1. Place one foot on step\n2. Drive up through heel\n3. Step down with control\n4. Alternate legs', 'Quads, Glutes, Hamstrings', 'overweight', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(47, 'Box Jumps', 'Explosive plyometric exercise', 'strength', 'advanced', 'Plyo box', 8.00, 9.00, 10, 4, 10, NULL, NULL, '1. Stand before box\n2. Swing arms and jump\n3. Land softly both feet\n4. Step down carefully', 'Quads, Glutes, Calves, Power', 'normal', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(48, 'Basic Stretching', 'Full body gentle stretching routine', 'flexibility', 'beginner', 'None', 2.00, 2.50, 20, 1, 0, NULL, NULL, '1. Hold each stretch 20-30 sec\n2. Never bounce\n3. Breathe into stretch\n4. Stay pain-free', 'Full body flexibility', 'all', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(49, 'Yoga Flow', 'Flowing yoga sequence for flexibility and mindfulness', 'flexibility', 'beginner', 'Yoga mat', 2.50, 3.00, 30, 1, 0, NULL, NULL, '1. Move mindfully\n2. Breathe in and out with each pose\n3. Modify as needed\n4. Focus inward', 'Full body, Core, Balance', 'all', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(50, 'Yin Yoga', 'Deep passive stretching held for 3-5 minutes per pose', 'flexibility', 'beginner', 'Yoga mat', 2.00, 2.50, 40, 1, 0, NULL, NULL, '1. Find edge of stretch\n2. Relax into pose\n3. Hold 3-5 minutes\n4. Focus on breathing', 'Connective tissue, Hips, Back', 'all', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(51, 'Chair Yoga', 'Yoga poses adapted for chair, suitable for high BMI', 'flexibility', 'beginner', 'Chair', 2.00, 2.50, 20, 1, 0, NULL, NULL, '1. Sit in sturdy chair\n2. Perform seated twists\n3. Shoulder rolls\n4. Ankle circles', 'Full body gentle flexibility', 'obese', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(52, 'Pilates', 'Core-focused flexibility and strength training method', 'flexibility', 'intermediate', 'Mat', 3.00, 3.50, 30, 1, 0, NULL, NULL, '1. Engage core throughout\n2. Control every movement\n3. Coordinate with breath\n4. Focus on alignment', 'Core, Flexibility, Posture', 'all', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(53, 'Hip Flexor Stretches', 'Targeted stretching for hip flexors, great for desk workers', 'flexibility', 'beginner', 'None or mat', 2.00, 2.50, 15, 1, 0, NULL, NULL, '1. Kneel on one knee\n2. Push hips forward gently\n3. Hold 30 sec\n4. Switch sides', 'Hip flexors, Quads', 'all', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(54, 'Foam Rolling', 'Self-myofascial release for muscle recovery', 'flexibility', 'beginner', 'Foam roller', 2.00, 2.50, 15, 1, 0, NULL, NULL, '1. Roll slowly over target muscle\n2. Pause on tender spots 30 sec\n3. Keep core engaged\n4. Breathe deeply', 'Full body, Muscle recovery', 'all', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(55, 'Tai Chi', 'Slow flowing movements for balance and relaxation', 'flexibility', 'beginner', 'None', 3.00, 3.50, 30, 1, 0, NULL, NULL, '1. Follow slow sequence\n2. Weight shifts and arm movements\n3. Focus on balance\n4. Breathe naturally', 'Balance, Core, Flexibility', 'all', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(56, 'Dynamic Warm-Up', 'Active stretching to prepare for exercise', 'flexibility', 'beginner', 'None', 3.50, 4.00, 10, 1, 0, NULL, NULL, '1. Leg swings\n2. Arm circles\n3. Hip circles\n4. Torso rotations', 'Full body preparation', 'all', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(57, 'Spine Mobility', 'Targeted mobility exercises for the spine', 'flexibility', 'beginner', 'Mat', 2.00, 2.50, 15, 1, 0, NULL, NULL, '1. Cat-cow movements\n2. Spinal twists\n3. Child pose\n4. Gentle extension', 'Spine, Core, Back', 'all', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(58, 'Ankle and Wrist Mobility', 'Joint mobility exercises for improved range of motion', 'flexibility', 'beginner', 'None', 2.00, 2.00, 10, 1, 0, NULL, NULL, '1. Ankle circles\n2. Wrist rotations\n3. Ankle alphabet\n4. Wrist stretches', 'Ankles, Wrists, Joints', 'all', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(59, 'Shoulder Mobility', 'Shoulder joint and rotator cuff mobility routine', 'flexibility', 'beginner', 'None or band', 2.50, 3.00, 12, 1, 0, NULL, NULL, '1. Shoulder rolls\n2. Cross-body stretch\n3. Doorway stretch\n4. Band pull-aparts', 'Shoulders, Rotator cuff', 'all', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(60, 'Swimming Laps', 'Continuous lap swimming for cardio and strength', 'sports', 'intermediate', 'Swimming pool', 8.00, 10.00, 30, 1, 0, NULL, NULL, '1. Warm up with easy lap\n2. Swim lengths at steady pace\n3. Rest 30 sec between sets\n4. Cool down', 'Full body, Cardiovascular', 'all', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(61, 'Badminton', 'Racket sport for agility and cardio', 'sports', 'beginner', 'Racket, court', 5.50, 6.50, 30, 1, 0, NULL, NULL, '1. Warm up\n2. Focus on footwork\n3. Develop rally consistency\n4. Play to your level', 'Full body, Agility, Coordination', 'normal', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(62, 'Tennis', 'Racket sport combining cardio and skill', 'sports', 'intermediate', 'Racket, court', 8.00, 9.00, 45, 1, 0, NULL, NULL, '1. Proper warm-up\n2. Focus on technique\n3. Stay hydrated\n4. Cool down', 'Full body, Cardiovascular, Agility', 'normal', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(63, 'Basketball', 'Team sport with continuous movement', 'sports', 'intermediate', 'Ball, court', 7.00, 8.00, 40, 1, 0, NULL, NULL, '1. Dynamic warm-up\n2. Dribble and pass drills\n3. Play game\n4. Cool down', 'Full body, Cardiovascular', 'normal', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(64, 'Football', 'Team sport with running and skill', 'sports', 'intermediate', 'Ball, field', 8.00, 9.00, 45, 1, 0, NULL, NULL, '1. Warm up jog\n2. Dribbling drills\n3. Play game\n4. Cool down stretch', 'Legs, Cardiovascular, Agility', 'normal', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(65, 'Volleyball', 'Team sport with jumping and coordination', 'sports', 'beginner', 'Ball, net', 4.00, 5.00, 40, 1, 0, NULL, NULL, '1. Learn to serve\n2. Practice bumping\n3. Play cooperatively\n4. Stay active', 'Full body, Agility, Arms', 'normal', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(66, 'Cricket', 'Bat and ball sport with varied activity', 'sports', 'beginner', 'Cricket equipment', 4.50, 5.00, 60, 1, 0, NULL, NULL, '1. Field in active position\n2. Run between wickets when batting\n3. Bowl with proper technique\n4. Stay focused', 'Legs, Arms, Cardiovascular', 'all', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(67, 'Dancing', 'Recreational dance for fun cardio', 'sports', 'beginner', 'None', 5.00, 6.00, 30, 1, 0, NULL, NULL, '1. Choose enjoyable music\n2. Move freely\n3. Build intensity gradually\n4. Enjoy yourself', 'Full body, Cardiovascular, Coordination', 'all', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(68, 'Table Tennis', 'Fast-paced indoor racket sport', 'sports', 'beginner', 'Paddle, table', 4.00, 5.00, 30, 1, 0, NULL, NULL, '1. Learn basic serve\n2. Practice forehand and backhand\n3. Play points\n4. Focus on ball placement', 'Arms, Core, Coordination, Reflexes', 'all', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(69, 'Cycling Outdoors', 'Recreational outdoor cycling for fitness and enjoyment', 'sports', 'beginner', 'Bicycle, helmet', 6.00, 7.00, 40, 1, 0, NULL, NULL, '1. Check bike safety\n2. Warm up on flat ground\n3. Vary terrain and pace\n4. Stay hydrated', 'Legs, Cardiovascular', 'all', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(70, 'Hiking', 'Outdoor walking on natural terrain for fitness', 'sports', 'beginner', 'Hiking boots', 5.50, 6.50, 60, 1, 0, NULL, NULL, '1. Start with flat trails\n2. Wear proper footwear\n3. Bring water\n4. Progress to hills gradually', 'Legs, Cardiovascular, Core', 'all', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39'),
(71, 'Martial Arts', 'Disciplined combat sport for full body fitness', 'sports', 'intermediate', 'Appropriate gear', 8.00, 9.00, 45, 1, 0, NULL, NULL, '1. Learn basic stances\n2. Practice basic strikes\n3. Follow instructor\n4. Warm up fully', 'Full body, Coordination, Balance, Strength', 'normal', 1, 1, '2026-04-29 04:31:39', '2026-04-29 04:31:39');

-- --------------------------------------------------------

--
-- Table structure for table `goals`
--

CREATE TABLE `goals` (
  `goal_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `goal_type` enum('weight_loss','weight_gain','muscle_gain','fitness','custom') NOT NULL,
  `goal_name` varchar(150) DEFAULT NULL,
  `current_value` decimal(6,2) DEFAULT NULL,
  `target_value` decimal(6,2) NOT NULL,
  `unit` varchar(20) DEFAULT NULL,
  `start_date` date NOT NULL,
  `target_date` date NOT NULL,
  `progress_percentage` decimal(5,2) DEFAULT 0.00,
  `is_achieved` tinyint(1) DEFAULT 0,
  `achieved_date` date DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `health_tracking`
--

CREATE TABLE `health_tracking` (
  `tracking_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `tracking_date` date NOT NULL,
  `weight` decimal(5,2) DEFAULT NULL,
  `water_intake` int(11) DEFAULT 0,
  `steps_count` int(11) DEFAULT 0,
  `sleep_hours` decimal(3,1) DEFAULT NULL,
  `sleep_quality` tinyint(1) DEFAULT NULL,
  `bedtime` time DEFAULT NULL,
  `wake_time` time DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `meal_plans`
--

CREATE TABLE `meal_plans` (
  `meal_id` int(11) NOT NULL,
  `diet_id` int(11) NOT NULL,
  `day_of_week` tinyint(1) DEFAULT NULL,
  `meal_type` enum('breakfast','lunch','dinner','snack_1','snack_2') NOT NULL,
  `meal_name` varchar(150) NOT NULL,
  `ingredients` text DEFAULT NULL,
  `instructions` text DEFAULT NULL,
  `calories` int(11) DEFAULT NULL,
  `protein` decimal(5,2) DEFAULT NULL,
  `carbs` decimal(5,2) DEFAULT NULL,
  `fats` decimal(5,2) DEFAULT NULL,
  `preparation_time` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `meal_plans`
--

INSERT INTO `meal_plans` (`meal_id`, `diet_id`, `day_of_week`, `meal_type`, `meal_name`, `ingredients`, `instructions`, `calories`, `protein`, `carbs`, `fats`, `preparation_time`) VALUES
(1, 1, 1, 'breakfast', 'Banana Peanut Butter Oats', 'Oats 80g, Whole milk 200ml, Banana 1 large, Peanut butter 2 tbsp, Honey 1 tbsp, Walnuts 15g', '1. Cook oats in milk\n2. Slice banana on top\n3. Add peanut butter, honey and crushed walnuts', 560, 22.00, 82.00, 20.00, 10),
(2, 1, 1, 'snack_1', 'Avocado Egg Toast', 'Whole wheat bread 2 slices, Avocado 1/2, Eggs 2, Cherry tomatoes, Salt, Pepper', '1. Toast bread\n2. Mash avocado\n3. Fry eggs sunny side up\n4. Assemble and season', 430, 20.00, 40.00, 22.00, 8),
(3, 1, 1, 'lunch', 'Chicken Rice Bowl', 'Chicken breast 220g, White rice 150g, Broccoli 100g, Olive oil 1 tbsp, Soy sauce', '1. Cook rice\n2. Grill seasoned chicken\n3. Steam broccoli\n4. Drizzle oil and soy sauce', 630, 52.00, 72.00, 14.00, 25),
(4, 1, 1, 'snack_2', 'Trail Mix', 'Almonds 25g, Cashews 20g, Raisins 25g, Dark chocolate chips 15g', 'Mix all and portion', 310, 8.00, 38.00, 16.00, 2),
(5, 1, 1, 'dinner', 'Beef Pasta Bolognese', 'Pasta 150g, Lean beef mince 180g, Tomato sauce, Onion, Garlic, Parmesan 30g', '1. Cook pasta\n2. Brown beef with onion and garlic\n3. Add sauce\n4. Combine and top with parmesan', 690, 45.00, 78.00, 22.00, 30),
(6, 1, 2, 'breakfast', 'Full English Scramble', 'Eggs 3, Turkey sausage 2, Whole wheat toast 2 slices, Baked beans 100g, Spinach, Butter', '1. Scramble eggs with spinach\n2. Cook sausages\n3. Warm beans\n4. Toast bread', 520, 30.00, 55.00, 20.00, 15),
(7, 1, 2, 'snack_1', 'Mango Protein Smoothie', 'Mango 120g, Banana 1, Whole milk 250ml, Protein powder 1 scoop, Almonds 20g', 'Blend all until smooth', 445, 30.00, 58.00, 12.00, 5),
(8, 1, 2, 'lunch', 'Tuna Pasta Bake', 'Pasta 150g, Canned tuna 160g, Mayo 2 tbsp, Sweetcorn 80g, Cheddar 40g, Spring onions', '1. Cook pasta\n2. Mix tuna, corn, mayo\n3. Combine\n4. Top with cheese and bake 15 min', 600, 40.00, 68.00, 18.00, 25),
(9, 1, 2, 'snack_2', 'Cheese and Crackers', 'Whole grain crackers 6, Cheddar 60g, Grapes 100g', 'Arrange on plate', 380, 14.00, 40.00, 18.00, 2),
(10, 1, 2, 'dinner', 'Lamb Chops with Roasted Veg', 'Lamb chops 250g, Sweet potato 200g, Carrots, Zucchini, Rosemary, Olive oil', '1. Season lamb\n2. Roast vegetables 25 min\n3. Grill lamb 5 min each side\n4. Rest 5 min', 660, 50.00, 46.00, 28.00, 40),
(11, 1, 3, 'breakfast', 'Overnight Oats with Almond Butter', 'Oats 80g, Whole milk 200ml, Chia seeds 1 tbsp, Berries 80g, Almond butter 2 tbsp, Honey', 'Mix oats and milk, refrigerate overnight, top with berries and almond butter', 535, 20.00, 72.00, 22.00, 5),
(12, 1, 3, 'snack_1', 'Cottage Cheese Pineapple Bowl', 'Cottage cheese 200g, Pineapple chunks 100g, Honey 1 tbsp', 'Combine and mix gently', 292, 26.00, 32.00, 6.00, 3),
(13, 1, 3, 'lunch', 'Salmon Sweet Potato Bowl', 'Salmon fillet 220g, Sweet potato 200g, Asparagus 100g, Lemon, Olive oil, Dill', '1. Bake salmon with lemon and dill\n2. Roast sweet potato cubes\n3. Steam asparagus', 590, 48.00, 54.00, 18.00, 30),
(14, 1, 3, 'snack_2', 'Peanut Butter Banana Wrap', 'Whole wheat tortilla 1, Peanut butter 2 tbsp, Banana 1, Honey drizzle', 'Spread PB, place banana, drizzle honey, roll up', 365, 12.00, 52.00, 14.00, 5),
(15, 1, 3, 'dinner', 'Chicken Thigh Curry with Rice', 'Chicken thighs 250g, Basmati rice 150g, Coconut milk 150ml, Onion, Ginger, Garlic, Curry spices', '1. Cook rice\n2. Brown chicken\n3. Add aromatics and coconut milk\n4. Simmer 20 min', 665, 48.00, 68.00, 22.00, 35),
(16, 1, 4, 'breakfast', 'Egg and Cheese Muffins', 'Eggs 4, Cheddar 40g, Bell pepper, Mushrooms, Whole wheat toast 2 slices', '1. Whisk eggs with veg and cheese\n2. Bake in muffin tin 20 min\n3. Serve with toast', 430, 28.00, 36.00, 20.00, 25),
(17, 1, 4, 'snack_1', 'Date and Nut Energy Balls', 'Dates 6, Almonds 30g, Oats 30g, Cocoa powder 1 tbsp, Honey', 'Blend all, roll into balls, refrigerate', 320, 8.00, 50.00, 12.00, 10),
(18, 1, 4, 'lunch', 'Steak with Egg Fried Rice', 'Sirloin steak 200g, Cooked rice 150g, Eggs 2, Peas, Spring onions, Soy sauce, Sesame oil', '1. Cook fried rice\n2. Grill steak\n3. Rest steak\n4. Serve together', 650, 52.00, 58.00, 22.00, 25),
(19, 1, 4, 'snack_2', 'Whole Milk Protein Shake', 'Whole milk 300ml, Protein powder 2 scoops, Banana 1, Oats 30g, Peanut butter 1 tbsp', 'Blend all', 590, 50.00, 64.00, 16.00, 5),
(20, 1, 4, 'dinner', 'Pork Stir-Fry with Noodles', 'Pork tenderloin 220g, Egg noodles 150g, Mixed peppers, Bok choy, Oyster sauce, Garlic, Ginger', '1. Cook noodles\n2. Stir-fry pork strips\n3. Add vegetables and sauce\n4. Combine', 640, 44.00, 72.00, 20.00, 25),
(21, 1, 5, 'breakfast', 'French Toast with Berries', 'Whole wheat bread 3 slices, Eggs 2, Whole milk 100ml, Vanilla, Berries 100g, Maple syrup 1 tbsp', '1. Dip bread in egg-milk mix\n2. Pan fry golden\n3. Top with berries and syrup', 490, 20.00, 72.00, 14.00, 15),
(22, 1, 5, 'snack_1', 'Hummus and Pitta', 'Hummus 80g, Whole wheat pitta 1, Carrot sticks 80g', 'Warm pitta, serve with hummus and carrots', 280, 10.00, 38.00, 8.00, 3),
(23, 1, 5, 'lunch', 'Beef and Veggie Wrap', 'Lean beef strips 180g, Whole wheat tortilla 2, Avocado, Tomato, Lettuce, Greek yogurt, Cumin', '1. Cook beef with cumin\n2. Assemble wraps with veg and yogurt', 610, 45.00, 58.00, 20.00, 20),
(24, 1, 5, 'snack_2', 'Greek Yogurt Parfait', 'Full-fat Greek yogurt 200g, Granola 50g, Mixed berries 80g, Honey 1 tbsp', 'Layer yogurt, granola and berries', 380, 18.00, 50.00, 10.00, 3),
(25, 1, 5, 'dinner', 'Roast Chicken with Mashed Potato', 'Chicken leg quarters 300g, Potato 250g, Butter 20g, Whole milk, Green beans, Herbs', '1. Roast chicken 40 min\n2. Boil and mash potatoes with butter\n3. Steam green beans', 720, 52.00, 62.00, 26.00, 50),
(26, 1, 6, 'breakfast', 'Smoked Salmon Bagel', 'Bagel 1 whole wheat, Smoked salmon 100g, Cream cheese 40g, Capers, Red onion, Lemon', 'Toast bagel, spread cream cheese, layer salmon, top with capers', 490, 30.00, 52.00, 16.00, 8),
(27, 1, 6, 'snack_1', 'Mixed Nuts and Dried Fruit', 'Mixed nuts 40g, Dried apricots 30g, Sunflower seeds 15g', 'Mix and portion', 340, 10.00, 34.00, 20.00, 1),
(28, 1, 6, 'lunch', 'Doner Kebab Bowl', 'Chicken shawarma 220g, Bulgur wheat 120g, Tabbouleh salad, Hummus, Tzatziki', '1. Cook bulgur\n2. Warm chicken\n3. Assemble bowl with salad and sauces', 600, 48.00, 62.00, 18.00, 20),
(29, 1, 6, 'snack_2', 'Chocolate Milk', 'Whole milk 300ml, Cocoa powder 2 tsp, Honey 1 tsp, Banana 1', 'Blend together', 380, 14.00, 58.00, 10.00, 3),
(30, 1, 6, 'dinner', 'Prawn Fried Rice', 'King prawns 200g, Cooked jasmine rice 200g, Eggs 2, Peas, Carrots, Soy sauce, Sesame oil, Garlic', '1. Fry eggs\n2. Add rice and vegetables\n3. Add prawns and sauce\n4. Combine', 590, 42.00, 72.00, 14.00, 20),
(31, 1, 7, 'breakfast', 'Big Pancake Stack', 'Whole wheat flour pancakes x4, Eggs 2 in batter, Banana 1, Blueberries, Maple syrup, Greek yogurt 100g', '1. Make pancake batter\n2. Cook on medium heat\n3. Stack and top with fruit and yogurt', 560, 22.00, 82.00, 14.00, 20),
(32, 1, 7, 'snack_1', 'Cheese and Boiled Eggs', 'Boiled eggs 2, Cheddar 40g, Whole wheat crackers 4', 'Boil eggs, serve with cheese and crackers', 330, 22.00, 24.00, 18.00, 12),
(33, 1, 7, 'lunch', 'BBQ Chicken with Sweet Potato Fries', 'Chicken breast 220g, Sweet potato 200g, BBQ sauce, Coleslaw 80g', '1. Marinate chicken in BBQ sauce\n2. Grill chicken\n3. Bake sweet potato fries\n4. Serve with coleslaw', 640, 50.00, 68.00, 16.00, 35),
(34, 1, 7, 'snack_2', 'Banana Oat Smoothie', 'Banana 1, Oats 40g, Whole milk 250ml, Peanut butter 1.5 tbsp, Honey', 'Blend all until smooth', 430, 14.00, 60.00, 14.00, 5),
(35, 1, 7, 'dinner', 'Spaghetti Carbonara', 'Spaghetti 150g, Bacon 80g, Eggs 2, Parmesan 40g, Garlic, Black pepper, Cream 50ml', '1. Cook pasta\n2. Fry bacon\n3. Mix eggs, cream, parmesan\n4. Combine off heat', 670, 38.00, 72.00, 24.00, 20),
(36, 2, 1, 'breakfast', 'Peanut Butter Banana Oats', 'Oats 80g, Whole milk 200ml, Banana 1, Peanut butter 2.5 tbsp, Honey 1 tbsp, Chia seeds 1 tbsp', 'Cook oats in milk, top with sliced banana, peanut butter and honey', 545, 22.00, 80.00, 20.00, 10),
(37, 2, 1, 'snack_1', 'Whole Milk Smoothie', 'Whole milk 250ml, Mango 100g, Banana 1, Almonds 25g, Protein powder 1 scoop', 'Blend all until smooth', 440, 28.00, 56.00, 14.00, 5),
(38, 2, 1, 'lunch', 'Paneer Butter Masala with Naan', 'Paneer 200g, Naan 2 pieces, Tomato gravy, Cream 50ml, Butter, Spices, Onion', '1. Make tomato gravy\n2. Add paneer cubes\n3. Finish with cream and butter\n4. Serve with naan', 680, 34.00, 72.00, 28.00, 30),
(39, 2, 1, 'snack_2', 'Avocado Toast with Egg', 'Whole wheat bread 2 slices, Avocado 1, Eggs 2, Chilli flakes, Lemon', 'Toast bread, mash avocado, top with fried eggs', 440, 20.00, 42.00, 24.00, 8),
(40, 2, 1, 'dinner', 'Pasta Primavera with Cheese', 'Whole wheat pasta 150g, Mixed vegetables, Olive oil 2 tbsp, Parmesan 40g, Garlic, Basil', '1. Cook pasta\n2. Sauté vegetables in oil\n3. Combine with pasta and cheese', 590, 22.00, 78.00, 20.00, 20),
(41, 2, 2, 'breakfast', 'Greek Yogurt Parfait with Granola', 'Full-fat Greek yogurt 200g, Granola 60g, Mixed berries 100g, Honey 1 tbsp, Almonds 15g', 'Layer yogurt, granola and berries, drizzle honey', 500, 22.00, 66.00, 16.00, 5),
(42, 2, 2, 'snack_1', 'Cheese Toast', 'Whole wheat bread 2 slices, Cheddar 60g, Tomato, Butter, Herbs', 'Toast bread with cheese under grill until melted', 360, 16.00, 36.00, 18.00, 5),
(43, 2, 2, 'lunch', 'Rajma Rice', 'Red kidney beans 150g, Basmati rice 150g, Tomato gravy, Onion, Garlic, Cumin, Garam masala', '1. Cook rice\n2. Simmer rajma in spiced tomato gravy\n3. Serve together', 580, 24.00, 95.00, 10.00, 30),
(44, 2, 2, 'snack_2', 'Mixed Nuts and Cheese', 'Mixed nuts 40g, Paneer 80g, Apple 1', 'Mix nuts, cube paneer, slice apple', 380, 18.00, 28.00, 22.00, 2),
(45, 2, 2, 'dinner', 'Stuffed Paratha with Curd', 'Whole wheat paratha 3, Potato and peas stuffing, Butter 15g, Full-fat curd 200g, Pickle', '1. Make spiced potato filling\n2. Stuff and cook parathas in butter\n3. Serve with curd', 630, 20.00, 82.00, 24.00, 30),
(46, 2, 3, 'breakfast', 'Masala Omelette with Toast', 'Eggs 3, Onion, Tomato, Green chilli, Coriander, Whole wheat toast 2 slices, Butter', '1. Beat eggs with chopped vegetables\n2. Cook in butter\n3. Fold and serve with toast', 420, 24.00, 36.00, 20.00, 10),
(47, 2, 3, 'snack_1', 'Banana Almond Shake', 'Whole milk 300ml, Banana 2, Almonds 30g, Honey 1 tbsp, Cardamom pinch', 'Blend all, serve chilled', 480, 16.00, 68.00, 16.00, 5),
(48, 2, 3, 'lunch', 'Chole with Rice and Roti', 'Chickpeas 150g, Basmati rice 100g, Whole wheat roti 2, Tomato gravy, Spices, Lemon', '1. Cook chickpeas in spiced gravy\n2. Cook rice\n3. Serve together with roti', 580, 22.00, 90.00, 12.00, 35),
(49, 2, 3, 'snack_2', 'Peanut Chikki and Milk', 'Peanut chikki 60g, Whole milk 250ml', 'Serve together', 450, 16.00, 58.00, 18.00, 2),
(50, 2, 3, 'dinner', 'Palak Paneer with Naan', 'Paneer 200g, Spinach 200g, Cream 50ml, Butter, Garlic, Ginger, Spices, Naan 2', '1. Blanch and blend spinach\n2. Cook spice base\n3. Add paneer and cream\n4. Serve with naan', 640, 32.00, 62.00, 30.00, 30),
(51, 2, 4, 'breakfast', 'Thick Poha with Milk', 'Poha 100g, Potato, Onion, Peanuts 30g, Lemon, Herbs, Whole milk 250ml', '1. Wash poha\n2. Temper spices\n3. Add vegetables and poha\n4. Serve with milk', 500, 16.00, 72.00, 14.00, 15),
(52, 2, 4, 'snack_1', 'Dates and Nuts', 'Medjool dates 6, Mixed nuts 40g, Pumpkin seeds 15g', 'Deseed dates and serve with nuts', 380, 8.00, 58.00, 16.00, 2),
(53, 2, 4, 'lunch', 'Vegetable Biryani', 'Basmati rice 150g, Mixed vegetables, Fried onion, Mint, Saffron, Ghee 1 tbsp, Whole spices, Yogurt', '1. Layer parboiled rice and vegetable gravy\n2. Add ghee and saffron\n3. Dum cook 20 min', 580, 14.00, 90.00, 16.00, 45),
(54, 2, 4, 'snack_2', 'Sprouts Chaat', 'Mixed sprouts 100g, Tomato, Onion, Lemon, Chaat masala, Pomegranate seeds', 'Mix all and serve fresh', 200, 10.00, 32.00, 4.00, 5),
(55, 2, 4, 'dinner', 'Dal Makhani with Butter Naan', 'Black lentils 120g, Butter 20g, Cream 50ml, Tomato, Garlic, Spices, Naan 2', '1. Slow cook lentils\n2. Add butter, cream and tomato base\n3. Simmer 30 min\n4. Serve with naan', 650, 28.00, 80.00, 22.00, 60),
(56, 2, 5, 'breakfast', 'Uttapam with Coconut Chutney', 'Rice batter 150ml, Onion, Tomato, Capsicum, Oil, Coconut chutney 60g, Sambar 100ml', '1. Spread thick batter\n2. Top with vegetables\n3. Cook both sides\n4. Serve with chutney', 480, 14.00, 74.00, 14.00, 20),
(57, 2, 5, 'snack_1', 'Fruit and Nut Bowl', 'Banana 1, Mango 100g, Pomegranate 80g, Almonds 25g, Full-fat yogurt 100g', 'Combine all in bowl', 380, 10.00, 58.00, 12.00, 5),
(58, 2, 5, 'lunch', 'Aloo Gobi with Rice and Roti', 'Potato 150g, Cauliflower 150g, Basmati rice 100g, Roti 2, Spices, Ghee, Tomato', '1. Cook spiced potato and cauliflower\n2. Cook rice\n3. Serve with roti', 540, 14.00, 85.00, 14.00, 30),
(59, 2, 5, 'snack_2', 'Malai Paneer Cubes', 'Paneer 100g, Cream 30ml, Herbs, Black pepper', 'Marinate paneer in cream and herbs, grill lightly', 340, 20.00, 8.00, 26.00, 5),
(60, 2, 5, 'dinner', 'Mushroom Paneer Kadai with Paratha', 'Mushrooms 100g, Paneer 150g, Bell peppers, Tomato gravy, Cream, Whole wheat paratha 2, Butter', '1. Stir fry mushrooms and peppers\n2. Add paneer and tomato gravy\n3. Finish with cream\n4. Serve with buttered paratha', 650, 28.00, 68.00, 30.00, 30),
(61, 2, 6, 'breakfast', 'Dosa with Potato Filling', 'Rice dosa 2, Spiced mashed potato, Coconut chutney 60g, Sambar 100ml, Oil 1 tbsp', '1. Cook crispy dosas\n2. Fill with potato\n3. Serve with chutney and sambar', 490, 12.00, 78.00, 14.00, 15),
(62, 2, 6, 'snack_1', 'Lassi with Nuts', 'Full-fat curd 200ml, Whole milk 100ml, Honey 1 tbsp, Cardamom, Pistachios 20g', 'Blend curd and milk, top with pistachios', 380, 12.00, 48.00, 16.00, 5),
(63, 2, 6, 'lunch', 'Paneer Fried Rice', 'Paneer 150g, Basmati rice 150g, Eggs 1, Mixed vegetables, Soy sauce, Sesame oil, Spring onions', '1. Cook rice\n2. Fry paneer until golden\n3. Make fried rice\n4. Combine', 600, 26.00, 72.00, 22.00, 25),
(64, 2, 6, 'snack_2', 'Peanut Butter on Roti', 'Whole wheat roti 2, Peanut butter 3 tbsp, Banana 1', 'Spread PB on roti, add banana slices, roll', 440, 14.00, 58.00, 18.00, 5),
(65, 2, 6, 'dinner', 'Vegetable Makhanwala with Naan', 'Mixed vegetables 200g, Butter 25g, Cream 60ml, Tomato gravy, Spices, Naan 2', '1. Cook vegetables in spiced butter tomato gravy\n2. Finish with cream\n3. Serve with warm naan', 630, 16.00, 70.00, 32.00, 30),
(66, 2, 7, 'breakfast', 'Egg Bhurji with Toast', 'Eggs 3, Onion, Tomato, Green chilli, Butter 10g, Whole wheat toast 2, Coriander', '1. Scramble eggs with vegetables in butter\n2. Season well\n3. Serve with toast', 430, 24.00, 38.00, 20.00, 12),
(67, 2, 7, 'snack_1', 'Coconut Milk Smoothie', 'Coconut milk 200ml, Banana 1, Mango 100g, Chia seeds 1 tbsp', 'Blend and serve chilled', 420, 6.00, 60.00, 18.00, 5),
(68, 2, 7, 'lunch', 'Mix Veg Pulao with Raita', 'Basmati rice 150g, Mixed vegetables, Whole spices, Ghee 1.5 tbsp, Curd raita 150g, Mint', '1. Temper spices in ghee\n2. Add rice and water\n3. Cook vegetables in\n4. Serve with raita', 570, 14.00, 84.00, 18.00, 30),
(69, 2, 7, 'snack_2', 'Roasted Makhana and Milk', 'Makhana 40g, Ghee 1 tsp, Salt, Whole milk 250ml', 'Roast makhana in ghee, serve with milk', 380, 12.00, 56.00, 12.00, 5),
(70, 2, 7, 'dinner', 'Kadai Paneer with Rice and Roti', 'Paneer 200g, Bell peppers, Onion, Tomato gravy, Cream, Spices, Rice 100g, Roti 2', '1. Cook spiced paneer and peppers\n2. Finish with cream\n3. Serve with rice and roti', 680, 32.00, 75.00, 28.00, 30),
(71, 3, 1, 'breakfast', 'Peanut Butter Banana Oats', 'Oats 80g, Plant milk 250ml, Banana 1, Peanut butter 3 tbsp, Flaxseeds 1 tbsp, Berries 60g', 'Cook oats in plant milk, top with PB, banana and berries', 560, 20.00, 82.00, 20.00, 10),
(72, 3, 1, 'snack_1', 'Almond Date Smoothie', 'Dates 5, Almonds 30g, Oat milk 300ml, Banana 1, Cocoa powder 1 tsp', 'Blend all until smooth', 480, 12.00, 72.00, 16.00, 5),
(73, 3, 1, 'lunch', 'Chickpea Buddha Bowl', 'Chickpeas 180g, Quinoa 100g, Avocado 1/2, Roasted veg, Tahini dressing, Lemon', '1. Cook quinoa\n2. Roast chickpeas\n3. Assemble bowl\n4. Drizzle tahini', 580, 22.00, 72.00, 20.00, 25),
(74, 3, 1, 'snack_2', 'Rice Cakes with Nut Butter', 'Rice cakes 4, Almond butter 3 tbsp, Banana slices', 'Top rice cakes with almond butter and banana', 380, 10.00, 52.00, 16.00, 3),
(75, 3, 1, 'dinner', 'Tofu Stir-Fry with Noodles', 'Firm tofu 250g, Rice noodles 150g, Mixed vegetables, Peanut sauce, Sesame oil, Ginger, Garlic', '1. Press and fry tofu\n2. Cook noodles\n3. Make peanut sauce\n4. Stir-fry all', 580, 28.00, 70.00, 20.00, 25),
(76, 3, 2, 'breakfast', 'Tofu Scramble with Toast', 'Firm tofu 200g, Turmeric, Nutritional yeast, Spinach, Tomato, Whole wheat toast 2, Olive oil', '1. Crumble tofu\n2. Cook with spices and veg\n3. Serve on toast', 440, 28.00, 44.00, 18.00, 15),
(77, 3, 2, 'snack_1', 'Tropical Fruit Smoothie', 'Oat milk 300ml, Mango 100g, Pineapple 80g, Banana 1, Hemp seeds 2 tbsp, Ginger', 'Blend all', 430, 14.00, 68.00, 12.00, 5),
(78, 3, 2, 'lunch', 'Lentil and Sweet Potato Curry', 'Red lentils 150g, Sweet potato 200g, Coconut milk 150ml, Spices, Basmati rice 120g', '1. Cook lentil and sweet potato in spiced coconut milk\n2. Serve over rice', 570, 22.00, 88.00, 12.00, 30),
(79, 3, 2, 'snack_2', 'Energy Balls', 'Oats 60g, Dates 8, Almond butter 2 tbsp, Cocoa powder, Coconut flakes', 'Blend and roll into balls', 420, 10.00, 62.00, 16.00, 10),
(80, 3, 2, 'dinner', 'Black Bean Tacos', 'Black beans 180g, Corn tortillas 4, Avocado 1, Salsa, Lime, Cumin, Coriander', '1. Cook seasoned beans\n2. Warm tortillas\n3. Assemble with toppings', 540, 22.00, 74.00, 18.00, 20),
(81, 3, 3, 'breakfast', 'Overnight Oats Vegan', 'Oats 80g, Oat milk 200ml, Chia seeds 2 tbsp, Peanut butter 2 tbsp, Berries 100g', 'Mix oats and milk, refrigerate overnight, top with PB and berries', 520, 18.00, 74.00, 20.00, 5),
(82, 3, 3, 'snack_1', 'Green Power Smoothie', 'Spinach 60g, Banana 1, Oat milk 250ml, Almond butter 2 tbsp, Medjool dates 3', 'Blend until smooth', 430, 10.00, 66.00, 16.00, 5),
(83, 3, 3, 'lunch', 'Vegan Protein Bowl', 'Tempeh 150g, Brown rice 120g, Edamame 80g, Cucumber, Avocado, Tamari, Sesame', '1. Cook rice\n2. Pan fry tempeh\n3. Assemble bowl', 570, 30.00, 64.00, 20.00, 20),
(84, 3, 3, 'snack_2', 'Hummus and Pitta', 'Hummus 100g, Whole wheat pitta 1, Carrot sticks, Cucumber', 'Serve hummus with pitta and veg', 320, 12.00, 42.00, 12.00, 3),
(85, 3, 3, 'dinner', 'Vegan Chilli with Rice', 'Red and black beans 200g, Brown rice 120g, Tomatoes, Bell peppers, Corn, Chilli spices, Avocado', '1. Simmer beans with vegetables and spices\n2. Cook rice\n3. Serve with avocado', 560, 24.00, 82.00, 14.00, 35),
(86, 3, 4, 'breakfast', 'Vegan French Toast', 'Whole wheat bread 3 slices, Flax egg, Plant milk, Cinnamon, Maple syrup, Berries 100g', '1. Mix flax egg and plant milk\n2. Dip bread\n3. Pan fry\n4. Top with berries', 490, 14.00, 80.00, 14.00, 15),
(87, 3, 4, 'snack_1', 'Nut and Seed Mix', 'Walnuts 25g, Pumpkin seeds 20g, Sunflower seeds 15g, Dried cranberries 25g, Dark chocolate 15g', 'Mix all', 390, 12.00, 42.00, 22.00, 2),
(88, 3, 4, 'lunch', 'Red Lentil Dhal with Naan', 'Red lentils 150g, Coconut milk 100ml, Tomatoes, Cumin, Turmeric, Vegan naan 2', '1. Cook lentils in spiced coconut milk\n2. Warm naan\n3. Serve together', 540, 22.00, 80.00, 14.00, 25),
(89, 3, 4, 'snack_2', 'Avocado Rice Cakes', 'Rice cakes 4, Avocado 1, Lemon, Salt, Chilli flakes', 'Mash avocado on rice cakes', 340, 6.00, 44.00, 18.00, 5),
(90, 3, 4, 'dinner', 'Vegan Pasta Arrabiata with Cashew Cream', 'Whole wheat pasta 150g, Tomatoes, Garlic, Chilli, Cashew cream 60g, Olive oil, Basil', '1. Cook pasta\n2. Make spicy tomato sauce\n3. Blend cashew cream\n4. Combine', 560, 20.00, 78.00, 18.00, 25),
(91, 3, 5, 'breakfast', 'Acai Bowl', 'Acai powder 2 tbsp, Banana 1, Oat milk 150ml, Granola 50g, Mango, Blueberries, Peanut butter 1 tbsp', 'Blend acai and banana, pour in bowl, top with granola and fruit', 530, 12.00, 80.00, 18.00, 8),
(92, 3, 5, 'snack_1', 'Soy Milk Protein Shake', 'Soy milk 300ml, Vegan protein powder 2 scoops, Banana 1, Oats 30g', 'Blend all', 480, 36.00, 58.00, 10.00, 5),
(93, 3, 5, 'lunch', 'Vegan Sushi Bowl', 'Sushi rice 150g, Edamame 80g, Avocado 1/2, Cucumber, Nori strips, Tamari, Sesame seeds', '1. Cook sushi rice\n2. Prepare toppings\n3. Assemble bowl', 520, 16.00, 74.00, 16.00, 20),
(94, 3, 5, 'snack_2', 'Roasted Chickpeas', 'Chickpeas 150g, Olive oil, Paprika, Cumin, Salt', 'Toss in spices and roast at 200°C for 25 min', 280, 14.00, 40.00, 8.00, 28),
(95, 3, 5, 'dinner', 'Jackfruit Curry with Rice', 'Green jackfruit 200g, Coconut milk 150ml, Basmati rice 120g, Spices, Onion, Tomato, Garlic', '1. Cook jackfruit in spiced coconut gravy\n2. Serve over rice', 550, 12.00, 86.00, 16.00, 35),
(96, 3, 6, 'breakfast', 'Quinoa Porridge', 'Quinoa 80g, Almond milk 250ml, Banana 1, Almonds 25g, Cinnamon, Maple syrup', 'Cook quinoa in almond milk, top with banana and almonds', 490, 18.00, 76.00, 14.00, 20),
(97, 3, 6, 'snack_1', 'Date and Nut Bars', 'Dates 8, Oats 50g, Walnuts 30g, Coconut oil 1 tbsp, Vanilla', 'Blend, press into tray, refrigerate and cut', 380, 8.00, 60.00, 14.00, 15),
(98, 3, 6, 'lunch', 'Vegan Burrito Bowl', 'Brown rice 120g, Black beans 150g, Roasted sweet potato, Salsa, Guacamole 80g, Corn, Lime', '1. Cook rice and beans\n2. Roast sweet potato\n3. Assemble bowl', 570, 18.00, 80.00, 18.00, 30),
(99, 3, 6, 'snack_2', 'Apple and Almond Butter', 'Apple 1, Almond butter 2 tbsp, Pumpkin seeds 10g', 'Slice apple, serve with almond butter', 270, 6.00, 34.00, 14.00, 2),
(100, 3, 6, 'dinner', 'Vegan Shepherd Pie', 'Lentils 150g, Mixed vegetables, Mashed sweet potato topping, Vegetable stock, Herbs', '1. Cook lentil filling\n2. Make sweet potato mash\n3. Assemble and bake 25 min', 540, 22.00, 76.00, 14.00, 50),
(101, 3, 7, 'breakfast', 'Chia Pudding', 'Chia seeds 4 tbsp, Coconut milk 300ml, Mango 100g, Banana 1, Granola 40g', 'Mix chia and coconut milk, refrigerate 4 hrs, top with fruit', 510, 14.00, 72.00, 20.00, 5),
(102, 3, 7, 'snack_1', 'Green Smoothie', 'Kale 60g, Banana 1, Pineapple 80g, Oat milk 250ml, Almond butter 1.5 tbsp', 'Blend all', 380, 10.00, 60.00, 14.00, 5),
(103, 3, 7, 'lunch', 'Vegan Poke Bowl', 'Marinated tofu 200g, Brown rice 120g, Edamame, Avocado, Cucumber, Pickled ginger, Tamari mayo', '1. Cook rice\n2. Marinate tofu\n3. Assemble bowl', 540, 28.00, 66.00, 18.00, 20),
(104, 3, 7, 'snack_2', 'Baked Banana Oats', 'Oats 60g, Banana 1, Plant milk 100ml, Walnuts 20g, Cinnamon', 'Mix and bake 20 min at 180°C', 360, 10.00, 56.00, 12.00, 22),
(105, 3, 7, 'dinner', 'Vegan Thai Green Curry', 'Tofu 200g, Mixed vegetables, Coconut milk 200ml, Green curry paste, Jasmine rice 120g, Lime, Coriander', '1. Cook rice\n2. Simmer vegetables in coconut milk with curry paste\n3. Add tofu\n4. Serve over rice', 560, 22.00, 74.00, 20.00, 25),
(106, 4, 1, 'breakfast', 'Smoked Salmon Bagel', 'Whole wheat bagel 1, Smoked salmon 120g, Cream cheese 50g, Capers, Red onion, Lemon', 'Toast bagel, spread cream cheese, layer salmon, top with capers', 490, 32.00, 52.00, 16.00, 8),
(107, 4, 1, 'snack_1', 'Tuna Rice Cakes', 'Canned tuna 120g, Rice cakes 4, Avocado 1/4, Lemon, Pepper', 'Top rice cakes with tuna and mashed avocado', 300, 26.00, 30.00, 8.00, 5),
(108, 4, 1, 'lunch', 'Salmon Rice Bowl', 'Salmon fillet 220g, Jasmine rice 150g, Edamame 80g, Cucumber, Avocado, Soy sauce, Sesame', '1. Cook rice\n2. Bake salmon\n3. Assemble bowl with toppings', 610, 48.00, 62.00, 18.00, 25),
(109, 4, 1, 'snack_2', 'Greek Yogurt with Nuts', 'Full-fat Greek yogurt 200g, Mixed nuts 40g, Honey 1 tbsp, Berries 60g', 'Layer yogurt with nuts and berries, drizzle honey', 420, 18.00, 42.00, 20.00, 3),
(110, 4, 1, 'dinner', 'Prawn Pasta', 'King prawns 200g, Whole wheat pasta 150g, Garlic, Cherry tomatoes, Olive oil 2 tbsp, Chilli, Parmesan 30g', '1. Cook pasta\n2. Sauté prawns with garlic and tomatoes\n3. Combine and top with parmesan', 600, 42.00, 68.00, 18.00, 20),
(111, 4, 2, 'breakfast', 'Eggs and Smoked Mackerel', 'Eggs 3, Smoked mackerel 100g, Whole wheat toast 2, Spinach, Tomatoes, Butter', '1. Scramble eggs with spinach\n2. Serve with smoked mackerel and toast', 510, 36.00, 36.00, 22.00, 12),
(112, 4, 2, 'snack_1', 'Mango Yogurt Smoothie', 'Full-fat yogurt 200g, Mango 100g, Banana 1, Almonds 20g, Honey', 'Blend all', 430, 16.00, 58.00, 14.00, 5),
(113, 4, 2, 'lunch', 'Fish and Sweet Potato Pie', 'White fish 200g, Sweet potato mash 200g, Peas, Leek, Cheese sauce', '1. Make fish and vegetable filling\n2. Top with mash and cheese\n3. Bake 25 min', 590, 40.00, 60.00, 18.00, 40),
(114, 4, 2, 'snack_2', 'Cheese and Crackers', 'Whole grain crackers 6, Cheddar 60g, Grapes 100g, Walnuts 20g', 'Arrange on plate', 410, 16.00, 42.00, 20.00, 2),
(115, 4, 2, 'dinner', 'Tuna Steak with Quinoa Salad', 'Tuna steak 220g, Quinoa 100g, Roasted peppers, Olives, Feta 40g, Olive oil, Lemon', '1. Cook quinoa\n2. Sear tuna steak\n3. Assemble salad\n4. Serve together', 580, 50.00, 48.00, 18.00, 25),
(116, 4, 3, 'breakfast', 'Sardines on Toast', 'Canned sardines 120g, Whole wheat bread 2 slices, Avocado 1/2, Tomato, Lemon, Chilli', 'Mash avocado on toast, top with sardines and tomato', 450, 30.00, 40.00, 20.00, 10),
(117, 4, 3, 'snack_1', 'Protein Fruit Smoothie', 'Whole milk 250ml, Berries 100g, Banana 1, Protein powder 1 scoop, Almonds 20g', 'Blend all', 440, 30.00, 52.00, 14.00, 5),
(118, 4, 3, 'lunch', 'Prawn Fried Rice', 'King prawns 180g, Jasmine rice 180g, Eggs 2, Peas, Carrots, Soy sauce, Sesame oil', '1. Fry eggs\n2. Add rice and vegetables\n3. Add prawns and sauce', 580, 40.00, 70.00, 14.00, 20),
(119, 4, 3, 'snack_2', 'Avocado and Cottage Cheese', 'Avocado 1/2, Cottage cheese 150g, Whole wheat crackers 4, Chilli flakes, Lemon', 'Scoop avocado on crackers with cottage cheese', 360, 16.00, 30.00, 20.00, 5),
(120, 4, 3, 'dinner', 'Baked Cod with Roasted Veg and Rice', 'Cod fillet 250g, Basmati rice 150g, Broccoli, Carrots, Zucchini, Olive oil, Herbs, Lemon', '1. Season and bake cod\n2. Roast vegetables\n3. Cook rice\n4. Serve together', 570, 48.00, 62.00, 12.00, 30),
(121, 4, 4, 'breakfast', 'Shakshuka with Bread', 'Eggs 3, Canned tomatoes, Bell peppers, Onion, Cumin, Paprika, Whole wheat bread 2, Feta 30g', '1. Cook tomato and pepper sauce\n2. Poach eggs in sauce\n3. Top with feta\n4. Serve with bread', 480, 28.00, 50.00, 18.00, 20),
(122, 4, 4, 'snack_1', 'Salmon Cucumber Bites', 'Smoked salmon 80g, Cucumber 1 large, Cream cheese 40g, Dill, Lemon', 'Slice cucumber, top with cream cheese and salmon', 300, 22.00, 14.00, 18.00, 5),
(123, 4, 4, 'lunch', 'Mussels in Tomato Sauce with Pasta', 'Mussels 300g, Whole wheat pasta 130g, Canned tomatoes, Garlic, Chilli, White wine, Parsley', '1. Cook pasta\n2. Steam mussels in wine and tomato sauce\n3. Combine', 540, 38.00, 68.00, 12.00, 25),
(124, 4, 4, 'snack_2', 'Full-Fat Yogurt Bowl', 'Full-fat Greek yogurt 200g, Banana 1, Granola 50g, Honey 1 tbsp, Walnuts 20g', 'Layer yogurt, granola, banana and top with honey', 480, 18.00, 62.00, 18.00, 3),
(125, 4, 4, 'dinner', 'Grilled Salmon with Mashed Potato', 'Salmon fillet 220g, Potato 250g, Butter 20g, Milk, Broccoli, Lemon, Dill', '1. Grill salmon\n2. Boil and mash potatoes\n3. Steam broccoli\n4. Serve', 620, 50.00, 58.00, 22.00, 30),
(126, 4, 5, 'breakfast', 'Fish Kedgeree', 'Smoked haddock 150g, Basmati rice 100g, Eggs 2, Curry powder, Peas, Butter, Parsley', '1. Cook rice\n2. Poach haddock\n3. Fry eggs\n4. Combine all with curry butter', 500, 36.00, 52.00, 16.00, 25),
(127, 4, 5, 'snack_1', 'Trail Mix and Yogurt', 'Mixed nuts 40g, Dried mango 25g, Dark chocolate 15g, Greek yogurt 150g', 'Serve trail mix with yogurt', 420, 16.00, 44.00, 22.00, 2),
(128, 4, 5, 'lunch', 'Tuna Nicoise Salad', 'Tuna 180g, Eggs 2, Potatoes 150g, Green beans, Olives, Tomatoes, Anchovies, Dijon dressing', '1. Boil potatoes and eggs\n2. Steam beans\n3. Assemble salad\n4. Dress', 520, 42.00, 42.00, 18.00, 20),
(129, 4, 5, 'snack_2', 'Cheese and Smoked Salmon', 'Smoked salmon 80g, Cream cheese 40g, Whole wheat crackers 4, Cucumber, Dill', 'Layer on crackers and serve', 330, 22.00, 24.00, 18.00, 5),
(130, 4, 5, 'dinner', 'Seafood Paella', 'Prawns 150g, Mussels 100g, Chorizo 50g, Paella rice 150g, Saffron, Tomatoes, Bell peppers, Chicken stock', '1. Cook sofrito\n2. Add rice and stock\n3. Add seafood\n4. Cook until absorbed', 620, 42.00, 72.00, 16.00, 40),
(131, 4, 6, 'breakfast', 'Mackerel Toast', 'Smoked mackerel 120g, Whole wheat toast 2, Avocado 1/2, Cucumber, Lemon, Chilli', 'Toast bread, top with mashed avocado and flaked mackerel', 470, 32.00, 40.00, 22.00, 8),
(132, 4, 6, 'snack_1', 'Banana Nut Smoothie', 'Whole milk 300ml, Banana 2, Mixed nuts 30g, Honey 1 tbsp', 'Blend all', 450, 14.00, 64.00, 16.00, 5),
(133, 4, 6, 'lunch', 'Prawn and Avocado Wrap', 'King prawns 180g, Whole wheat tortilla 2, Avocado 1, Lettuce, Tomato, Lime mayo', '1. Cook prawns\n2. Assemble wraps with all toppings', 560, 38.00, 56.00, 20.00, 15),
(134, 4, 6, 'snack_2', 'Boiled Eggs with Cheese', 'Boiled eggs 2, Cheddar 50g, Whole grain crackers 4, Cherry tomatoes', 'Serve together', 360, 22.00, 26.00, 20.00, 12),
(135, 4, 6, 'dinner', 'Baked Salmon Fillet with Quinoa Pilaf', 'Salmon 220g, Quinoa 100g, Spinach, Garlic, Olive oil, Lemon, Parmesan 30g', '1. Cook quinoa pilaf\n2. Bake salmon\n3. Wilt spinach\n4. Serve', 600, 50.00, 52.00, 22.00, 30),
(136, 4, 7, 'breakfast', 'Poached Eggs with Smoked Salmon', 'Eggs 3, Smoked salmon 100g, Whole wheat muffin 1, Hollandaise-lite, Spinach', '1. Toast muffin\n2. Poach eggs\n3. Layer salmon and eggs\n4. Top with sauce', 480, 34.00, 38.00, 20.00, 15),
(137, 4, 7, 'snack_1', 'Fruit and Nut Bar and Yogurt', 'Homemade nut bar, Full-fat yogurt 150g, Berries 60g', 'Serve together', 400, 14.00, 50.00, 18.00, 5),
(138, 4, 7, 'lunch', 'Fish Tacos', 'White fish 200g, Corn tortillas 4, Cabbage slaw, Avocado, Salsa, Lime, Coriander', '1. Season and grill fish\n2. Warm tortillas\n3. Assemble with toppings', 560, 38.00, 62.00, 18.00, 20),
(139, 4, 7, 'snack_2', 'Nuts and Dried Fruit', 'Cashews 30g, Almonds 20g, Dried apricots 30g, Dark chocolate 15g', 'Mix and portion', 370, 10.00, 42.00, 20.00, 1),
(140, 4, 7, 'dinner', 'Seafood Linguine', 'Linguine 150g, Mixed seafood 200g, Garlic, Chilli, Olive oil, White wine, Parsley, Lemon, Cherry tomatoes', '1. Cook pasta\n2. Sauté seafood with garlic and wine\n3. Add tomatoes\n4. Combine', 580, 40.00, 70.00, 14.00, 25),
(141, 5, 1, 'breakfast', 'Greek Yogurt Parfait', 'Greek yogurt 150g, Granola 40g, Mixed berries 100g, Honey 1 tsp', 'Layer yogurt, granola and berries', 310, 18.00, 44.00, 8.00, 5),
(142, 5, 1, 'snack_1', 'Apple and Almond Butter', 'Apple 1, Almond butter 1.5 tbsp', 'Slice apple and dip', 200, 5.00, 28.00, 9.00, 2),
(143, 5, 1, 'lunch', 'Grilled Chicken Wrap', 'Chicken breast 150g, Whole wheat wrap 1, Lettuce, Tomato, Cucumber, Hummus 2 tbsp', '1. Grill chicken\n2. Assemble wrap', 410, 38.00, 42.00, 12.00, 15),
(144, 5, 1, 'snack_2', 'Mixed Nuts', 'Almonds 20g, Walnuts 15g, Cashews 10g', 'Mix and portion', 210, 6.00, 10.00, 18.00, 1),
(145, 5, 1, 'dinner', 'Baked Salmon with Quinoa', 'Salmon 180g, Quinoa 80g, Spinach, Lemon, Olive oil, Garlic', '1. Cook quinoa\n2. Bake salmon\n3. Sauté spinach', 470, 42.00, 38.00, 16.00, 25),
(146, 5, 2, 'breakfast', 'Scrambled Eggs on Toast', 'Eggs 2, Whole wheat toast 2, Spinach, Tomatoes, Butter 1 tsp', '1. Scramble eggs with spinach\n2. Toast bread', 300, 20.00, 30.00, 12.00, 10),
(147, 5, 2, 'snack_1', 'Banana and Peanut Butter', 'Banana 1, Peanut butter 1 tbsp', 'Slice banana and dip', 210, 6.00, 32.00, 8.00, 2),
(148, 5, 2, 'lunch', 'Lentil Soup', 'Red lentils 100g, Carrot, Onion, Tomatoes, Cumin, Whole wheat bread 2 slices', '1. Cook lentil soup\n2. Serve with bread', 420, 22.00, 65.00, 8.00, 25),
(149, 5, 2, 'snack_2', 'Cheese and Fruit', 'Low-fat cheddar 40g, Grapes 80g, Crackers 3', 'Arrange on plate', 220, 10.00, 25.00, 8.00, 2),
(150, 5, 2, 'dinner', 'Turkey Stir-Fry with Brown Rice', 'Turkey breast 180g, Brown rice 80g, Mixed peppers, Broccoli, Soy sauce, Ginger', '1. Cook rice\n2. Stir-fry turkey and veg', 440, 40.00, 48.00, 10.00, 25),
(151, 5, 3, 'breakfast', 'Oatmeal with Nuts', 'Oats 60g, Low-fat milk 200ml, Banana 1/2, Walnuts 15g, Cinnamon', 'Cook oats, top with banana and walnuts', 340, 14.00, 52.00, 12.00, 10),
(152, 5, 3, 'snack_1', 'Hummus with Veg Sticks', 'Hummus 60g, Carrot 100g, Celery, Cucumber', 'Slice and serve', 155, 7.00, 18.00, 7.00, 5),
(153, 5, 3, 'lunch', 'Tuna Salad Bowl', 'Tuna 150g, Mixed greens, Cherry tomatoes, Cucumber, Avocado 1/4, Lemon dressing', 'Assemble salad bowl', 370, 36.00, 16.00, 18.00, 10),
(154, 5, 3, 'snack_2', 'Low-Fat Yogurt', 'Low-fat yogurt 150g, Strawberries 60g', 'Top yogurt with berries', 135, 10.00, 18.00, 2.00, 2),
(155, 5, 3, 'dinner', 'Chicken Vegetable Curry', 'Chicken breast 180g, Mixed veg, Light coconut milk 100ml, Curry paste, Brown rice 80g', '1. Cook rice\n2. Make curry\n3. Serve', 450, 38.00, 50.00, 12.00, 30),
(156, 5, 4, 'breakfast', 'Boiled Eggs and Toast', 'Boiled eggs 2, Whole wheat toast 2, Tomato, Cucumber, Olive oil', 'Boil eggs, serve with toast and veg', 300, 18.00, 32.00, 12.00, 12),
(157, 5, 4, 'snack_1', 'Mixed Fruit Bowl', 'Watermelon 150g, Mango 80g, Berries 60g, Mint', 'Cube and combine fruits', 140, 2.00, 34.00, 1.00, 5),
(158, 5, 4, 'lunch', 'Chicken Caesar Salad', 'Grilled chicken 160g, Romaine lettuce, Parmesan 20g, Croutons, Light Caesar dressing', 'Assemble salad with dressing', 380, 36.00, 24.00, 16.00, 15),
(159, 5, 4, 'snack_2', 'Rice Cakes with Cottage Cheese', 'Rice cakes 3, Cottage cheese 100g, Cucumber, Chilli flakes', 'Top rice cakes with cottage cheese', 180, 12.00, 22.00, 4.00, 3),
(160, 5, 4, 'dinner', 'Beef Stir-Fry with Vegetables', 'Lean beef strips 180g, Mixed peppers, Broccoli, Mushrooms, Soy sauce, Sesame oil, Garlic, Brown rice 80g', '1. Cook rice\n2. Stir-fry beef and vegetables', 430, 38.00, 42.00, 12.00, 25),
(161, 5, 5, 'breakfast', 'Smoothie Bowl', 'Frozen berries 100g, Banana 1/2, Protein powder 1 scoop, Almond milk, Granola 30g, Chia seeds', 'Blend base, pour in bowl, top with granola', 330, 24.00, 46.00, 8.00, 8),
(162, 5, 5, 'snack_1', 'Trail Mix', 'Almonds 15g, Walnuts 10g, Dried apricots 20g, Pumpkin seeds 10g', 'Mix and portion', 200, 6.00, 22.00, 12.00, 1),
(163, 5, 5, 'lunch', 'Prawn and Avocado Salad', 'King prawns 160g, Avocado 1/2, Mixed greens, Cucumber, Lime dressing, Cherry tomatoes', 'Assemble salad and dress', 330, 28.00, 14.00, 18.00, 10),
(164, 5, 5, 'snack_2', 'Apple and Cheese', 'Apple 1, Low-fat string cheese 1', 'Serve together', 160, 8.00, 22.00, 5.00, 1),
(165, 5, 5, 'dinner', 'Baked Cod with Roasted Vegetables', 'Cod fillet 200g, Broccoli, Carrot, Zucchini, Olive oil 1 tbsp, Herbs, Lemon, Whole grain bread 1', '1. Season and bake cod\n2. Roast vegetables', 390, 42.00, 28.00, 12.00, 30),
(166, 5, 6, 'breakfast', 'Overnight Oats', 'Oats 50g, Low-fat milk 180ml, Chia seeds 1 tbsp, Berries 60g, Honey 1 tsp', 'Mix and refrigerate overnight, top with berries', 290, 12.00, 46.00, 6.00, 5),
(167, 5, 6, 'snack_1', 'Boiled Egg and Fruit', 'Boiled egg 1, Orange 1, Almonds 15g', 'Boil egg, serve with fruit and nuts', 200, 10.00, 22.00, 9.00, 12),
(168, 5, 6, 'lunch', 'Vegetable and Chicken Soup', 'Chicken breast 150g, Vegetables mixed, Whole wheat bread 2, Low-sodium stock', '1. Simmer chicken with veg in stock\n2. Serve with bread', 360, 34.00, 36.00, 10.00, 30),
(169, 5, 6, 'snack_2', 'Yogurt and Granola', 'Low-fat yogurt 150g, Granola 30g, Kiwi 1', 'Layer and serve', 240, 10.00, 38.00, 6.00, 3),
(170, 5, 6, 'dinner', 'Turkey Meatballs with Zucchini Noodles', 'Turkey mince 200g, Zucchini 300g spiralised, Tomato sauce, Garlic, Parmesan 20g', '1. Make and bake turkey meatballs\n2. Make zucchini noodles\n3. Heat sauce\n4. Serve', 390, 40.00, 22.00, 16.00, 30),
(171, 5, 7, 'breakfast', 'Whole Wheat Pancakes', 'Whole wheat flour pancakes 2, Eggs 1 in batter, Banana 1/2, Berries 60g, Maple syrup 1 tsp', '1. Make pancake batter\n2. Cook\n3. Top with fruit', 320, 12.00, 52.00, 8.00, 15),
(172, 5, 7, 'snack_1', 'Vegetable Sticks and Hummus', 'Hummus 60g, Bell pepper, Carrot, Celery', 'Slice veg and serve with hummus', 155, 7.00, 18.00, 7.00, 5),
(173, 5, 7, 'lunch', 'Grilled Chicken and Quinoa Bowl', 'Chicken breast 160g, Quinoa 80g, Roasted peppers, Spinach, Olive oil, Lemon', '1. Cook quinoa\n2. Grill chicken\n3. Assemble bowl', 410, 40.00, 38.00, 12.00, 25),
(174, 5, 7, 'snack_2', 'Cottage Cheese Bowl', 'Cottage cheese 150g, Berries 60g, Honey 1 tsp', 'Combine and serve', 180, 18.00, 16.00, 4.00, 2),
(175, 5, 7, 'dinner', 'Baked Chicken with Sweet Potato', 'Chicken breast 180g, Sweet potato 180g, Green beans, Olive oil, Herbs', '1. Season chicken\n2. Bake with sweet potato\n3. Steam green beans', 430, 40.00, 42.00, 10.00, 35),
(176, 6, 1, 'breakfast', 'Veggie Smoothie Bowl', 'Spinach 40g, Banana 1, Berries 100g, Almond milk 150ml, Granola 30g, Chia seeds 1 tbsp', 'Blend spinach and fruit, top with granola', 330, 10.00, 58.00, 8.00, 8),
(177, 6, 1, 'snack_1', 'Apple and Walnuts', 'Apple 1, Walnuts 20g', 'Serve together', 185, 4.00, 28.00, 9.00, 2),
(178, 6, 1, 'lunch', 'Chickpea Spinach Curry', 'Chickpeas 150g, Spinach 100g, Tomatoes, Onion, Spices, Brown rice 80g', '1. Cook curry\n2. Serve over rice', 420, 18.00, 68.00, 8.00, 30),
(179, 6, 1, 'snack_2', 'Hummus and Pitta', 'Hummus 80g, Whole wheat pitta 1', 'Warm pitta and serve', 240, 9.00, 36.00, 7.00, 3),
(180, 6, 1, 'dinner', 'Lentil Dhal with Naan', 'Red lentils 120g, Coconut milk 80ml, Tomatoes, Cumin, Turmeric, Naan 1', '1. Cook dhal\n2. Serve with naan', 470, 22.00, 72.00, 10.00, 25),
(181, 6, 2, 'breakfast', 'Avocado Egg Toast', 'Whole wheat bread 2, Avocado 1/2, Eggs 2, Lemon, Chilli flakes', 'Toast bread, mash avocado, top with poached eggs', 370, 18.00, 38.00, 18.00, 15),
(182, 6, 2, 'snack_1', 'Mixed Fruit and Nuts', 'Almonds 20g, Cashews 15g, Orange 1, Kiwi 1', 'Mix together', 220, 6.00, 28.00, 12.00, 2),
(183, 6, 2, 'lunch', 'Caprese Pasta Salad', 'Whole wheat pasta 100g, Mozzarella 80g, Tomatoes, Basil, Olive oil, Balsamic', '1. Cook pasta\n2. Combine with toppings', 420, 20.00, 52.00, 16.00, 15),
(184, 6, 2, 'snack_2', 'Greek Yogurt with Honey', 'Greek yogurt 150g, Honey 1 tsp, Sunflower seeds 10g', 'Top yogurt with honey and seeds', 180, 14.00, 18.00, 5.00, 2),
(185, 6, 2, 'dinner', 'Stuffed Bell Peppers', 'Bell peppers 2, Quinoa 80g, Black beans 80g, Sweetcorn, Tomato sauce, Cheese 30g', '1. Cook filling\n2. Fill peppers\n3. Bake 25 min', 440, 20.00, 62.00, 12.00, 35),
(186, 6, 3, 'breakfast', 'Muesli with Berries', 'Muesli 60g, Low-fat milk 200ml, Strawberries 80g, Banana 1/2', 'Soak muesli, top with fruit', 320, 12.00, 56.00, 6.00, 5),
(187, 6, 3, 'snack_1', 'Veg Sticks with Tzatziki', 'Carrots 100g, Cucumber 100g, Tzatziki 60g', 'Slice veg and serve', 120, 5.00, 14.00, 4.00, 5),
(188, 6, 3, 'lunch', 'Falafel Wrap', 'Falafels 4, Whole wheat wrap, Hummus 2 tbsp, Salad, Red onion', 'Assemble wrap', 410, 15.00, 58.00, 14.00, 10),
(189, 6, 3, 'snack_2', 'Cottage Cheese Bowl', 'Cottage cheese 150g, Mixed berries 80g', 'Combine', 155, 18.00, 14.00, 2.00, 2),
(190, 6, 3, 'dinner', 'Tofu Stir-Fry with Brown Rice', 'Tofu 180g, Brown rice 80g, Mixed veg, Soy sauce, Sesame oil, Ginger', '1. Fry tofu\n2. Cook rice\n3. Stir-fry veg\n4. Combine', 410, 24.00, 52.00, 14.00, 25),
(191, 6, 4, 'breakfast', 'Poha', 'Poha 80g, Potato, Onion, Peanuts 20g, Lemon, Herbs', '1. Wash poha\n2. Temper spices\n3. Add potato and poha', 310, 10.00, 52.00, 8.00, 15),
(192, 6, 4, 'snack_1', 'Banana and Peanut Butter', 'Banana 1, Peanut butter 1 tbsp', 'Slice and dip', 200, 6.00, 32.00, 8.00, 2),
(193, 6, 4, 'lunch', 'Vegetable Biryani', 'Basmati rice 120g, Mixed veg, Ghee 1 tsp, Whole spices, Raita 100g', '1. Layer rice and veg\n2. Dum cook\n3. Serve with raita', 430, 12.00, 70.00, 12.00, 40),
(194, 6, 4, 'snack_2', 'Roasted Makhana', 'Makhana 30g, Ghee 1 tsp, Salt, Pepper', 'Roast in ghee', 150, 6.00, 28.00, 4.00, 8),
(195, 6, 4, 'dinner', 'Paneer Bhurji with Roti', 'Paneer 150g, Onion, Tomato, Spices, Whole wheat roti 2', '1. Crumble paneer\n2. Cook with veg and spices\n3. Serve with roti', 450, 26.00, 52.00, 16.00, 20),
(196, 6, 5, 'breakfast', 'Upma', 'Semolina 80g, Vegetables, Mustard seeds, Curry leaves, Oil 1 tsp', '1. Roast semolina\n2. Cook with vegetables', 300, 8.00, 54.00, 6.00, 15),
(197, 6, 5, 'snack_1', 'Sprouts Salad', 'Mixed sprouts 80g, Tomato, Lemon, Chaat masala', 'Mix and serve fresh', 120, 8.00, 20.00, 2.00, 5),
(198, 6, 5, 'lunch', 'Dal Tadka with Rice and Roti', 'Yellow dal 100g, Basmati rice 80g, Roti 1, Ghee, Spices, Onion, Garlic', '1. Cook dal\n2. Temper with ghee\n3. Serve with rice and roti', 430, 18.00, 70.00, 8.00, 30),
(199, 6, 5, 'snack_2', 'Fruit Chaat', 'Apple, Banana, Orange, Lemon, Chaat masala, Mint', 'Cube fruit and mix', 160, 2.00, 38.00, 1.00, 5),
(200, 6, 5, 'dinner', 'Palak Paneer with Naan', 'Paneer 150g, Spinach 200g, Cream 30ml, Spices, Naan 1', '1. Blend spinach\n2. Cook spice base\n3. Add paneer\n4. Serve with naan', 480, 26.00, 52.00, 20.00, 30),
(201, 6, 6, 'breakfast', 'Idli Sambar', 'Idli 4, Sambar 150ml, Coconut chutney 40g', 'Serve idli with sambar and chutney', 320, 10.00, 60.00, 6.00, 10),
(202, 6, 6, 'snack_1', 'Nuts and Yogurt', 'Mixed nuts 25g, Low-fat yogurt 120g, Honey 1 tsp', 'Combine', 230, 10.00, 20.00, 12.00, 2),
(203, 6, 6, 'lunch', 'Chole with Brown Rice', 'Chickpeas 150g, Brown rice 100g, Tomato gravy, Spices, Lemon', '1. Cook chickpeas in spiced gravy\n2. Serve with rice', 420, 18.00, 70.00, 8.00, 30),
(204, 6, 6, 'snack_2', 'Paneer Tikka', 'Paneer 100g, Bell pepper, Onion, Curd marinade, Spices', 'Marinate and grill paneer and veg', 280, 18.00, 14.00, 16.00, 20),
(205, 6, 6, 'dinner', 'Mixed Veg Korma with Roti', 'Mixed vegetables 200g, Light cream, Cashew paste, Spices, Whole wheat roti 2', '1. Cook veg in spiced cream sauce\n2. Serve with roti', 440, 14.00, 58.00, 18.00, 30),
(206, 6, 7, 'breakfast', 'Dosa with Chutney', 'Rice dosa 2, Coconut chutney 50g, Sambar 100ml', 'Cook crispy dosas, serve with chutney and sambar', 330, 10.00, 58.00, 8.00, 15),
(207, 6, 7, 'snack_1', 'Mango Lassi', 'Mango 80g, Curd 150ml, Milk 50ml, Honey, Cardamom', 'Blend all', 250, 8.00, 44.00, 4.00, 5),
(208, 6, 7, 'lunch', 'Kadai Vegetable with Rice', 'Mixed veg 200g, Tomato gravy, Spices, Basmati rice 100g, Ghee 1 tsp', '1. Cook vegetable curry\n2. Serve with rice', 400, 10.00, 66.00, 12.00, 25),
(209, 6, 7, 'snack_2', 'Dhokla', 'Dhokla 4 pieces, Green chutney 30g', 'Serve together', 200, 8.00, 32.00, 4.00, 5),
(210, 6, 7, 'dinner', 'Egg Curry with Roti', 'Eggs 3, Tomato gravy, Onion, Spices, Whole wheat roti 2', '1. Hard boil eggs\n2. Make tomato curry\n3. Add eggs\n4. Serve with roti', 430, 24.00, 48.00, 14.00, 25),
(211, 7, 1, 'breakfast', 'Overnight Oats', 'Oats 60g, Oat milk 180ml, Chia seeds 1 tbsp, Berries 80g, Almond butter 1 tbsp', 'Mix and refrigerate overnight, top with berries', 330, 10.00, 52.00, 12.00, 5),
(212, 7, 1, 'snack_1', 'Apple and Almond Butter', 'Apple 1, Almond butter 1 tbsp', 'Slice and dip', 190, 4.00, 28.00, 8.00, 2),
(213, 7, 1, 'lunch', 'Chickpea Quinoa Bowl', 'Chickpeas 130g, Quinoa 80g, Roasted veg, Tahini, Lemon', 'Assemble bowl with dressing', 400, 18.00, 56.00, 14.00, 25),
(214, 7, 1, 'snack_2', 'Roasted Chickpeas', 'Chickpeas 100g, Olive oil 1 tsp, Paprika', 'Roast at 200°C for 25 min', 200, 10.00, 30.00, 5.00, 28),
(215, 7, 1, 'dinner', 'Lentil Vegetable Soup', 'Red lentils 100g, Mixed veg, Vegetable stock, Cumin, Whole grain bread 2', 'Simmer lentils with veg, serve with bread', 380, 18.00, 60.00, 6.00, 25),
(216, 7, 2, 'breakfast', 'Tofu Scramble Toast', 'Firm tofu 150g, Turmeric, Nutritional yeast, Spinach, Whole wheat toast 2', '1. Crumble tofu\n2. Cook with spices\n3. Serve on toast', 340, 22.00, 38.00, 14.00, 15),
(217, 7, 2, 'snack_1', 'Fruit Smoothie', 'Oat milk 200ml, Banana 1, Mango 80g, Flaxseeds 1 tbsp', 'Blend all', 300, 6.00, 52.00, 8.00, 5),
(218, 7, 2, 'lunch', 'Black Bean Tacos', 'Black beans 150g, Corn tortillas 3, Avocado 1/2, Salsa, Lime, Cumin', '1. Cook seasoned beans\n2. Warm tortillas\n3. Assemble', 390, 16.00, 58.00, 14.00, 20),
(219, 7, 2, 'snack_2', 'Hummus and Crackers', 'Hummus 80g, Whole grain crackers 4, Bell pepper slices', 'Serve together', 240, 9.00, 32.00, 10.00, 3),
(220, 7, 2, 'dinner', 'Vegan Chilli', 'Black beans 150g, Kidney beans 80g, Tomatoes, Bell peppers, Corn, Chilli spices, Brown rice 80g', 'Simmer beans with veg and spices, serve over rice', 420, 18.00, 66.00, 10.00, 35),
(221, 7, 3, 'breakfast', 'Chia Pudding', 'Chia seeds 3 tbsp, Coconut milk 200ml, Berries 80g, Banana 1/2, Granola 25g', 'Mix chia and milk, refrigerate 4 hrs, top with fruit', 360, 10.00, 54.00, 14.00, 5),
(222, 7, 3, 'snack_1', 'Edamame', 'Edamame 100g, Sea salt', 'Boil and season', 120, 11.00, 10.00, 5.00, 10),
(223, 7, 3, 'lunch', 'Vegan Buddha Bowl', 'Tofu 150g, Brown rice 80g, Edamame 60g, Avocado 1/4, Cucumber, Tamari, Sesame', '1. Cook rice\n2. Bake tofu\n3. Assemble bowl', 420, 22.00, 52.00, 16.00, 25),
(224, 7, 3, 'snack_2', 'Almond Butter Rice Cakes', 'Rice cakes 3, Almond butter 1.5 tbsp, Banana slices', 'Top rice cakes', 240, 6.00, 34.00, 10.00, 3),
(225, 7, 3, 'dinner', 'Tempeh Stir-Fry', 'Tempeh 150g, Brown rice 80g, Mixed veg, Tamari, Sesame oil, Ginger, Garlic', '1. Cook rice\n2. Marinate and stir-fry tempeh\n3. Add veg', 400, 24.00, 52.00, 14.00, 25),
(226, 7, 4, 'breakfast', 'Vegan Pancakes', 'Whole wheat flour, Oat milk, Flax egg, Banana 1, Berries 80g, Maple syrup 1 tsp', '1. Make batter\n2. Cook pancakes\n3. Top with fruit', 350, 8.00, 64.00, 10.00, 20),
(227, 7, 4, 'snack_1', 'Nuts and Seeds', 'Almonds 20g, Pumpkin seeds 15g, Walnuts 15g', 'Mix and portion', 210, 7.00, 10.00, 18.00, 1),
(228, 7, 4, 'lunch', 'Red Lentil Dhal', 'Red lentils 120g, Tomatoes, Cumin, Turmeric, Coconut milk 60ml, Brown rice 80g', 'Cook dhal, serve over rice', 380, 18.00, 58.00, 8.00, 25),
(229, 7, 4, 'snack_2', 'Green Smoothie', 'Spinach 50g, Banana 1, Oat milk 200ml, Almond butter 1 tbsp', 'Blend all', 280, 8.00, 44.00, 10.00, 5),
(230, 7, 4, 'dinner', 'Jackfruit Curry', 'Green jackfruit 200g, Coconut milk 100ml, Spices, Onion, Tomato, Rice 80g', 'Cook jackfruit curry, serve with rice', 400, 10.00, 68.00, 12.00, 35),
(231, 7, 5, 'breakfast', 'Muesli Bowl', 'Muesli 60g, Oat milk 200ml, Apple 1/2, Walnuts 15g', 'Soak muesli, top with fruit and nuts', 320, 10.00, 52.00, 10.00, 5),
(232, 7, 5, 'snack_1', 'Cucumber and Hummus', 'Cucumber 150g, Hummus 60g', 'Slice cucumber and dip', 140, 6.00, 16.00, 6.00, 3),
(233, 7, 5, 'lunch', 'Falafel Bowl', 'Falafels 4, Tabbouleh 100g, Hummus 60g, Pitta bread 1, Mixed salad', 'Assemble bowl', 420, 16.00, 58.00, 16.00, 10),
(234, 7, 5, 'snack_2', 'Dates and Almonds', 'Medjool dates 4, Almonds 20g', 'Deseed dates and serve with almonds', 240, 4.00, 42.00, 10.00, 1),
(235, 7, 5, 'dinner', 'Vegan Pasta', 'Whole wheat pasta 120g, Tomato sauce, Garlic, Chilli, Olive oil, Basil, Nutritional yeast', '1. Cook pasta\n2. Make sauce\n3. Combine', 390, 14.00, 62.00, 10.00, 20),
(236, 7, 6, 'breakfast', 'Quinoa Porridge', 'Quinoa 70g, Almond milk 200ml, Banana 1, Cinnamon, Almonds 15g, Maple syrup 1 tsp', 'Cook quinoa in almond milk, top with banana', 360, 12.00, 60.00, 10.00, 20),
(237, 7, 6, 'snack_1', 'Fresh Fruit', 'Mango 100g, Pomegranate 80g, Orange 1', 'Cube and serve', 160, 2.00, 38.00, 1.00, 5),
(238, 7, 6, 'lunch', 'Vegan Wrap', 'Whole wheat tortilla 2, Hummus, Roasted veg, Avocado 1/4, Lettuce, Tomato', 'Assemble and roll wraps', 380, 10.00, 54.00, 16.00, 10),
(239, 7, 6, 'snack_2', 'Roasted Nuts', 'Mixed nuts 35g, Pumpkin seeds 15g, Lightly salted', 'Mix and portion', 230, 8.00, 12.00, 18.00, 1),
(240, 7, 6, 'dinner', 'Sweet Potato Black Bean Bowl', 'Sweet potato 200g, Black beans 150g, Brown rice 80g, Avocado 1/4, Salsa, Lime', '1. Roast sweet potato\n2. Cook beans and rice\n3. Assemble bowl', 430, 16.00, 66.00, 14.00, 30),
(241, 7, 7, 'breakfast', 'Acai Bowl', 'Acai powder 2 tbsp, Banana 1, Oat milk 120ml, Granola 35g, Berries 80g, Chia seeds 1 tsp', 'Blend base, top with granola and berries', 360, 8.00, 62.00, 12.00, 8),
(242, 7, 7, 'snack_1', 'Soy Milk Smoothie', 'Soy milk 250ml, Banana 1, Oats 30g, Almond butter 1 tbsp', 'Blend all', 320, 14.00, 48.00, 10.00, 5),
(243, 7, 7, 'lunch', 'Vegan Sushi Bowl', 'Sushi rice 120g, Edamame 80g, Avocado 1/4, Cucumber, Nori, Tamari, Sesame seeds', '1. Cook sushi rice\n2. Prepare toppings\n3. Assemble', 370, 14.00, 58.00, 10.00, 20),
(244, 7, 7, 'snack_2', 'Apple and Walnuts', 'Apple 1, Walnuts 20g, Cinnamon', 'Slice apple and serve with walnuts', 175, 4.00, 26.00, 8.00, 2),
(245, 7, 7, 'dinner', 'Mushroom Lentil Stew', 'Mushrooms 150g, Green lentils 100g, Carrot, Celery, Onion, Herb stock, Whole grain bread 2', 'Simmer all together, serve with bread', 400, 20.00, 60.00, 8.00, 35),
(246, 8, 1, 'breakfast', 'Smoked Salmon Toast', 'Smoked salmon 80g, Whole wheat toast 2, Cream cheese 30g, Cucumber, Dill', 'Toast bread, spread cream cheese, top with salmon', 360, 24.00, 34.00, 14.00, 8),
(247, 8, 1, 'snack_1', 'Greek Yogurt and Berries', 'Greek yogurt 150g, Mixed berries 80g, Honey 1 tsp', 'Combine', 200, 14.00, 22.00, 4.00, 2),
(248, 8, 1, 'lunch', 'Tuna Salad Bowl', 'Tuna 150g, Mixed greens, Cherry tomatoes, Cucumber, Avocado 1/4, Lemon olive oil dressing', 'Assemble salad', 360, 34.00, 14.00, 18.00, 10),
(249, 8, 1, 'snack_2', 'Apple and Almonds', 'Apple 1, Almonds 20g', 'Serve together', 175, 4.00, 28.00, 8.00, 1),
(250, 8, 1, 'dinner', 'Baked Salmon and Vegetables', 'Salmon 180g, Broccoli, Carrot, Zucchini, Olive oil, Lemon, Herbs, Brown rice 80g', '1. Bake salmon\n2. Roast veg\n3. Cook rice', 450, 40.00, 40.00, 14.00, 30),
(251, 8, 2, 'breakfast', 'Egg and Avocado Toast', 'Eggs 2, Whole wheat toast 2, Avocado 1/2, Chilli flakes, Lemon', 'Poach eggs and serve on avocado toast', 350, 18.00, 34.00, 18.00, 10),
(252, 8, 2, 'snack_1', 'Fruit and Nuts', 'Orange 1, Walnuts 20g, Almonds 15g', 'Serve together', 200, 6.00, 22.00, 12.00, 1);
INSERT INTO `meal_plans` (`meal_id`, `diet_id`, `day_of_week`, `meal_type`, `meal_name`, `ingredients`, `instructions`, `calories`, `protein`, `carbs`, `fats`, `preparation_time`) VALUES
(253, 8, 2, 'lunch', 'Prawn and Quinoa Salad', 'Prawns 150g, Quinoa 80g, Cucumber, Tomato, Feta 30g, Olive oil, Lemon', '1. Cook quinoa\n2. Cook prawns\n3. Assemble salad', 380, 34.00, 38.00, 12.00, 20),
(254, 8, 2, 'snack_2', 'Cottage Cheese and Crackers', 'Cottage cheese 100g, Whole grain crackers 4, Cherry tomatoes', 'Serve together', 200, 14.00, 22.00, 6.00, 2),
(255, 8, 2, 'dinner', 'Grilled Sea Bass with Vegetables', 'Sea bass 200g, Asparagus, Roasted peppers, Olive oil, Garlic, Lemon, Quinoa 80g', '1. Grill sea bass\n2. Roast veg\n3. Cook quinoa', 420, 40.00, 36.00, 14.00, 25),
(256, 8, 3, 'breakfast', 'Sardine and Tomato Toast', 'Sardines 100g, Whole wheat toast 2, Tomato, Lemon, Olive oil, Parsley', 'Toast bread, top with sardines and tomato', 340, 24.00, 34.00, 14.00, 8),
(257, 8, 3, 'snack_1', 'Smoothie', 'Low-fat milk 200ml, Banana 1, Berries 80g, Flaxseeds 1 tbsp', 'Blend all', 280, 8.00, 48.00, 8.00, 5),
(258, 8, 3, 'lunch', 'Fish Soup with Bread', 'White fish 180g, Vegetable stock, Tomatoes, Fennel, Garlic, Whole wheat bread 2', 'Simmer fish in spiced vegetable broth, serve with bread', 360, 32.00, 40.00, 8.00, 25),
(259, 8, 3, 'snack_2', 'Cheese and Fruit', 'Low-fat mozzarella 50g, Grapes 80g, Apple 1/2', 'Arrange on plate', 200, 12.00, 26.00, 6.00, 2),
(260, 8, 3, 'dinner', 'Baked Cod with Lentils', 'Cod fillet 200g, Green lentils 100g, Spinach, Tomatoes, Garlic, Olive oil, Herbs', '1. Cook lentils\n2. Bake cod\n3. Serve together', 400, 42.00, 38.00, 8.00, 30),
(261, 8, 4, 'breakfast', 'Poached Eggs on Toast', 'Eggs 2, Whole wheat toast 2, Spinach, Tomato, Salt, Pepper', 'Poach eggs, serve on toast with wilted spinach', 290, 18.00, 30.00, 12.00, 12),
(262, 8, 4, 'snack_1', 'Hummus and Veg Sticks', 'Hummus 60g, Carrot, Celery, Cucumber', 'Slice veg and dip', 155, 7.00, 18.00, 7.00, 5),
(263, 8, 4, 'lunch', 'Tuna Whole Wheat Wrap', 'Tuna 140g, Whole wheat wrap, Lettuce, Tomato, Cucumber, Light mayo', 'Assemble wrap', 360, 30.00, 40.00, 8.00, 10),
(264, 8, 4, 'snack_2', 'Low-Fat Yogurt with Granola', 'Low-fat yogurt 150g, Granola 25g, Kiwi 1', 'Layer and serve', 220, 10.00, 32.00, 4.00, 3),
(265, 8, 4, 'dinner', 'Prawn Stir-Fry with Brown Rice', 'King prawns 160g, Brown rice 80g, Mixed veg, Soy sauce, Sesame oil, Ginger, Garlic', '1. Cook rice\n2. Stir-fry prawns and veg', 390, 32.00, 46.00, 10.00, 20),
(266, 8, 5, 'breakfast', 'Mackerel on Rye Toast', 'Smoked mackerel 100g, Rye bread 2 slices, Avocado 1/4, Lemon, Cucumber', 'Toast bread, top with avocado and mackerel', 360, 26.00, 34.00, 16.00, 8),
(267, 8, 5, 'snack_1', 'Mixed Berries and Almonds', 'Mixed berries 100g, Almonds 20g, Low-fat yogurt 80g', 'Combine in bowl', 200, 8.00, 22.00, 10.00, 2),
(268, 8, 5, 'lunch', 'Grilled Prawn Salad', 'King prawns 160g, Romaine lettuce, Avocado 1/4, Tomato, Parmesan 20g, Light dressing', 'Grill prawns and assemble salad', 350, 30.00, 14.00, 20.00, 15),
(269, 8, 5, 'snack_2', 'Boiled Eggs and Fruit', 'Boiled eggs 2, Orange 1, Walnuts 15g', 'Serve together', 250, 16.00, 22.00, 14.00, 12),
(270, 8, 5, 'dinner', 'Salmon and Broccoli Bake', 'Salmon 180g, Broccoli 200g, Light cream sauce, Cheese 20g, Whole grain bread 2', '1. Bake salmon and broccoli in cream sauce\n2. Top with cheese\n3. Serve with bread', 420, 40.00, 30.00, 16.00, 30),
(271, 8, 6, 'breakfast', 'Tuna Scrambled Eggs', 'Canned tuna 80g, Eggs 2, Whole wheat toast 2, Tomato, Spring onion', 'Scramble eggs and tuna, serve on toast', 340, 30.00, 32.00, 12.00, 10),
(272, 8, 6, 'snack_1', 'Fruit Salad', 'Watermelon 120g, Mango 80g, Berries 60g', 'Cube and combine', 120, 2.00, 30.00, 1.00, 5),
(273, 8, 6, 'lunch', 'Lentil and Fish Salad', 'White fish 150g, Green lentils 80g, Spinach, Tomato, Olive oil, Lemon', '1. Cook lentils\n2. Bake fish\n3. Assemble salad', 360, 34.00, 36.00, 8.00, 25),
(274, 8, 6, 'snack_2', 'Rice Cakes and Smoked Salmon', 'Rice cakes 3, Smoked salmon 60g, Cream cheese 20g, Cucumber', 'Top rice cakes and serve', 260, 16.00, 24.00, 10.00, 5),
(275, 8, 6, 'dinner', 'Seafood Stew', 'Mixed seafood 200g, Tomatoes, Fennel, Garlic, Stock, Whole wheat bread 2, Parsley', 'Simmer seafood in tomato broth, serve with bread', 380, 36.00, 36.00, 8.00, 25),
(276, 8, 7, 'breakfast', 'Avocado and Poached Eggs', 'Eggs 2, Avocado 1/2, Whole wheat toast 2, Chilli flakes, Lemon', 'Toast bread, mash avocado, top with poached eggs', 350, 18.00, 34.00, 18.00, 12),
(277, 8, 7, 'snack_1', 'Nuts and Yogurt', 'Mixed nuts 25g, Low-fat yogurt 120g', 'Combine', 220, 9.00, 16.00, 14.00, 2),
(278, 8, 7, 'lunch', 'Prawn and Brown Rice Bowl', 'King prawns 160g, Brown rice 80g, Cucumber, Edamame 60g, Soy sauce, Sesame, Ginger', '1. Cook rice\n2. Cook prawns\n3. Assemble bowl', 380, 32.00, 46.00, 10.00, 20),
(279, 8, 7, 'snack_2', 'Cottage Cheese and Tomato', 'Cottage cheese 120g, Cherry tomatoes, Herbs, Crackers 3', 'Serve together', 190, 14.00, 18.00, 5.00, 3),
(280, 8, 7, 'dinner', 'Baked Trout with Sweet Potato', 'Trout fillet 200g, Sweet potato 180g, Green beans, Olive oil, Herbs, Lemon', '1. Bake trout\n2. Roast sweet potato\n3. Steam green beans', 430, 40.00, 42.00, 12.00, 35),
(281, 9, 1, 'breakfast', 'Protein Pancakes', 'Oats 60g, Eggs 3, Banana 1, Protein powder 1 scoop, Berries 80g', 'Blend and cook pancakes, top with berries', 480, 40.00, 52.00, 10.00, 15),
(282, 9, 1, 'snack_1', 'Chicken Rice Cakes', 'Cooked chicken 100g, Rice cakes 3, Peanut butter 1 tbsp', 'Top rice cakes with chicken and PB', 305, 28.00, 28.00, 8.00, 5),
(283, 9, 1, 'lunch', 'Double Chicken Rice Bowl', 'Chicken breast 250g, Brown rice 120g, Broccoli 100g, Olive oil, Seasoning', '1. Cook rice\n2. Grill chicken\n3. Steam broccoli\n4. Combine', 580, 58.00, 58.00, 14.00, 25),
(284, 9, 1, 'snack_2', 'Mass Gainer Shake', 'Whole milk 300ml, Banana 1, Protein powder 2 scoops, Oats 30g, PB 1 tbsp', 'Blend all', 580, 48.00, 64.00, 14.00, 5),
(285, 9, 1, 'dinner', 'Beef Mince and Rice', 'Lean beef mince 250g, White rice 150g, Mixed veg, Garlic, Paprika, Olive oil', '1. Cook rice\n2. Brown beef\n3. Add veg and spices\n4. Combine', 620, 52.00, 68.00, 16.00, 25),
(286, 9, 2, 'breakfast', 'Egg White Omelette and Oats', 'Egg whites 5, Egg 1, Oats 60g, Spinach, Cheese 30g', '1. Cook oats\n2. Make omelette\n3. Serve together', 440, 44.00, 48.00, 10.00, 15),
(287, 9, 2, 'snack_1', 'Tuna Rice Cakes', 'Tuna 1 can, Rice cakes 4, Avocado 1/4', 'Top rice cakes with tuna and avocado', 285, 26.00, 28.00, 8.00, 5),
(288, 9, 2, 'lunch', 'Salmon Pasta', 'Salmon 200g, Whole wheat pasta 130g, Cherry tomatoes, Spinach, Olive oil, Garlic', '1. Cook pasta\n2. Bake salmon\n3. Sauté garlic and tomatoes\n4. Combine', 555, 46.00, 58.00, 16.00, 25),
(289, 9, 2, 'snack_2', 'Cottage Cheese and Almonds', 'Cottage cheese 200g, Almonds 25g, Honey 1 tsp', 'Combine', 285, 24.00, 18.00, 14.00, 2),
(290, 9, 2, 'dinner', 'Turkey Sweet Potato Bake', 'Turkey breast 250g, Sweet potato 200g, Green beans, Olive oil, Herbs', 'Season all and bake together at 190°C for 35 min', 545, 55.00, 52.00, 12.00, 40),
(291, 9, 3, 'breakfast', 'Overnight Protein Oats', 'Oats 80g, Whole milk 200ml, Protein powder 1 scoop, Chia seeds 1 tbsp, PB 1 tbsp, Banana', 'Mix and refrigerate overnight', 510, 38.00, 58.00, 14.00, 5),
(292, 9, 3, 'snack_1', 'Hard-Boiled Eggs and Fruit', 'Boiled eggs 3, Orange 1, Almonds 15g', 'Boil eggs, serve with fruit', 285, 22.00, 22.00, 14.00, 12),
(293, 9, 3, 'lunch', 'Chicken Burrito Bowl', 'Chicken 220g, Brown rice 120g, Black beans 80g, Avocado 1/2, Salsa, Greek yogurt', '1. Cook rice and beans\n2. Grill chicken\n3. Assemble', 578, 54.00, 60.00, 14.00, 25),
(294, 9, 3, 'snack_2', 'Protein Shake and Milk', 'Protein powder 2 scoops, Whole milk 300ml, Banana 1', 'Blend', 435, 44.00, 44.00, 8.00, 3),
(295, 9, 3, 'dinner', 'Steak and Baked Potato', 'Sirloin steak 250g, Baked potato 200g, Broccoli 150g, Olive oil, Garlic butter', '1. Season and grill steak\n2. Bake potato\n3. Steam broccoli', 615, 54.00, 52.00, 18.00, 35),
(296, 9, 4, 'breakfast', 'Chicken and Eggs Breakfast', 'Chicken breast 150g, Eggs 2, Whole wheat toast 2, Avocado 1/4, Salsa', '1. Cook chicken\n2. Fry eggs\n3. Serve on toast', 480, 48.00, 36.00, 16.00, 20),
(297, 9, 4, 'snack_1', 'Greek Yogurt and Granola', 'Greek yogurt 200g, Granola 40g, Berries 60g, Honey 1 tsp', 'Layer and serve', 310, 20.00, 42.00, 6.00, 3),
(298, 9, 4, 'lunch', 'Tuna and Quinoa Bowl', 'Tuna 180g, Quinoa 100g, Mixed greens, Avocado 1/4, Cherry tomatoes, Lemon dressing', '1. Cook quinoa\n2. Assemble bowl', 470, 44.00, 44.00, 14.00, 15),
(299, 9, 4, 'snack_2', 'Peanut Butter Banana Shake', 'Whole milk 300ml, Banana 1, Peanut butter 2 tbsp, Oats 30g', 'Blend all', 490, 18.00, 62.00, 18.00, 5),
(300, 9, 4, 'dinner', 'Beef Stir-Fry with Noodles', 'Lean beef 220g, Egg noodles 150g, Mixed peppers, Broccoli, Soy sauce, Sesame oil', '1. Cook noodles\n2. Stir-fry beef\n3. Add veg\n4. Combine', 570, 46.00, 60.00, 16.00, 25),
(301, 9, 5, 'breakfast', 'Scrambled Eggs with Oats', 'Eggs 4, Oats 60g, Spinach, Tomato, Cheese 30g, Whole wheat toast 2', '1. Cook oats\n2. Scramble eggs with veg and cheese\n3. Serve with toast', 520, 40.00, 52.00, 16.00, 15),
(302, 9, 5, 'snack_1', 'Tuna and Crackers', 'Tuna 120g, Whole grain crackers 5, Cucumber, Light mayo 1 tbsp', 'Mix tuna with mayo and serve on crackers', 290, 24.00, 28.00, 10.00, 5),
(303, 9, 5, 'lunch', 'BBQ Chicken and Rice', 'Chicken breast 220g, White rice 150g, Corn, Coleslaw 60g, BBQ sauce', '1. Marinate and grill chicken\n2. Cook rice\n3. Serve', 570, 48.00, 64.00, 12.00, 30),
(304, 9, 5, 'snack_2', 'Mass Shake', 'Whole milk 250ml, Protein powder 2 scoops, Oats 40g, Banana 1', 'Blend', 490, 42.00, 58.00, 10.00, 5),
(305, 9, 5, 'dinner', 'Chicken Thigh and Sweet Potato', 'Chicken thighs 250g, Sweet potato 200g, Asparagus, Paprika, Olive oil, Garlic', '1. Season chicken\n2. Bake everything at 200°C for 35 min', 570, 48.00, 54.00, 18.00, 40),
(306, 9, 6, 'breakfast', 'Protein French Toast', 'Whole wheat bread 3, Eggs 3, Milk 60ml, Protein powder, Berries, Maple syrup 1 tbsp', '1. Mix egg and protein batter\n2. Dip and cook toast\n3. Top with berries', 510, 36.00, 56.00, 14.00, 15),
(307, 9, 6, 'snack_1', 'Beef Jerky and Almonds', 'Beef jerky 50g, Almonds 25g, Orange 1', 'Serve together', 310, 22.00, 22.00, 16.00, 1),
(308, 9, 6, 'lunch', 'Prawn and Brown Rice Bowl', 'King prawns 200g, Brown rice 120g, Edamame 80g, Avocado 1/4, Soy sauce, Sesame', '1. Cook rice\n2. Cook prawns\n3. Assemble', 490, 44.00, 54.00, 14.00, 20),
(309, 9, 6, 'snack_2', 'Cottage Cheese Bowl', 'Cottage cheese 200g, Pineapple 80g, Flaxseeds 1 tbsp, Honey 1 tsp', 'Combine', 280, 24.00, 28.00, 8.00, 2),
(310, 9, 6, 'dinner', 'Lamb Mince with Couscous', 'Lean lamb mince 220g, Couscous 120g, Roasted veg, Cumin, Coriander, Mint yogurt', '1. Cook couscous\n2. Brown lamb with spices\n3. Roast veg\n4. Serve together', 600, 50.00, 62.00, 18.00, 30),
(311, 9, 7, 'breakfast', 'Big Breakfast Bowl', 'Eggs 3, Turkey sausage 2, Beans 80g, Whole wheat toast 2, Tomatoes, Spinach', '1. Scramble eggs\n2. Cook sausages\n3. Warm beans\n4. Serve together', 530, 36.00, 52.00, 18.00, 20),
(312, 9, 7, 'snack_1', 'Protein Bar and Banana', 'Protein bar 1, Banana 1, Almonds 15g', 'Serve together', 380, 24.00, 50.00, 12.00, 1),
(313, 9, 7, 'lunch', 'Chicken Caesar Wrap', 'Chicken breast 200g, Whole wheat wraps 2, Romaine, Parmesan 25g, Caesar dressing, Croutons', '1. Grill chicken\n2. Assemble wraps', 550, 48.00, 52.00, 16.00, 20),
(314, 9, 7, 'snack_2', 'Tuna Avocado Bowl', 'Tuna 120g, Avocado 1/2, Cherry tomatoes, Lemon, Spring onion', 'Combine and serve', 310, 28.00, 10.00, 18.00, 5),
(315, 9, 7, 'dinner', 'Spaghetti Bolognese', 'Lean beef mince 220g, Whole wheat spaghetti 150g, Tomato sauce, Garlic, Herbs, Parmesan 25g', '1. Cook pasta\n2. Brown beef\n3. Add sauce\n4. Combine', 610, 50.00, 68.00, 16.00, 30),
(316, 10, 1, 'breakfast', 'High Protein Oats', 'Oats 80g, Whole milk 200ml, Protein powder 1 scoop, Banana 1, PB 2 tbsp, Berries 60g', 'Cook oats in milk, top with protein, banana and PB', 560, 40.00, 66.00, 18.00, 10),
(317, 10, 1, 'snack_1', 'Paneer and Rice Cakes', 'Paneer 100g, Rice cakes 4, Chilli sauce, Mint chutney', 'Top rice cakes with sliced paneer', 320, 22.00, 34.00, 14.00, 5),
(318, 10, 1, 'lunch', 'Paneer and Chickpea Bowl', 'Paneer 150g, Chickpeas 120g, Brown rice 100g, Tomato curry sauce, Spices', '1. Cook rice\n2. Cook chickpeas in curry sauce\n3. Add paneer\n4. Serve', 570, 32.00, 68.00, 18.00, 30),
(319, 10, 1, 'snack_2', 'Protein Shake and Nuts', 'Protein powder 2 scoops, Whole milk 300ml, Mixed nuts 25g', 'Mix shake and serve with nuts', 490, 40.00, 28.00, 24.00, 5),
(320, 10, 1, 'dinner', 'Dal Makhani with Roti and Rice', 'Black lentils 150g, Butter 20g, Cream 60ml, Basmati rice 100g, Roti 2, Spices', '1. Slow cook lentils\n2. Add butter and cream\n3. Serve with rice and roti', 640, 30.00, 86.00, 18.00, 60),
(321, 10, 2, 'breakfast', 'Masala Omelette with High Protein Toast', 'Eggs 4, Onion, Tomato, Green chilli, Whole wheat toast 2, Butter, Cheese 30g', '1. Make masala omelette\n2. Add cheese\n3. Serve with toast', 480, 32.00, 38.00, 22.00, 10),
(322, 10, 2, 'snack_1', 'Protein Smoothie', 'Whole milk 300ml, Banana 1, Protein powder 1 scoop, PB 2 tbsp, Oats 30g', 'Blend all', 530, 36.00, 56.00, 18.00, 5),
(323, 10, 2, 'lunch', 'Rajma and Paneer Rice', 'Kidney beans 120g, Paneer 100g, Basmati rice 120g, Onion, Tomato, Spices, Ghee 1 tsp', '1. Cook rajma\n2. Add paneer cubes\n3. Serve with rice', 590, 32.00, 78.00, 18.00, 35),
(324, 10, 2, 'snack_2', 'Cottage Cheese Bowl', 'Cottage cheese 200g, Berries 80g, Honey 1 tbsp, Almonds 20g', 'Combine', 310, 24.00, 28.00, 12.00, 2),
(325, 10, 2, 'dinner', 'Paneer Tikka with Quinoa', 'Paneer 200g, Quinoa 100g, Bell peppers, Onion, Yogurt marinade, Spices', '1. Marinate paneer\n2. Grill until charred\n3. Cook quinoa\n4. Serve together', 570, 36.00, 56.00, 22.00, 30),
(326, 10, 3, 'breakfast', 'Greek Yogurt Power Bowl', 'Full-fat Greek yogurt 250g, Protein powder 1 scoop, Granola 50g, Banana 1, Berries 60g, Honey', 'Mix protein into yogurt, top with granola and fruit', 530, 36.00, 66.00, 14.00, 5),
(327, 10, 3, 'snack_1', 'Egg and Cheese Muffins', 'Eggs 3, Cheddar 40g, Spinach, Bell pepper, Baked in muffin tin', '1. Whisk eggs with veg and cheese\n2. Bake at 180°C for 18 min', 310, 24.00, 8.00, 20.00, 20),
(328, 10, 3, 'lunch', 'Chole Paneer Bowl', 'Chickpeas 120g, Paneer 120g, Brown rice 100g, Tomato gravy, Spices, Lemon', '1. Cook chickpeas and paneer in gravy\n2. Serve with rice', 570, 34.00, 68.00, 18.00, 30),
(329, 10, 3, 'snack_2', 'Peanut Butter Banana Shake', 'Whole milk 300ml, Banana 2, PB 2 tbsp, Oats 30g', 'Blend all', 520, 18.00, 68.00, 18.00, 5),
(330, 10, 3, 'dinner', 'Soya Chunks Curry with Naan', 'Soya chunks 120g, Tomato curry, Onion, Spices, Cream 40ml, Naan 2', '1. Soak soya chunks\n2. Cook in spiced curry\n3. Finish with cream\n4. Serve with naan', 570, 40.00, 68.00, 16.00, 35),
(331, 10, 4, 'breakfast', 'Protein Dosa with Egg', 'Protein dosa 2, Egg bhurji filling, Coconut chutney 50g, Sambar 100ml', 'Cook protein dosas with egg filling, serve with chutney', 490, 28.00, 60.00, 16.00, 15),
(332, 10, 4, 'snack_1', 'Nuts and Cheese', 'Mixed nuts 30g, Paneer 80g cubed, Crackers 3', 'Serve together', 360, 20.00, 20.00, 22.00, 2),
(333, 10, 4, 'lunch', 'Palak Tofu Paneer with Rice', 'Tofu 100g, Paneer 100g, Spinach 200g, Cream 40ml, Spices, Basmati rice 100g', '1. Cook spinach gravy\n2. Add tofu and paneer\n3. Serve with rice', 540, 32.00, 60.00, 20.00, 30),
(334, 10, 4, 'snack_2', 'High Protein Shake', 'Protein powder 2 scoops, Whole milk 300ml, Banana 1, Almonds 20g', 'Blend all', 510, 42.00, 46.00, 14.00, 5),
(335, 10, 4, 'dinner', 'Mushroom Soya Stir-Fry with Noodles', 'Soya chunks 100g, Mushrooms 150g, Egg noodles 150g, Bell peppers, Soy sauce, Sesame oil, Ginger', '1. Soak soya\n2. Stir-fry with mushrooms and peppers\n3. Cook noodles\n4. Combine', 540, 36.00, 70.00, 14.00, 25),
(336, 10, 5, 'breakfast', 'Whey Smoothie Bowl', 'Protein powder 2 scoops, Frozen banana, Greek yogurt 150g, Oat milk, Granola 50g, PB 1.5 tbsp', 'Blend base, top with granola and PB', 560, 44.00, 58.00, 18.00, 8),
(337, 10, 5, 'snack_1', 'Boiled Eggs and Fruit', 'Boiled eggs 3, Apple 1, Almonds 15g', 'Serve together', 320, 22.00, 22.00, 16.00, 12),
(338, 10, 5, 'lunch', 'Paneer Bhurji with Dal and Rice', 'Paneer 150g, Yellow dal 80g, Basmati rice 100g, Onion, Tomato, Spices, Ghee 1 tsp', '1. Make paneer bhurji\n2. Cook dal\n3. Cook rice\n4. Serve together', 580, 32.00, 72.00, 18.00, 30),
(339, 10, 5, 'snack_2', 'Chocolate Protein Shake', 'Protein powder 2 scoops, Whole milk 250ml, Cocoa powder 2 tsp, Banana 1', 'Blend all', 440, 40.00, 44.00, 8.00, 5),
(340, 10, 5, 'dinner', 'Rajma Masala with Naan and Paneer', 'Kidney beans 150g, Paneer 100g, Tomato curry, Butter 15g, Naan 2, Cream 30ml', '1. Cook rajma\n2. Add paneer\n3. Finish with cream and butter\n4. Serve with naan', 620, 34.00, 80.00, 20.00, 40),
(341, 10, 6, 'breakfast', 'Big Egg Breakfast', 'Eggs 4, Whole wheat toast 3, Baked beans 80g, Avocado 1/2, Tomatoes, Butter', '1. Scramble eggs\n2. Warm beans\n3. Toast bread\n4. Serve with avocado', 570, 32.00, 56.00, 22.00, 15),
(342, 10, 6, 'snack_1', 'Paneer Protein Shake', 'Paneer 100g blended, Whole milk 250ml, Banana 1, Honey 1 tbsp', 'Blend all', 440, 28.00, 46.00, 16.00, 5),
(343, 10, 6, 'lunch', 'Soya Chicken Style Wrap', 'Soya chunks 120g, Whole wheat wraps 2, Avocado, Lettuce, Tomato, Greek yogurt, Spices', '1. Cook spiced soya chunks\n2. Assemble wraps with toppings', 540, 36.00, 62.00, 18.00, 20),
(344, 10, 6, 'snack_2', 'Cottage Cheese with Fruit', 'Cottage cheese 200g, Mango 80g, Honey 1 tsp, Chia seeds 1 tbsp', 'Combine', 310, 22.00, 34.00, 8.00, 2),
(345, 10, 6, 'dinner', 'Paneer and Mixed Dal Khichdi', 'Paneer 150g, Mixed lentils 100g, Basmati rice 100g, Vegetables, Ghee 2 tsp, Spices', '1. Cook khichdi\n2. Fry paneer\n3. Mix together', 600, 34.00, 78.00, 18.00, 30),
(346, 10, 7, 'breakfast', 'Protein Paratha', 'Whole wheat paratha 3, Soya stuffing, Curd 200g, Butter 10g, Green chutney', '1. Make soya stuffing\n2. Stuff parathas\n3. Cook in butter\n4. Serve with curd', 570, 30.00, 72.00, 20.00, 30),
(347, 10, 7, 'snack_1', 'Nuts and Greek Yogurt', 'Mixed nuts 30g, Greek yogurt 200g, Honey 1 tbsp, Berries 60g', 'Combine', 370, 20.00, 36.00, 18.00, 2),
(348, 10, 7, 'lunch', 'Tofu Paneer Tikka Masala with Rice', 'Tofu 100g, Paneer 100g, Tomato curry, Cream 40ml, Spices, Basmati rice 120g', '1. Marinate and grill tofu and paneer\n2. Make curry sauce\n3. Combine\n4. Serve with rice', 580, 34.00, 68.00, 20.00, 40),
(349, 10, 7, 'snack_2', 'High Protein Smoothie', 'Protein powder 2 scoops, Whole milk 300ml, Banana 1, PB 1.5 tbsp', 'Blend all', 510, 42.00, 46.00, 16.00, 5),
(350, 10, 7, 'dinner', 'Dal Palak Paneer with Naan', 'Red lentils 80g, Paneer 150g, Spinach 150g, Tomato, Garlic, Butter, Spices, Naan 2', '1. Cook dal with spinach\n2. Add paneer\n3. Finish with butter\n4. Serve with naan', 600, 36.00, 72.00, 20.00, 35),
(351, 11, 1, 'breakfast', 'Oatmeal with Berries', 'Oats 50g, Water, Mixed berries 100g, Honey 1 tsp, Almonds 10g', 'Cook oats, top with berries', 310, 10.00, 54.00, 8.00, 10),
(352, 11, 1, 'snack_1', 'Greek Yogurt', 'Greek yogurt 150g, Berries 50g', 'Combine', 115, 14.00, 14.00, 2.00, 2),
(353, 11, 1, 'lunch', 'Grilled Chicken Salad', 'Chicken breast 150g, Mixed greens, Cherry tomatoes, Cucumber, Olive oil 1 tsp', 'Grill chicken and assemble salad', 365, 42.00, 12.00, 16.00, 20),
(354, 11, 1, 'snack_2', 'Apple and Peanut Butter', 'Apple 1, Peanut butter 1 tbsp', 'Slice apple, dip in PB', 175, 4.00, 25.00, 8.00, 2),
(355, 11, 1, 'dinner', 'Baked Fish and Vegetables', 'White fish 200g, Broccoli, Carrots, Lemon, Herbs', 'Season fish, bake at 180°C, steam veg', 340, 38.00, 20.00, 10.00, 30),
(356, 11, 2, 'breakfast', 'Scrambled Eggs on Toast', 'Eggs 2, Whole wheat toast 2, Spinach, Tomatoes', 'Scramble eggs, serve on toast with spinach', 300, 18.00, 30.00, 12.00, 10),
(357, 11, 2, 'snack_1', 'Carrot and Hummus', 'Carrots 150g, Hummus 40g', 'Slice carrots and dip', 125, 5.00, 18.00, 4.00, 3),
(358, 11, 2, 'lunch', 'Turkey Lettuce Wrap', 'Turkey breast 150g, Iceberg lettuce, Tomato, Avocado 1/4, Mustard', 'Assemble lettuce wraps', 320, 32.00, 12.00, 14.00, 10),
(359, 11, 2, 'snack_2', 'Mixed Nuts', 'Almonds 20g, Walnuts 10g', 'Mix and portion', 170, 5.00, 6.00, 15.00, 1),
(360, 11, 2, 'dinner', 'Chicken Vegetable Stir-Fry', 'Chicken breast 180g, Mixed veg 200g, Soy sauce, Garlic, Sesame oil', 'Stir-fry all together', 340, 40.00, 22.00, 12.00, 20),
(361, 11, 3, 'breakfast', 'Smoothie Bowl', 'Berries 100g, Banana 1/2, Protein powder 1 scoop, Almond milk, Granola 25g', 'Blend, top with granola', 310, 22.00, 44.00, 6.00, 8),
(362, 11, 3, 'snack_1', 'Cottage Cheese Cucumber', 'Cottage cheese 100g, Cucumber slices', 'Serve together', 95, 12.00, 7.00, 2.00, 2),
(363, 11, 3, 'lunch', 'Quinoa Buddha Bowl', 'Quinoa 80g, Chickpeas 80g, Avocado 1/4, Mixed veg, Tahini 1 tbsp', 'Assemble bowl', 380, 16.00, 52.00, 14.00, 20),
(364, 11, 3, 'snack_2', 'Celery and Peanut Butter', 'Celery sticks 4, Peanut butter 1 tbsp', 'Serve together', 105, 4.00, 6.00, 8.00, 2),
(365, 11, 3, 'dinner', 'Grilled Chicken Sweet Potato', 'Chicken breast 200g, Sweet potato 150g, Green beans, Olive oil 1 tsp', '1. Grill chicken\n2. Bake sweet potato\n3. Steam beans', 360, 42.00, 35.00, 8.00, 30),
(366, 11, 4, 'breakfast', 'Boiled Eggs and Fruit', 'Boiled eggs 2, Whole wheat toast 1, Orange 1, Almonds 10g', 'Boil eggs, serve with toast and fruit', 285, 16.00, 34.00, 12.00, 12),
(367, 11, 4, 'snack_1', 'Low-Fat Yogurt', 'Low-fat yogurt 150g, Kiwi 1', 'Combine', 150, 10.00, 20.00, 2.00, 2),
(368, 11, 4, 'lunch', 'Tuna Salad', 'Tuna 150g, Mixed greens, Tomato, Cucumber, Olive oil 1 tsp, Lemon', 'Assemble salad', 295, 32.00, 10.00, 14.00, 10),
(369, 11, 4, 'snack_2', 'Rice Cake and Avocado', 'Rice cakes 2, Avocado 1/4, Chilli flakes', 'Mash avocado on rice cakes', 160, 4.00, 20.00, 8.00, 3),
(370, 11, 4, 'dinner', 'Baked Salmon and Greens', 'Salmon 180g, Asparagus 150g, Spinach, Garlic, Olive oil 1 tsp, Lemon', '1. Bake salmon\n2. Roast asparagus\n3. Wilt spinach', 370, 38.00, 12.00, 18.00, 25),
(371, 11, 5, 'breakfast', 'Protein Smoothie', 'Protein powder 1 scoop, Low-fat milk 200ml, Banana 1/2, Oats 30g', 'Blend all', 310, 26.00, 38.00, 6.00, 5),
(372, 11, 5, 'snack_1', 'Veggie Sticks and Hummus', 'Bell pepper, Celery, Carrot, Hummus 40g', 'Slice and dip', 120, 5.00, 16.00, 5.00, 5),
(373, 11, 5, 'lunch', 'Chicken Lettuce Tacos', 'Chicken breast 160g, Lettuce cups, Salsa, Avocado 1/4, Lime, Cumin', '1. Cook spiced chicken\n2. Assemble in lettuce cups', 310, 36.00, 8.00, 14.00, 20),
(374, 11, 5, 'snack_2', 'Boiled Egg', 'Boiled eggs 2, Salt, Pepper', ' Boil and season', 140, 12.00, 1.00, 10.00, 12),
(375, 11, 5, 'dinner', 'Turkey Meatballs and Zucchini Noodles', 'Turkey mince 200g, Zucchini 300g spiralised, Tomato sauce, Garlic, Herbs', '1. Make meatballs\n2. Spiralise zucchini\n3. Heat sauce\n4. Serve', 350, 38.00, 22.00, 12.00, 30),
(376, 11, 6, 'breakfast', 'Veggie Omelette', 'Eggs 2, Egg white 2, Spinach, Mushrooms, Tomato, Olive oil 1 tsp', 'Whisk eggs, cook with veg', 260, 22.00, 8.00, 16.00, 10),
(377, 11, 6, 'snack_1', 'Apple and Almonds', 'Apple 1, Almonds 15g', 'Serve together', 165, 4.00, 24.00, 8.00, 1),
(378, 11, 6, 'lunch', 'Prawn and Avocado Salad', 'King prawns 150g, Avocado 1/4, Mixed greens, Tomato, Lime dressing', 'Assemble and dress salad', 300, 26.00, 10.00, 18.00, 10),
(379, 11, 6, 'snack_2', 'Cucumber Cream Cheese', 'Cucumber 1/2, Cream cheese 25g, Dill', 'Slice cucumber and top with cream cheese', 90, 3.00, 5.00, 7.00, 3),
(380, 11, 6, 'dinner', 'Beef Vegetable Soup', 'Lean beef strips 180g, Mixed veg, Low-sodium stock, Herbs, Tomatoes', 'Simmer all together for 30 min', 320, 34.00, 18.00, 10.00, 35),
(381, 11, 7, 'breakfast', 'Overnight Oats Light', 'Oats 45g, Low-fat milk 180ml, Chia seeds 1 tbsp, Berries 60g', 'Mix and refrigerate overnight', 280, 12.00, 44.00, 6.00, 5),
(382, 11, 7, 'snack_1', 'Protein Yogurt', 'Greek yogurt 150g, Protein powder 1 scoop', 'Mix together', 210, 28.00, 12.00, 2.00, 2),
(383, 11, 7, 'lunch', 'Chicken and Vegetable Soup', 'Chicken breast 150g, Mixed veg, Stock, Whole wheat bread 1', 'Simmer and serve with bread', 340, 32.00, 30.00, 8.00, 25),
(384, 11, 7, 'snack_2', 'Mixed Berries', 'Mixed berries 150g, Mint', 'Serve fresh', 70, 1.00, 17.00, 0.00, 1),
(385, 11, 7, 'dinner', 'Baked Cod with Ratatouille', 'Cod fillet 200g, Zucchini, Eggplant, Tomatoes, Bell peppers, Olive oil 1 tsp, Herbs', '1. Make ratatouille\n2. Bake cod on top', 330, 36.00, 22.00, 8.00, 35),
(386, 12, 1, 'breakfast', 'Moong Dal Chilla', 'Moong dal batter 100g, Onion, Tomato, Green chilli, Oil 1 tsp, Green chutney', 'Make thin pancakes, serve with chutney', 280, 16.00, 40.00, 6.00, 20),
(387, 12, 1, 'snack_1', 'Fruit Bowl', 'Apple 1/2, Pear 1/2, Berries 60g', 'Cube and combine', 100, 1.00, 24.00, 0.00, 3),
(388, 12, 1, 'lunch', 'Dal and Vegetable Khichdi', 'Yellow dal 60g, Rice 60g, Mixed veg, Cumin, Turmeric, Ghee 1/2 tsp', 'Cook together in pressure cooker', 320, 14.00, 54.00, 6.00, 20),
(389, 12, 1, 'snack_2', 'Cucumber Raita', 'Cucumber 100g, Low-fat curd 150g, Cumin, Mint', ' Mix and serve chilled', 100, 7.00, 12.00, 2.00, 3),
(390, 12, 1, 'dinner', 'Palak Dal with Roti', 'Spinach 150g, Red lentils 80g, Whole wheat roti 2, Garlic, Cumin, Ghee 1/2 tsp', '1. Cook lentils with spinach\n2. Temper\n3. Serve with roti', 380, 18.00, 56.00, 8.00, 25),
(391, 12, 2, 'breakfast', 'Vegetable Poha', 'Poha 70g, Peas, Onion, Tomato, Mustard seeds, Lemon, Oil 1 tsp', '1. Wash poha\n2. Temper seeds\n3. Add veg and poha', 270, 8.00, 50.00, 4.00, 15),
(392, 12, 2, 'snack_1', 'Sprouts Salad', 'Mixed sprouts 80g, Tomato, Onion, Lemon, Chaat masala', 'Mix and serve', 115, 8.00, 18.00, 1.00, 5),
(393, 12, 2, 'lunch', 'Lauki Moong Dal with Roti', 'Bottle gourd 150g, Moong dal 80g, Whole wheat roti 2, Spices, Ghee 1/2 tsp', 'Cook dal with lauki, serve with roti', 340, 16.00, 54.00, 6.00, 25),
(394, 12, 2, 'snack_2', 'Masala Chaas', 'Low-fat buttermilk 250ml, Cumin powder, Mint, Salt', 'Mix and serve chilled', 75, 5.00, 10.00, 1.00, 2),
(395, 12, 2, 'dinner', 'Baingan Bharta with Roti', 'Eggplant 250g, Onion, Tomato, Spices, Coriander, Whole wheat roti 2, Oil 1 tsp', '1. Roast eggplant\n2. Mash and cook with spices\n3. Serve with roti', 320, 8.00, 52.00, 8.00, 30),
(396, 12, 3, 'breakfast', 'Besan Omelette', 'Besan 60g, Onion, Tomato, Green chilli, Coriander, Oil 1 tsp', 'Make thick pancake, serve with chutney', 265, 12.00, 40.00, 6.00, 15),
(397, 12, 3, 'snack_1', 'Dhokla', 'Dhokla 3 pieces, Green chutney 20g', 'Serve together', 180, 8.00, 30.00, 4.00, 5),
(398, 12, 3, 'lunch', 'Chole Salad Bowl', 'Chickpeas 100g, Cucumber, Tomato, Onion, Lemon, Coriander, Pomegranate', 'Toss and serve', 260, 12.00, 42.00, 5.00, 10),
(399, 12, 3, 'snack_2', 'Low-Fat Dahi', 'Low-fat curd 150g, Berries 50g, Honey 1/2 tsp', 'Combine', 140, 10.00, 18.00, 2.00, 2),
(400, 12, 3, 'dinner', 'Vegetable Clear Soup with Roti', 'Mixed veg 200g, Low-sodium stock, Whole wheat roti 2, Herbs, Ginger', 'Simmer veg in stock, serve with roti', 280, 8.00, 48.00, 6.00, 20),
(401, 12, 4, 'breakfast', 'Idli and Sambar', 'Idli 3, Sambar 100ml, Coconut chutney 30g', 'Serve together', 285, 8.00, 54.00, 4.00, 10),
(402, 12, 4, 'snack_1', 'Makhana', 'Roasted makhana 30g, Salt, Herbs', 'Dry roast and season', 115, 4.00, 22.00, 1.00, 5),
(403, 12, 4, 'lunch', 'Rajma Soup Bowl', 'Kidney beans 100g, Tomato, Onion, Spices, Low-sodium stock, Coriander', 'Cook beans in spiced broth', 270, 14.00, 44.00, 4.00, 30),
(404, 12, 4, 'snack_2', 'Fruit Chaat', 'Apple, Orange, Pomegranate, Lemon, Chaat masala', 'Cube fruit and combine', 140, 2.00, 34.00, 0.00, 5),
(405, 12, 4, 'dinner', 'Mixed Vegetable Curry Light with Roti', 'Mixed veg 200g, Tomato gravy light, Spices, Oil 1 tsp, Whole wheat roti 2', '1. Cook veg curry\n2. Serve with roti', 340, 10.00, 56.00, 8.00, 25),
(406, 12, 5, 'breakfast', 'Upma Light', 'Semolina 60g, Mixed veg, Mustard seeds, Curry leaves, Oil 1 tsp', 'Cook semolina with veg and tempering', 265, 8.00, 48.00, 4.00, 15),
(407, 12, 5, 'snack_1', 'Cucumber Mint Water and Nuts', 'Cucumber slices 100g, Almonds 15g', 'Serve together', 115, 4.00, 10.00, 8.00, 2),
(408, 12, 5, 'lunch', 'Egg Curry Light with Rice', 'Eggs 2, Tomato curry light, Brown rice 60g, Spices, Oil 1 tsp', 'Cook egg curry, serve with rice', 330, 18.00, 44.00, 8.00, 25),
(409, 12, 5, 'snack_2', 'Sattu Drink', 'Sattu 30g, Water, Lemon, Black salt, Cumin', 'Mix and serve', 115, 6.00, 20.00, 2.00, 2),
(410, 12, 5, 'dinner', 'Tofu and Spinach Stir-Fry with Roti', 'Tofu 150g, Spinach 150g, Garlic, Soy sauce, Oil 1 tsp, Whole wheat roti 2', '1. Fry tofu\n2. Stir-fry spinach\n3. Combine\n4. Serve with roti', 340, 22.00, 44.00, 8.00, 20),
(411, 12, 6, 'breakfast', 'Oats Chilla', 'Oats 60g, Besan 30g, Onion, Tomato, Spices, Oil 1 tsp', 'Make savoury oat pancakes', 270, 10.00, 44.00, 6.00, 15),
(412, 12, 6, 'snack_1', 'Amla and Carrot Sticks', 'Amla 1, Carrot sticks 100g, Chaat masala', 'Serve fresh', 80, 2.00, 18.00, 0.00, 3),
(413, 12, 6, 'lunch', 'Vegetable Dalia', 'Dalia 60g, Mixed veg, Onion, Tomato, Spices, Ghee 1/2 tsp', 'Cook broken wheat with veg', 300, 10.00, 52.00, 5.00, 20),
(414, 12, 6, 'snack_2', 'Chaas and Boiled Egg', 'Buttermilk 200ml, Boiled egg 1', 'Serve together', 140, 10.00, 10.00, 5.00, 5),
(415, 12, 6, 'dinner', 'Dal Soup with Toast', 'Yellow dal 80g, Mixed veg, Low-sodium stock, Spices, Whole wheat toast 2', 'Blend dal into soup, serve with toast', 310, 16.00, 48.00, 6.00, 20),
(416, 12, 7, 'breakfast', 'Vegetable Uttapam', 'Rice batter 100ml, Onion, Tomato, Bell pepper, Oil 1 tsp, Coconut chutney 30g', 'Cook thick uttapam, serve with chutney', 280, 8.00, 50.00, 6.00, 15),
(417, 12, 7, 'snack_1', 'Low-Fat Yogurt Fruit', 'Low-fat yogurt 150g, Mango cubes 60g', 'Combine', 155, 8.00, 26.00, 2.00, 2),
(418, 12, 7, 'lunch', 'Moong Dal Salad', 'Sprouted moong 100g, Tomato, Cucumber, Onion, Lemon, Coriander, Pomegranate', 'Mix and serve fresh', 200, 12.00, 32.00, 2.00, 5),
(419, 12, 7, 'snack_2', 'Roasted Peanuts', 'Peanuts 25g, Salt', 'Dry roast peanuts', 145, 7.00, 5.00, 12.00, 5),
(420, 12, 7, 'dinner', 'Palak Tofu with Roti', 'Tofu 150g, Spinach 200g, Onion, Tomato, Spices, Cream 20ml, Whole wheat roti 2', '1. Blend spinach\n2. Cook spice base\n3. Add tofu\n4. Serve with roti', 380, 22.00, 50.00, 10.00, 30),
(421, 13, 1, 'breakfast', 'Chia Oat Pudding', 'Chia seeds 3 tbsp, Oat milk 200ml, Berries 80g, Almond butter 1 tbsp', 'Mix chia and milk, refrigerate overnight, top with berries', 320, 10.00, 44.00, 14.00, 5),
(422, 13, 1, 'snack_1', 'Edamame', 'Edamame 100g, Sea salt', 'Boil and season', 120, 11.00, 10.00, 5.00, 10),
(423, 13, 1, 'lunch', 'Lentil Vegetable Soup', 'Red lentils 80g, Mixed veg, Vegetable stock, Cumin, Turmeric, Lemon', 'Simmer all together', 280, 14.00, 46.00, 4.00, 25),
(424, 13, 1, 'snack_2', 'Apple and Almonds', 'Apple 1, Almonds 12g', 'Serve together', 155, 4.00, 24.00, 6.00, 1),
(425, 13, 1, 'dinner', 'Tofu and Vegetable Stir-Fry', 'Firm tofu 180g, Mixed veg 200g, Tamari, Sesame oil, Ginger, Garlic', '1. Press and fry tofu\n2. Stir-fry veg\n3. Combine', 310, 22.00, 26.00, 12.00, 20),
(426, 13, 2, 'breakfast', 'Green Smoothie Bowl', 'Spinach 50g, Banana 1, Oat milk 150ml, Berries 80g, Granola 25g, Chia seeds', 'Blend, pour in bowl, top with granola', 320, 8.00, 56.00, 10.00, 8),
(427, 13, 2, 'snack_1', 'Cucumber and Hummus', 'Cucumber 150g, Hummus 50g', 'Slice and dip', 130, 6.00, 14.00, 6.00, 3),
(428, 13, 2, 'lunch', 'Chickpea Salad', 'Chickpeas 120g, Cucumber, Tomato, Red onion, Olive oil 1 tsp, Lemon, Parsley', 'Toss all together', 280, 12.00, 40.00, 8.00, 10),
(429, 13, 2, 'snack_2', 'Mixed Nuts', 'Almonds 15g, Walnuts 10g', 'Mix and portion', 150, 5.00, 5.00, 13.00, 1),
(430, 13, 2, 'dinner', 'Black Bean Tacos Lettuce', 'Black beans 150g, Lettuce cups, Salsa, Avocado 1/4, Lime, Cumin', 'Assemble lettuce cups with beans', 300, 14.00, 42.00, 10.00, 15),
(431, 13, 3, 'breakfast', 'Overnight Oats Vegan', 'Oats 50g, Oat milk 160ml, Chia seeds 1 tbsp, Berries 60g, Almond butter 1 tbsp', 'Mix and refrigerate', 305, 9.00, 48.00, 10.00, 5),
(432, 13, 3, 'snack_1', 'Roasted Chickpeas', 'Chickpeas 80g, Olive oil 1 tsp, Paprika', 'Roast at 200°C', 170, 9.00, 26.00, 4.00, 28),
(433, 13, 3, 'lunch', 'Quinoa Vegetable Bowl', 'Quinoa 80g, Roasted veg 200g, Spinach, Lemon, Olive oil 1 tsp', 'Assemble bowl', 330, 12.00, 50.00, 10.00, 25),
(434, 13, 3, 'snack_2', 'Fresh Fruit', 'Mango 80g, Orange 1', 'Serve fresh', 120, 2.00, 30.00, 0.00, 3),
(435, 13, 3, 'dinner', 'Red Lentil Dhal', 'Red lentils 100g, Tomatoes, Onion, Cumin, Turmeric, Brown rice 60g', 'Cook dhal, serve with rice', 340, 16.00, 56.00, 6.00, 25),
(436, 13, 4, 'breakfast', 'Tofu Scramble', 'Firm tofu 150g, Turmeric, Spinach, Tomato, Whole wheat toast 1', 'Scramble tofu, serve on toast', 295, 20.00, 32.00, 12.00, 15),
(437, 13, 4, 'snack_1', 'Fruit Smoothie', 'Oat milk 200ml, Banana 1, Berries 60g', 'Blend', 220, 4.00, 46.00, 4.00, 5),
(438, 13, 4, 'lunch', 'Vegan Wrap', 'Whole wheat tortilla 1, Hummus 50g, Roasted veg, Avocado 1/4, Spinach', 'Assemble and roll', 320, 10.00, 46.00, 12.00, 10),
(439, 13, 4, 'snack_2', 'Celery and Almond Butter', 'Celery sticks 4, Almond butter 1 tbsp', 'Serve together', 110, 4.00, 5.00, 9.00, 2),
(440, 13, 4, 'dinner', 'Vegetable Curry with Cauliflower Rice', 'Mixed veg 200g, Coconut milk 80ml, Curry paste, Cauliflower rice 200g', '1. Make curry\n2. Pulse cauliflower\n3. Serve', 280, 8.00, 32.00, 14.00, 25),
(441, 13, 5, 'breakfast', 'Acai Smoothie Bowl', 'Acai powder 2 tbsp, Banana 1, Oat milk 120ml, Granola 25g, Berries 60g', 'Blend base, top with granola', 305, 6.00, 56.00, 10.00, 8),
(442, 13, 5, 'snack_1', 'Veggie Sticks', 'Carrot, Celery, Bell pepper, Hummus 40g', 'Slice veg and dip', 110, 5.00, 14.00, 4.00, 5),
(443, 13, 5, 'lunch', 'Tofu Poke Bowl', 'Tofu 150g marinated, Brown rice 70g, Edamame 60g, Cucumber, Tamari, Sesame', 'Assemble bowl', 360, 22.00, 44.00, 12.00, 20),
(444, 13, 5, 'snack_2', 'Seeds Mix', 'Pumpkin seeds 15g, Sunflower seeds 15g, Raisins 15g', 'Mix and portion', 160, 6.00, 18.00, 8.00, 1),
(445, 13, 5, 'dinner', 'Tempeh Stir-Fry', 'Tempeh 150g, Mixed veg 200g, Brown rice 60g, Tamari, Sesame oil', 'Cook and serve', 360, 24.00, 44.00, 12.00, 25),
(446, 13, 6, 'breakfast', 'Millet Porridge', 'Millet 60g, Oat milk 200ml, Berries 80g, Almonds 12g, Cinnamon', 'Cook millet in oat milk, top with berries', 310, 8.00, 56.00, 8.00, 20),
(447, 13, 6, 'snack_1', 'Fresh Fruit Salad', 'Mixed seasonal fruit 150g', 'Cube and combine', 100, 1.00, 24.00, 0.00, 5),
(448, 13, 6, 'lunch', 'Jackfruit and Vegetable Curry', 'Jackfruit 150g, Mixed veg, Coconut milk 80ml, Spices, Brown rice 70g', 'Cook curry, serve over rice', 320, 8.00, 56.00, 10.00, 30),
(449, 13, 6, 'snack_2', 'Nuts and Seeds', 'Almonds 15g, Pumpkin seeds 10g', 'Serve together', 135, 5.00, 6.00, 11.00, 1),
(450, 13, 6, 'dinner', 'Lentil and Spinach Soup', 'Green lentils 100g, Spinach 100g, Vegetable stock, Garlic, Cumin, Whole grain bread 1', 'Simmer and serve with bread', 310, 16.00, 46.00, 6.00, 25),
(451, 13, 7, 'breakfast', 'Vegan French Toast', 'Whole wheat bread 2, Flax egg, Oat milk, Cinnamon, Berries 80g, Maple syrup 1 tsp', 'Make flax egg, dip bread, cook, top with berries', 310, 8.00, 54.00, 10.00, 15),
(452, 13, 7, 'snack_1', 'Banana and Almond Butter', 'Banana 1/2, Almond butter 1 tbsp', 'Slice and dip', 145, 4.00, 20.00, 6.00, 2),
(453, 13, 7, 'lunch', 'Buddha Bowl', 'Brown rice 70g, Chickpeas 100g, Roasted veg, Avocado 1/4, Tahini 1 tbsp, Lemon', 'Assemble bowl', 370, 14.00, 52.00, 14.00, 25),
(454, 13, 7, 'snack_2', 'Cucumber Water and Almonds', 'Cucumber slices, Almonds 15g', 'Serve together', 90, 4.00, 6.00, 7.00, 2),
(455, 13, 7, 'dinner', 'Vegan Chilli', 'Kidney beans 100g, Black beans 80g, Tomatoes, Bell peppers, Corn 60g, Cumin, Chilli', 'Simmer all together', 310, 16.00, 52.00, 6.00, 30),
(456, 14, 1, 'breakfast', 'Poached Eggs and Smoked Salmon', 'Eggs 2, Smoked salmon 60g, Whole wheat toast 1, Spinach, Lemon', 'Poach eggs, serve on toast with salmon', 330, 26.00, 24.00, 14.00, 12),
(457, 14, 1, 'snack_1', 'Greek Yogurt', 'Greek yogurt 150g, Berries 50g', 'Combine', 115, 14.00, 14.00, 2.00, 2),
(458, 14, 1, 'lunch', 'Tuna Salad', 'Tuna 150g, Mixed greens, Cherry tomatoes, Cucumber, Olive oil 1 tsp, Lemon', 'Assemble salad', 280, 30.00, 10.00, 12.00, 10),
(459, 14, 1, 'snack_2', 'Apple and Almonds', 'Apple 1, Almonds 12g', 'Serve together', 155, 4.00, 24.00, 6.00, 1),
(460, 14, 1, 'dinner', 'Baked Salmon and Vegetables', 'Salmon 180g, Asparagus, Broccoli, Olive oil 1 tsp, Lemon, Herbs', 'Season and bake salmon with veg', 360, 38.00, 12.00, 18.00, 25),
(461, 14, 2, 'breakfast', 'Sardines on Toast', 'Sardines 100g, Whole wheat toast 1, Avocado 1/4, Tomato, Lemon', 'Top toast with avocado and sardines', 320, 22.00, 26.00, 16.00, 8),
(462, 14, 2, 'snack_1', 'Cucumber and Hummus', 'Cucumber 150g, Hummus 40g', 'Slice and dip', 120, 5.00, 16.00, 5.00, 3),
(463, 14, 2, 'lunch', 'Prawn and Lettuce Wrap', 'King prawns 150g, Lettuce cups, Avocado 1/4, Salsa, Lime', 'Assemble lettuce wraps', 280, 26.00, 12.00, 14.00, 15),
(464, 14, 2, 'snack_2', 'Fruit and Nuts', 'Orange 1, Almonds 15g', 'Serve together', 150, 4.00, 22.00, 6.00, 1),
(465, 14, 2, 'dinner', 'Grilled Sea Bass with Vegetables', 'Sea bass 200g, Broccoli, Carrot, Zucchini, Olive oil 1 tsp, Herbs', 'Grill fish, roast veg', 340, 36.00, 18.00, 12.00, 25),
(466, 14, 3, 'breakfast', 'Egg White Omelette', 'Egg whites 4, Egg 1, Spinach, Mushrooms, Tomato, Olive oil 1 tsp', 'Whisk and cook omelette', 225, 22.00, 8.00, 12.00, 10),
(467, 14, 3, 'snack_1', 'Low-Fat Yogurt and Berries', 'Low-fat yogurt 150g, Mixed berries 60g', 'Combine', 130, 10.00, 18.00, 2.00, 2),
(468, 14, 3, 'lunch', 'Tuna Whole Wheat Wrap', 'Tuna 140g, Whole wheat wrap 1, Lettuce, Tomato, Cucumber, Light mayo 1 tsp', 'Assemble wrap', 310, 28.00, 36.00, 6.00, 10),
(469, 14, 3, 'snack_2', 'Celery and Cream Cheese', 'Celery sticks 4, Light cream cheese 25g', 'Fill celery with cream cheese', 90, 3.00, 5.00, 7.00, 2),
(470, 14, 3, 'dinner', 'Baked Cod and Ratatouille', 'Cod fillet 200g, Zucchini, Eggplant, Tomatoes, Bell peppers, Olive oil 1 tsp, Herbs', 'Roast veg, bake cod on top', 310, 34.00, 22.00, 8.00, 35),
(471, 14, 4, 'breakfast', 'Smoked Mackerel and Cucumber Toast', 'Smoked mackerel 80g, Whole wheat toast 1, Cucumber, Cream cheese light 20g, Dill', 'Assemble and serve', 300, 22.00, 22.00, 14.00, 8),
(472, 14, 4, 'snack_1', 'Mixed Berries', 'Mixed berries 150g', 'Serve fresh', 65, 1.00, 16.00, 0.00, 1),
(473, 14, 4, 'lunch', 'Fish and Vegetable Soup', 'White fish 160g, Mixed veg, Low-sodium stock, Herbs, Tomatoes', 'Simmer together', 270, 28.00, 18.00, 8.00, 25),
(474, 14, 4, 'snack_2', 'Cottage Cheese and Crackers', 'Cottage cheese 100g, Rice cakes 2', 'Serve together', 155, 12.00, 20.00, 4.00, 2),
(475, 14, 4, 'dinner', 'Grilled Prawn and Salad', 'King prawns 180g, Mixed greens, Avocado 1/4, Tomato, Lime dressing', 'Grill prawns, assemble salad', 300, 28.00, 10.00, 16.00, 15),
(476, 14, 5, 'breakfast', 'Shakshuka Light', 'Eggs 2, Canned tomatoes, Bell pepper, Garlic, Cumin, Paprika, Feta 20g', 'Cook eggs in spiced tomato sauce', 270, 18.00, 18.00, 14.00, 20),
(477, 14, 5, 'snack_1', 'Apple and Cheese', 'Apple 1, Low-fat mozzarella 40g', 'Serve together', 165, 8.00, 22.00, 5.00, 1),
(478, 14, 5, 'lunch', 'Salmon Salad Bowl', 'Salmon 160g, Mixed greens, Quinoa 60g, Cucumber, Tomato, Lemon dressing', 'Assemble and dress', 370, 34.00, 28.00, 14.00, 20),
(479, 14, 5, 'snack_2', 'Nuts and Seeds', 'Almonds 12g, Pumpkin seeds 10g', 'Mix and portion', 120, 5.00, 4.00, 10.00, 1),
(480, 14, 5, 'dinner', 'Baked Trout with Steamed Vegetables', 'Trout 200g, Broccoli, Green beans, Carrots, Olive oil 1 tsp, Lemon, Herbs', 'Season and bake trout, steam veg', 350, 38.00, 16.00, 16.00, 30),
(481, 14, 6, 'breakfast', 'Poached Eggs and Asparagus', 'Eggs 2, Asparagus 100g, Whole wheat toast 1, Olive oil drizzle', 'Poach eggs, grill asparagus, serve on toast', 280, 18.00, 26.00, 12.00, 15),
(482, 14, 6, 'snack_1', 'Low-Fat Yogurt', 'Low-fat yogurt 150g, Kiwi 1', 'Combine', 140, 10.00, 20.00, 2.00, 2),
(483, 14, 6, 'lunch', 'Tuna Nicoise Light', 'Tuna 140g, Boiled eggs 1, Green beans, Tomatoes, Olives 8, Light dressing', 'Assemble salad', 310, 30.00, 12.00, 16.00, 15),
(484, 14, 6, 'snack_2', 'Veggie Sticks and Hummus', 'Mixed veg sticks, Hummus 40g', 'Slice and dip', 110, 5.00, 14.00, 4.00, 5),
(485, 14, 6, 'dinner', 'Prawn and Zucchini Noodles', 'King prawns 180g, Zucchini 300g spiralised, Tomato sauce, Garlic, Olive oil 1 tsp', 'Spiralise zucchini, cook sauce, add prawns', 300, 28.00, 18.00, 12.00, 20),
(486, 14, 7, 'breakfast', 'Egg and Avocado Toast', 'Eggs 2, Whole wheat toast 1, Avocado 1/4, Chilli flakes', 'Toast bread, mash avocado, top with eggs', 305, 16.00, 26.00, 16.00, 10),
(487, 14, 7, 'snack_1', 'Fruit Salad', 'Mixed seasonal fruit 150g', 'Cube and combine', 100, 1.00, 24.00, 0.00, 5),
(488, 14, 7, 'lunch', 'Grilled Mackerel with Salad', 'Mackerel fillet 180g, Mixed greens, Tomato, Cucumber, Olive oil 1 tsp, Lemon', 'Grill mackerel, assemble salad', 340, 32.00, 10.00, 20.00, 20),
(489, 14, 7, 'snack_2', 'Boiled Egg and Almonds', 'Boiled egg 1, Almonds 15g', 'Serve together', 155, 10.00, 4.00, 12.00, 12),
(490, 14, 7, 'dinner', 'Seafood and Vegetable Stir-Fry', 'Mixed seafood 200g, Mixed veg 200g, Tamari, Ginger, Garlic, Sesame oil', 'Stir-fry all together', 310, 30.00, 18.00, 12.00, 20),
(491, 15, 1, 'breakfast', 'Veggie Omelette', 'Eggs 3, Spinach, Mushrooms, Bell pepper, Olive oil 1 tsp, Feta 20g', 'Whisk eggs, cook with veg, top with feta', 285, 22.00, 6.00, 20.00, 10),
(492, 15, 1, 'snack_1', 'Celery and Almond Butter', 'Celery sticks 4, Almond butter 1.5 tbsp', 'Serve together', 130, 4.00, 5.00, 11.00, 2),
(493, 15, 1, 'lunch', 'Chicken Lettuce Wraps', 'Chicken breast 200g, Iceberg lettuce, Avocado, Tomato, Lime, Cumin', 'Cook and assemble lettuce wraps', 320, 38.00, 8.00, 14.00, 20),
(494, 15, 1, 'snack_2', 'Hard-Boiled Eggs', 'Eggs 2, Salt, Pepper', 'Boil and serve', 140, 12.00, 1.00, 10.00, 12),
(495, 15, 1, 'dinner', 'Grilled Salmon and Asparagus', 'Salmon 200g, Asparagus 200g, Garlic, Olive oil 1 tbsp, Lemon, Herbs', 'Grill salmon and roast asparagus', 385, 42.00, 6.00, 22.00, 20),
(496, 15, 2, 'breakfast', 'Smoked Salmon and Avocado', 'Smoked salmon 100g, Avocado 1/2, Cucumber, Lemon, Capers', 'Arrange on plate', 285, 22.00, 6.00, 20.00, 5),
(497, 15, 2, 'snack_1', 'Mixed Seeds and Nuts', 'Almonds 20g, Pumpkin seeds 15g, Walnuts 10g', 'Mix and portion', 205, 7.00, 6.00, 18.00, 1),
(498, 15, 2, 'lunch', 'Tuna Stuffed Avocado', 'Tuna 150g, Avocado 1, Light mayo 1 tbsp, Celery, Lemon', 'Mix tuna, fill avocado halves', 335, 28.00, 8.00, 22.00, 10),
(499, 15, 2, 'snack_2', 'String Cheese', 'Mozzarella string cheese 2 sticks', 'Serve as is', 120, 14.00, 2.00, 6.00, 1),
(500, 15, 2, 'dinner', 'Zucchini Noodles and Meatballs', 'Lean beef meatballs 200g, Zucchini 300g, Tomato sauce, Garlic, Basil, Parmesan 20g', '1. Make meatballs\n2. Spiralise zucchini\n3. Heat sauce\n4. Serve', 355, 36.00, 12.00, 18.00, 30),
(501, 15, 3, 'breakfast', 'Bacon and Egg Cups', 'Turkey bacon 2, Eggs 2, Spinach, Cherry tomatoes', 'Bake bacon cups with eggs at 180°C 15 min', 240, 22.00, 3.00, 16.00, 18),
(502, 15, 3, 'snack_1', 'Cucumber and Cream Cheese', 'Cucumber 1, Cream cheese 40g, Dill, Salt', 'Slice cucumber, top with cream cheese', 110, 4.00, 5.00, 9.00, 3),
(503, 15, 3, 'lunch', 'Beef and Broccoli', 'Lean beef strips 180g, Broccoli 250g, Garlic, Ginger, Soy sauce low-sodium, Sesame oil', 'Stir-fry beef and broccoli', 345, 36.00, 12.00, 18.00, 20),
(504, 15, 3, 'snack_2', 'Olives and Cheese', 'Green olives 10, Mozzarella 40g', 'Serve together', 150, 9.00, 3.00, 12.00, 1),
(505, 15, 3, 'dinner', 'Baked Chicken with Cauliflower', 'Chicken breast 200g, Cauliflower 250g, Olive oil, Paprika, Garlic, Herbs', 'Season all and bake at 200°C 35 min', 360, 40.00, 8.00, 18.00, 40),
(506, 15, 4, 'breakfast', 'Keto Egg Muffins', 'Eggs 4, Bacon 50g, Cheese 30g, Spinach, Bell pepper', 'Bake in muffin tin at 180°C 18 min', 310, 26.00, 4.00, 22.00, 20),
(507, 15, 4, 'snack_1', 'Cheese Cubes', 'Cheddar 40g, Cucumber slices 100g', 'Serve together', 160, 9.00, 5.00, 12.00, 2),
(508, 15, 4, 'lunch', 'Chicken Avocado Salad', 'Chicken breast 180g, Avocado 1/2, Mixed greens, Tomato, Olive oil 1 tsp, Lemon', 'Grill chicken and assemble salad', 380, 38.00, 10.00, 22.00, 20),
(509, 15, 4, 'snack_2', 'Hard-Boiled Eggs and Olives', 'Boiled eggs 2, Olives 8', 'Serve together', 185, 12.00, 2.00, 14.00, 12),
(510, 15, 4, 'dinner', 'Salmon with Creamed Spinach', 'Salmon 200g, Spinach 200g, Cream 50ml, Garlic, Butter 10g, Lemon', '1. Pan fry salmon\n2. Wilt spinach in butter and cream\n3. Serve', 405, 40.00, 6.00, 26.00, 20),
(511, 15, 5, 'breakfast', 'Scrambled Eggs with Cheese', 'Eggs 3, Cheddar 30g, Butter 1 tsp, Spinach, Salt, Pepper', 'Scramble eggs with cheese and spinach', 285, 22.00, 4.00, 22.00, 10),
(512, 15, 5, 'snack_1', 'Nuts and Seeds', 'Almonds 20g, Sunflower seeds 15g', 'Mix and portion', 180, 7.00, 6.00, 16.00, 1),
(513, 15, 5, 'lunch', 'Prawn Cauliflower Fried Rice', 'King prawns 180g, Cauliflower rice 300g, Eggs 2, Soy sauce, Sesame oil, Garlic', 'Stir-fry cauliflower rice with prawns and eggs', 330, 34.00, 8.00, 18.00, 20),
(514, 15, 5, 'snack_2', 'Celery and Guacamole', 'Celery sticks, Guacamole 60g', 'Serve together', 130, 2.00, 7.00, 12.00, 5),
(515, 15, 5, 'dinner', 'Turkey Lettuce Tacos', 'Turkey mince 200g, Iceberg lettuce cups, Salsa, Avocado 1/4, Coriander, Cumin', '1. Cook spiced turkey\n2. Assemble lettuce cups', 345, 38.00, 8.00, 18.00, 20),
(516, 15, 6, 'breakfast', 'Smoked Salmon Roll-Ups', 'Smoked salmon 120g, Cream cheese 50g, Cucumber, Capers, Dill', 'Roll salmon around cream cheese and cucumber', 310, 24.00, 4.00, 22.00, 5),
(517, 15, 6, 'snack_1', 'Boiled Eggs and Cheese', 'Boiled eggs 2, Cheddar 30g', 'Serve together', 230, 18.00, 2.00, 18.00, 12),
(518, 15, 6, 'lunch', 'Beef Salad Bowl', 'Lean beef steak 180g, Mixed greens, Avocado 1/2, Cherry tomatoes, Blue cheese 20g, Olive oil dressing', 'Grill steak, assemble salad', 405, 38.00, 8.00, 24.00, 25),
(519, 15, 6, 'snack_2', 'Olives and Nuts', 'Green olives 10, Almonds 20g', 'Serve together', 185, 5.00, 6.00, 17.00, 1),
(520, 15, 6, 'dinner', 'Chicken Thigh with Roasted Veg', 'Chicken thighs 220g, Zucchini, Bell peppers, Onion, Olive oil 1 tbsp, Herbs, Paprika', 'Season and roast at 200°C 35 min', 385, 38.00, 10.00, 22.00, 40),
(521, 15, 7, 'breakfast', 'Chia Egg Pudding', 'Chia seeds 3 tbsp, Unsweetened almond milk 200ml, Eggs 2 scrambled alongside, Nuts 15g', 'Make chia pudding overnight, serve with scrambled eggs', 310, 18.00, 14.00, 22.00, 5),
(522, 15, 7, 'snack_1', 'Cucumber Boats', 'Cucumber 1 halved, Tuna 80g, Light mayo 1 tsp', 'Fill cucumber halves with tuna', 140, 14.00, 5.00, 7.00, 5),
(523, 15, 7, 'lunch', 'Lettuce Burger', 'Lean beef patty 200g, Iceberg lettuce bun, Tomato, Onion, Mustard, Cheese 20g', 'Grill patty, assemble in lettuce', 380, 36.00, 6.00, 24.00, 20),
(524, 15, 7, 'snack_2', 'String Cheese and Olives', 'Mozzarella string cheese 2, Olives 8', 'Serve together', 160, 14.00, 2.00, 12.00, 1),
(525, 15, 7, 'dinner', 'Baked Cod with Pesto Cauliflower', 'Cod fillet 200g, Cauliflower 250g, Pesto 2 tbsp, Olive oil, Garlic', '1. Bake cod\n2. Roast cauliflower with pesto', 340, 36.00, 10.00, 18.00, 30),
(526, 16, 1, 'breakfast', 'Paneer Scramble', 'Paneer 150g, Eggs 2, Spinach, Mushrooms, Tomato, Olive oil 1 tsp, Spices', 'Crumble paneer, scramble with eggs and veg', 310, 24.00, 8.00, 22.00, 10),
(527, 16, 1, 'snack_1', 'Nuts and Cheese', 'Almonds 20g, Paneer 60g', 'Serve together', 240, 16.00, 6.00, 18.00, 2),
(528, 16, 1, 'lunch', 'Egg and Paneer Salad', 'Eggs 2, Paneer 100g, Mixed greens, Cucumber, Tomato, Olive oil 1 tsp, Lemon', 'Boil eggs, cube paneer, assemble salad', 310, 24.00, 10.00, 20.00, 12),
(529, 16, 1, 'snack_2', 'Celery and Peanut Butter', 'Celery sticks 4, Peanut butter 1.5 tbsp', 'Serve together', 140, 5.00, 6.00, 12.00, 2),
(530, 16, 1, 'dinner', 'Paneer and Vegetable Stir-Fry', 'Paneer 180g, Mixed veg 200g, Olive oil 1 tsp, Soy sauce, Garlic, Ginger, Sesame', 'Stir-fry paneer and vegetables', 360, 24.00, 12.00, 24.00, 20),
(531, 16, 2, 'breakfast', 'Keto Egg Muffins Veg', 'Eggs 4, Cheese 30g, Spinach, Bell pepper, Mushrooms, Olive oil 1 tsp', 'Bake in muffin tin at 180°C 18 min', 290, 22.00, 6.00, 20.00, 20),
(532, 16, 2, 'snack_1', 'Cucumber and Cream Cheese', 'Cucumber 150g, Cream cheese 40g, Herbs', 'Slice cucumber and top with cream cheese', 120, 4.00, 5.00, 10.00, 3),
(533, 16, 2, 'lunch', 'Paneer Tikka Salad', 'Paneer 180g, Mixed greens, Cherry tomatoes, Red onion, Bell pepper, Lemon tahini dressing', 'Grill paneer and assemble salad', 370, 24.00, 12.00, 24.00, 20),
(534, 16, 2, 'snack_2', 'Hard-Boiled Eggs', 'Boiled eggs 2, Salt, Pepper', 'Boil and season', 140, 12.00, 1.00, 10.00, 12),
(535, 16, 2, 'dinner', 'Cauliflower and Paneer Curry', 'Paneer 150g, Cauliflower 250g, Tomato gravy light, Cream 30ml, Spices', 'Cook paneer and cauliflower in curry', 340, 22.00, 10.00, 24.00, 25),
(536, 16, 3, 'breakfast', 'Avocado Egg Bowl', 'Eggs 3, Avocado 1/2, Tomato, Spinach, Olive oil 1 tsp', 'Scramble eggs, serve with avocado', 310, 20.00, 10.00, 24.00, 10),
(537, 16, 3, 'snack_1', 'Paneer and Olives', 'Paneer 80g, Olives 8, Cucumber 100g', 'Arrange on plate', 220, 14.00, 5.00, 16.00, 2),
(538, 16, 3, 'lunch', 'Egg and Vegetable Soup', 'Eggs 2, Mixed veg, Low-sodium stock, Garlic, Herbs, Ginger', 'Poach eggs in vegetable broth', 220, 16.00, 12.00, 10.00, 20),
(539, 16, 3, 'snack_2', 'Mixed Nuts', 'Almonds 20g, Walnuts 15g', 'Mix and portion', 205, 6.00, 6.00, 18.00, 1),
(540, 16, 3, 'dinner', 'Baked Paneer with Roasted Vegetables', 'Paneer 200g, Zucchini, Bell peppers, Olive oil 1 tbsp, Paprika, Herbs', 'Marinate paneer, bake with veg at 200°C 30 min', 370, 24.00, 10.00, 28.00, 35);
INSERT INTO `meal_plans` (`meal_id`, `diet_id`, `day_of_week`, `meal_type`, `meal_name`, `ingredients`, `instructions`, `calories`, `protein`, `carbs`, `fats`, `preparation_time`) VALUES
(541, 16, 4, 'breakfast', 'Cheese Omelette', 'Eggs 3, Cheddar 40g, Butter 1 tsp, Herbs, Salt', 'Make classic cheese omelette', 320, 24.00, 2.00, 24.00, 10),
(542, 16, 4, 'snack_1', 'Almonds and Cheese', 'Almonds 20g, Cheddar 30g', 'Serve together', 235, 12.00, 4.00, 20.00, 1),
(543, 16, 4, 'lunch', 'Paneer Lettuce Wrap', 'Paneer 180g, Iceberg lettuce, Avocado 1/4, Tomato, Mint chutney, Spices', 'Cook spiced paneer, assemble wraps', 340, 22.00, 10.00, 24.00, 15),
(544, 16, 4, 'snack_2', 'Boiled Eggs and Olives', 'Boiled eggs 2, Olives 8', 'Serve together', 185, 12.00, 2.00, 14.00, 12),
(545, 16, 4, 'dinner', 'Egg Curry with Cauliflower Rice', 'Eggs 3, Cauliflower rice 300g, Tomato gravy, Onion, Spices, Oil 1 tsp', 'Make egg curry, serve over cauliflower rice', 320, 22.00, 12.00, 20.00, 25),
(546, 16, 5, 'breakfast', 'Spinach and Feta Omelette', 'Eggs 3, Feta 40g, Spinach 80g, Olive oil 1 tsp', 'Make omelette with spinach and feta', 295, 22.00, 4.00, 22.00, 10),
(547, 16, 5, 'snack_1', 'Pumpkin Seeds and Nuts', 'Pumpkin seeds 20g, Almonds 15g', 'Mix and portion', 180, 8.00, 6.00, 16.00, 1),
(548, 16, 5, 'lunch', 'Paneer and Spinach Salad', 'Paneer 150g, Spinach 150g, Cucumber, Walnuts 20g, Olive oil, Lemon, Mustard', 'Grill paneer, assemble salad', 350, 22.00, 10.00, 26.00, 15),
(549, 16, 5, 'snack_2', 'Cream Cheese and Cucumber', 'Cream cheese 40g, Cucumber 150g, Dill', 'Slice cucumber, top with cream cheese', 120, 4.00, 5.00, 10.00, 3),
(550, 16, 5, 'dinner', 'Mushroom Paneer Stir-Fry', 'Paneer 180g, Mushrooms 200g, Bell peppers, Garlic, Soy sauce, Sesame oil, Ginger', 'Stir-fry all together', 360, 24.00, 10.00, 24.00, 20),
(551, 16, 6, 'breakfast', 'Greek Yogurt and Nuts', 'Full-fat Greek yogurt 200g, Almonds 25g, Walnuts 15g, Cinnamon', 'Combine and serve', 340, 18.00, 16.00, 24.00, 2),
(552, 16, 6, 'snack_1', 'Paneer Cubes with Herbs', 'Paneer 80g, Olive oil 1 tsp, Herbs, Chilli', 'Season and lightly grill paneer cubes', 220, 14.00, 4.00, 18.00, 8),
(553, 16, 6, 'lunch', 'Caprese Salad Low Carb', 'Fresh mozzarella 150g, Tomatoes, Basil, Olive oil 2 tsp, Balsamic 1 tsp', 'Slice and arrange', 320, 18.00, 8.00, 24.00, 5),
(554, 16, 6, 'snack_2', 'Hard-Boiled Eggs and Cheese', 'Boiled eggs 2, Cheddar 30g', 'Serve together', 225, 18.00, 2.00, 18.00, 12),
(555, 16, 6, 'dinner', 'Zucchini and Paneer Bake', 'Paneer 180g, Zucchini 300g, Tomato sauce, Cheese 30g, Herbs', 'Layer and bake at 180°C 25 min', 360, 24.00, 12.00, 24.00, 30),
(556, 16, 7, 'breakfast', 'Paneer Bhurji Low Carb', 'Paneer 180g, Eggs 1, Onion 50g, Tomato 50g, Spices, Oil 1 tsp', 'Scramble paneer and egg together', 330, 24.00, 10.00, 24.00, 15),
(557, 16, 7, 'snack_1', 'Nuts and Seeds', 'Almonds 20g, Pumpkin seeds 15g, Sunflower seeds 10g', 'Mix and portion', 215, 8.00, 8.00, 18.00, 1),
(558, 16, 7, 'lunch', 'Egg and Avocado Salad', 'Boiled eggs 3, Avocado 1/2, Mixed greens, Tomato, Olive oil 1 tsp, Lemon', 'Assemble salad', 345, 20.00, 10.00, 26.00, 12),
(559, 16, 7, 'snack_2', 'Cheese Slices', 'Gouda or cheddar 50g, Cucumber slices', 'Serve together', 195, 12.00, 4.00, 16.00, 1),
(560, 16, 7, 'dinner', 'Paneer Tikka and Cauliflower', 'Paneer 200g, Cauliflower 200g, Yogurt marinade, Spices, Bell peppers', 'Marinate and grill paneer and cauliflower', 375, 26.00, 12.00, 26.00, 30);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `notification_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `notification_type` enum('water_reminder','workout_reminder','goal_update','achievement','motivational') NOT NULL,
  `title` varchar(150) NOT NULL,
  `message` text NOT NULL,
  `is_read` tinyint(1) DEFAULT 0,
  `scheduled_for` datetime DEFAULT NULL,
  `sent_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `streaks`
--

CREATE TABLE `streaks` (
  `streak_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `streak_type` enum('workout','nutrition','water','sleep') NOT NULL,
  `current_streak` int(11) DEFAULT 0,
  `longest_streak` int(11) DEFAULT 0,
  `last_activity_date` date DEFAULT NULL,
  `freeze_available` tinyint(1) DEFAULT 1,
  `freeze_used_date` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `streaks`
--

INSERT INTO `streaks` (`streak_id`, `user_id`, `streak_type`, `current_streak`, `longest_streak`, `last_activity_date`, `freeze_available`, `freeze_used_date`, `created_at`, `updated_at`) VALUES
(1, 1, 'workout', 0, 0, NULL, 1, NULL, '2026-04-07 10:14:02', '2026-04-07 10:14:02'),
(2, 1, 'nutrition', 0, 0, NULL, 1, NULL, '2026-04-07 10:14:02', '2026-04-07 10:14:02'),
(3, 1, 'water', 0, 0, NULL, 1, NULL, '2026-04-07 10:14:02', '2026-04-07 10:14:02'),
(4, 1, 'sleep', 0, 0, NULL, 1, NULL, '2026-04-07 10:14:02', '2026-04-07 10:14:02'),
(5, 2, 'workout', 0, 0, NULL, 1, NULL, '2026-04-14 09:32:57', '2026-04-14 09:32:57'),
(6, 2, 'nutrition', 0, 0, NULL, 1, NULL, '2026-04-14 09:32:57', '2026-04-14 09:32:57'),
(7, 2, 'water', 0, 0, NULL, 1, NULL, '2026-04-14 09:32:57', '2026-04-14 09:32:57'),
(8, 2, 'sleep', 0, 0, NULL, 1, NULL, '2026-04-14 09:32:57', '2026-04-14 09:32:57');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `gender` enum('male','female','other') DEFAULT NULL,
  `profile_picture` varchar(255) DEFAULT 'default-avatar.png',
  `email_verified` tinyint(1) DEFAULT 0,
  `verification_token` varchar(255) DEFAULT NULL,
  `reset_token` varchar(255) DEFAULT NULL,
  `reset_token_expiry` datetime DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `failed_login_attempts` int(11) DEFAULT 0,
  `lockout_until` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `last_login` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `full_name`, `email`, `password`, `phone`, `date_of_birth`, `gender`, `profile_picture`, `email_verified`, `verification_token`, `reset_token`, `reset_token_expiry`, `is_active`, `failed_login_attempts`, `lockout_until`, `created_at`, `updated_at`, `last_login`) VALUES
(1, 'Syeda Malaika Fatima', 'smf5121472@gmail.com', '$2y$10$3MuJrnnfiQnVUjOVNDFB4eqlfg6QNwJQ9dAGDZHrWxLiRfXVkB9NW', '03250714006', '2005-07-22', 'female', 'profile_1_1775976340.jpg', 1, '9bef027d5242897ca4c699f782e442e10895d89ab52fc05273b837bb17c7dc97', NULL, NULL, 1, 0, NULL, '2026-04-07 10:14:02', '2026-04-29 08:47:06', '2026-04-29 13:47:06'),
(2, 'TsetUser', 'testuser@gmail.com', '$2y$10$MGsOjknxrSogpZ/6MgP5UeTX8h3OK.u8OnocaWA2HdAVvDwPfgK4u', '0300 1122769', '2006-12-12', 'male', 'default-avatar.png', 1, 'af9db1adaa0e5f80a23a2de5f18bfc3e6bac62be049701e9dc03433e477f6f3c', NULL, NULL, 1, 0, NULL, '2026-04-14 09:32:57', '2026-04-14 09:33:04', '2026-04-14 14:33:04');

-- --------------------------------------------------------

--
-- Table structure for table `user_achievements`
--

CREATE TABLE `user_achievements` (
  `user_achievement_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `achievement_id` int(11) NOT NULL,
  `earned_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_profiles`
--

CREATE TABLE `user_profiles` (
  `profile_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `height` decimal(5,2) DEFAULT NULL,
  `weight` decimal(5,2) DEFAULT NULL,
  `activity_level` enum('sedentary','light','moderate','very_active','extra_active') DEFAULT 'moderate',
  `health_goal` enum('lose_weight','gain_weight','maintain','build_muscle') DEFAULT 'maintain',
  `allergies` text DEFAULT NULL,
  `medical_conditions` text DEFAULT NULL,
  `dietary_preference` enum('non_vegetarian','vegetarian','vegan','pescatarian') DEFAULT 'non_vegetarian',
  `water_goal` int(11) DEFAULT 8,
  `step_goal` int(11) DEFAULT 10000,
  `sleep_goal` decimal(3,1) DEFAULT 8.0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_profiles`
--

INSERT INTO `user_profiles` (`profile_id`, `user_id`, `height`, `weight`, `activity_level`, `health_goal`, `allergies`, `medical_conditions`, `dietary_preference`, `water_goal`, `step_goal`, `sleep_goal`, `created_at`, `updated_at`) VALUES
(1, 1, 162.56, 53.00, 'moderate', 'maintain', NULL, NULL, 'non_vegetarian', 8, 10000, 8.0, '2026-04-07 10:14:02', '2026-04-13 09:53:11'),
(2, 2, 153.00, 47.00, 'moderate', 'maintain', NULL, NULL, 'non_vegetarian', 8, 10000, 8.0, '2026-04-14 09:32:57', '2026-04-14 09:33:56');

-- --------------------------------------------------------

--
-- Table structure for table `workout_tracker`
--

CREATE TABLE `workout_tracker` (
  `workout_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `exercise_id` int(11) NOT NULL,
  `workout_date` date NOT NULL,
  `sets_completed` int(11) DEFAULT NULL,
  `reps_completed` int(11) DEFAULT NULL,
  `weight_used` decimal(5,2) DEFAULT NULL,
  `duration_minutes` int(11) DEFAULT NULL,
  `calories_burned` int(11) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `is_completed` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `achievements`
--
ALTER TABLE `achievements`
  ADD PRIMARY KEY (`achievement_id`);

--
-- Indexes for table `activity_log`
--
ALTER TABLE `activity_log`
  ADD PRIMARY KEY (`log_id`),
  ADD KEY `idx_user` (`user_id`),
  ADD KEY `idx_date` (`created_at`);

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`admin_id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_username` (`username`);

--
-- Indexes for table `bmi_records`
--
ALTER TABLE `bmi_records`
  ADD PRIMARY KEY (`bmi_id`),
  ADD KEY `idx_user_date` (`user_id`,`recorded_at`);

--
-- Indexes for table `diet_plans`
--
ALTER TABLE `diet_plans`
  ADD PRIMARY KEY (`diet_id`),
  ADD KEY `idx_category` (`bmi_category`,`goal_type`);

--
-- Indexes for table `exercises`
--
ALTER TABLE `exercises`
  ADD PRIMARY KEY (`exercise_id`),
  ADD KEY `idx_category` (`category`,`difficulty`);

--
-- Indexes for table `goals`
--
ALTER TABLE `goals`
  ADD PRIMARY KEY (`goal_id`),
  ADD KEY `idx_user_active` (`user_id`,`is_active`);

--
-- Indexes for table `health_tracking`
--
ALTER TABLE `health_tracking`
  ADD PRIMARY KEY (`tracking_id`),
  ADD UNIQUE KEY `unique_user_date` (`user_id`,`tracking_date`),
  ADD KEY `idx_user_date` (`user_id`,`tracking_date`);

--
-- Indexes for table `meal_plans`
--
ALTER TABLE `meal_plans`
  ADD PRIMARY KEY (`meal_id`),
  ADD KEY `idx_diet` (`diet_id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`notification_id`),
  ADD KEY `idx_user_unread` (`user_id`,`is_read`);

--
-- Indexes for table `streaks`
--
ALTER TABLE `streaks`
  ADD PRIMARY KEY (`streak_id`),
  ADD UNIQUE KEY `unique_user_streak` (`user_id`,`streak_type`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_email` (`email`),
  ADD KEY `idx_verification` (`verification_token`);

--
-- Indexes for table `user_achievements`
--
ALTER TABLE `user_achievements`
  ADD PRIMARY KEY (`user_achievement_id`),
  ADD UNIQUE KEY `unique_user_achievement` (`user_id`,`achievement_id`),
  ADD KEY `achievement_id` (`achievement_id`),
  ADD KEY `idx_user` (`user_id`);

--
-- Indexes for table `user_profiles`
--
ALTER TABLE `user_profiles`
  ADD PRIMARY KEY (`profile_id`),
  ADD KEY `idx_user` (`user_id`);

--
-- Indexes for table `workout_tracker`
--
ALTER TABLE `workout_tracker`
  ADD PRIMARY KEY (`workout_id`),
  ADD KEY `exercise_id` (`exercise_id`),
  ADD KEY `idx_user_date` (`user_id`,`workout_date`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `achievements`
--
ALTER TABLE `achievements`
  MODIFY `achievement_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `activity_log`
--
ALTER TABLE `activity_log`
  MODIFY `log_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `admin_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `bmi_records`
--
ALTER TABLE `bmi_records`
  MODIFY `bmi_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `diet_plans`
--
ALTER TABLE `diet_plans`
  MODIFY `diet_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `exercises`
--
ALTER TABLE `exercises`
  MODIFY `exercise_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=72;

--
-- AUTO_INCREMENT for table `goals`
--
ALTER TABLE `goals`
  MODIFY `goal_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `health_tracking`
--
ALTER TABLE `health_tracking`
  MODIFY `tracking_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `meal_plans`
--
ALTER TABLE `meal_plans`
  MODIFY `meal_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=561;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `notification_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `streaks`
--
ALTER TABLE `streaks`
  MODIFY `streak_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `user_achievements`
--
ALTER TABLE `user_achievements`
  MODIFY `user_achievement_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_profiles`
--
ALTER TABLE `user_profiles`
  MODIFY `profile_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `workout_tracker`
--
ALTER TABLE `workout_tracker`
  MODIFY `workout_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bmi_records`
--
ALTER TABLE `bmi_records`
  ADD CONSTRAINT `bmi_records_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `goals`
--
ALTER TABLE `goals`
  ADD CONSTRAINT `goals_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `health_tracking`
--
ALTER TABLE `health_tracking`
  ADD CONSTRAINT `health_tracking_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `meal_plans`
--
ALTER TABLE `meal_plans`
  ADD CONSTRAINT `meal_plans_ibfk_1` FOREIGN KEY (`diet_id`) REFERENCES `diet_plans` (`diet_id`) ON DELETE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `streaks`
--
ALTER TABLE `streaks`
  ADD CONSTRAINT `streaks_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `user_achievements`
--
ALTER TABLE `user_achievements`
  ADD CONSTRAINT `user_achievements_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_achievements_ibfk_2` FOREIGN KEY (`achievement_id`) REFERENCES `achievements` (`achievement_id`) ON DELETE CASCADE;

--
-- Constraints for table `user_profiles`
--
ALTER TABLE `user_profiles`
  ADD CONSTRAINT `user_profiles_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `workout_tracker`
--
ALTER TABLE `workout_tracker`
  ADD CONSTRAINT `workout_tracker_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `workout_tracker_ibfk_2` FOREIGN KEY (`exercise_id`) REFERENCES `exercises` (`exercise_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
