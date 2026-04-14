-- Sample Diet Plans Data
USE health_nova;

-- Insert Diet Plans
INSERT INTO diet_plans (plan_name, description, bmi_category, goal_type, dietary_type, calories_min, calories_max, protein_grams, carbs_grams, fats_grams, created_by) VALUES
('Healthy Weight Gain Plan', 'Nutrient-rich meals for healthy weight gain with balanced macros', 'underweight', 'gain_weight', 'non_vegetarian', 2500, 3000, 150, 350, 80, 1),
('Balanced Normal Plan', 'Maintain your healthy weight with balanced nutrition', 'normal', 'maintain', 'non_vegetarian', 2000, 2200, 120, 250, 60, 1),
('Weight Loss Plan', 'Calorie-controlled meals for sustainable weight loss', 'overweight', 'lose_weight', 'non_vegetarian', 1500, 1800, 100, 150, 50, 1),
('Low-Carb Weight Loss', 'Effective low-carb plan for weight reduction', 'obese', 'lose_weight', 'non_vegetarian', 1400, 1600, 120, 80, 70, 1),
('Vegetarian Balanced Plan', 'Plant-based balanced nutrition for maintenance', 'normal', 'maintain', 'vegetarian', 1800, 2000, 90, 240, 55, 1),
('Muscle Building Plan', 'High protein plan for muscle gain', 'normal', 'build_muscle', 'non_vegetarian', 2400, 2800, 180, 280, 70, 1);

-- Insert Meal Plans for Weight Loss Plan (ID: 3)
INSERT INTO meal_plans (diet_id, day_of_week, meal_type, meal_name, ingredients, instructions, calories, protein, carbs, fats, preparation_time) VALUES
-- Monday
(3, 1, 'breakfast', 'Oatmeal with Berries', 'Oats (50g), Mixed berries (100g), Honey (1 tbsp), Almonds (10g)', '1. Cook oats with water\n2. Top with berries and honey\n3. Add crushed almonds', 320, 10, 55, 8, 10),
(3, 1, 'lunch', 'Grilled Chicken Salad', 'Chicken breast (150g), Mixed greens, Cherry tomatoes, Cucumber, Olive oil dressing', '1. Grill chicken breast\n2. Mix greens and vegetables\n3. Add chicken and dressing', 380, 45, 15, 18, 20),
(3, 1, 'dinner', 'Baked Fish with Vegetables', 'White fish (200g), Broccoli, Carrots, Lemon, Herbs', '1. Season fish with herbs\n2. Bake at 180°C for 20 mins\n3. Steam vegetables', 350, 40, 20, 10, 30),
(3, 1, 'snack_1', 'Greek Yogurt', 'Greek yogurt (150g), Berries (50g)', 'Mix yogurt with fresh berries', 120, 15, 15, 2, 2),
(3, 1, 'snack_2', 'Apple with Peanut Butter', 'Apple (1 medium), Peanut butter (1 tbsp)', 'Slice apple and serve with peanut butter', 180, 4, 25, 8, 3),

-- Tuesday
(3, 2, 'breakfast', 'Scrambled Eggs with Toast', 'Eggs (2), Whole wheat bread (2 slices), Spinach, Tomatoes', '1. Scramble eggs with spinach\n2. Toast bread\n3. Serve together', 310, 20, 30, 12, 10),
(3, 2, 'lunch', 'Turkey Wrap', 'Whole wheat tortilla, Turkey breast (100g), Lettuce, Tomato, Mustard', '1. Layer turkey and vegetables\n2. Add mustard\n3. Roll tightly', 340, 35, 35, 10, 10),
(3, 2, 'dinner', 'Stir-Fried Tofu with Brown Rice', 'Tofu (200g), Mixed vegetables, Brown rice (100g), Soy sauce', '1. Cook brown rice\n2. Stir-fry tofu and vegetables\n3. Season with soy sauce', 380, 25, 50, 12, 25),
(3, 2, 'snack_1', 'Carrot Sticks with Hummus', 'Carrots (150g), Hummus (50g)', 'Cut carrots into sticks and serve with hummus', 130, 5, 18, 5, 5),
(3, 2, 'snack_2', 'Mixed Nuts', 'Almonds, Walnuts, Cashews (30g total)', 'Mix and portion nuts', 170, 6, 7, 15, 1),

-- Wednesday
(3, 3, 'breakfast', 'Smoothie Bowl', 'Banana, Berries, Protein powder (1 scoop), Almond milk, Granola topping', '1. Blend fruits with protein powder\n2. Pour into bowl\n3. Top with granola', 330, 25, 48, 8, 7),
(3, 3, 'lunch', 'Quinoa Buddha Bowl', 'Quinoa (100g), Chickpeas, Avocado, Mixed vegetables, Tahini dressing', '1. Cook quinoa\n2. Arrange vegetables and chickpeas\n3. Drizzle with tahini', 400, 18, 55, 15, 20),
(3, 3, 'dinner', 'Grilled Chicken Breast', 'Chicken breast (200g), Sweet potato (150g), Green beans', '1. Grill seasoned chicken\n2. Bake sweet potato\n3. Steam green beans', 370, 45, 35, 8, 30),
(3, 3, 'snack_1', 'Cottage Cheese with Cucumber', 'Cottage cheese (100g), Cucumber slices', 'Serve cottage cheese with fresh cucumber', 100, 12, 8, 3, 3),
(3, 3, 'snack_2', 'Protein Shake', 'Protein powder (1 scoop), Almond milk, Banana', 'Blend all ingredients', 180, 25, 20, 3, 3);

-- Insert more meals for other days (Thursday-Sunday)
-- Add similar variety for remaining days...

-- Insert Exercise Data
INSERT INTO exercises (exercise_name, description, category, difficulty, equipment_needed, met_value, calories_per_minute, duration_minutes, sets, reps, instructions, target_muscles, bmi_category, created_by) VALUES
-- Cardio Exercises
('Brisk Walking', 'Walking at a fast pace to improve cardiovascular health', 'cardio', 'beginner', 'None', 3.5, 4.5, 30, 1, 0, '1. Maintain good posture\n2. Swing arms naturally\n3. Walk at 5-6 km/h pace\n4. Breathe steadily', 'Legs, Cardiovascular', 'all', 1),
('Jogging', 'Light running for cardio fitness', 'cardio', 'intermediate', 'Running shoes', 7.0, 8.5, 25, 1, 0, '1. Start with warm-up\n2. Maintain steady pace\n3. Land mid-foot\n4. Keep breathing rhythmic', 'Legs, Cardiovascular, Core', 'all', 1),
('Cycling', 'Moderate intensity cycling', 'cardio', 'intermediate', 'Bicycle or stationary bike', 6.8, 8.0, 30, 1, 0, '1. Adjust seat height\n2. Maintain steady cadence\n3. Use gears appropriately\n4. Stay hydrated', 'Legs, Cardiovascular', 'all', 1),
('Jump Rope', 'High-intensity cardio exercise', 'cardio', 'intermediate', 'Jump rope', 11.0, 12.0, 15, 3, 100, '1. Use proper length rope\n2. Jump on balls of feet\n3. Keep elbows close\n4. Start slow and build up', 'Legs, Shoulders, Cardiovascular', 'normal', 1),
('Swimming', 'Full body low-impact cardio', 'cardio', 'intermediate', 'Swimming pool', 8.0, 10.0, 30, 1, 0, '1. Focus on breathing technique\n2. Maintain form\n3. Start with comfortable stroke\n4. Gradually increase distance', 'Full body, Cardiovascular', 'all', 1),

-- Strength Exercises
('Push-ups', 'Classic upper body strength exercise', 'strength', 'beginner', 'None', 8.0, 7.0, 15, 3, 15, '1. Start in plank position\n2. Lower body until chest nearly touches floor\n3. Push back up\n4. Keep core tight', 'Chest, Triceps, Shoulders, Core', 'all', 1),
('Squats', 'Lower body strength builder', 'strength', 'beginner', 'None', 5.0, 5.5, 15, 3, 20, '1. Stand with feet shoulder-width\n2. Lower hips back and down\n3. Keep knees behind toes\n4. Return to standing', 'Quadriceps, Glutes, Hamstrings', 'all', 1),
('Lunges', 'Single leg strength exercise', 'strength', 'intermediate', 'None or dumbbells', 4.0, 4.5, 15, 3, 12, '1. Step forward with one leg\n2. Lower hips until both knees bent at 90°\n3. Push back to starting position\n4. Alternate legs', 'Quadriceps, Glutes, Hamstrings', 'all', 1),
('Plank', 'Core strengthening isometric hold', 'strength', 'beginner', 'None', 4.0, 4.0, 10, 3, 60, '1. Start in forearm position\n2. Keep body straight\n3. Engage core\n4. Hold for specified time', 'Core, Shoulders, Back', 'all', 1),
('Deadlifts', 'Compound strength exercise', 'strength', 'advanced', 'Barbell or dumbbells', 6.0, 6.5, 20, 4, 10, '1. Stand with feet hip-width\n2. Bend at hips and knees\n3. Grip bar with hands shoulder-width\n4. Lift by extending hips and knees', 'Back, Glutes, Hamstrings, Core', 'normal', 1),
('Dumbbell Rows', 'Back strengthening exercise', 'strength', 'intermediate', 'Dumbbells', 4.5, 5.0, 15, 3, 12, '1. Bend forward at hips\n2. Pull dumbbell to hip\n3. Lower with control\n4. Keep core engaged', 'Back, Biceps, Shoulders', 'all', 1),
('Shoulder Press', 'Upper body strength exercise', 'strength', 'intermediate', 'Dumbbells', 4.0, 4.5, 15, 3, 12, '1. Hold dumbbells at shoulders\n2. Press overhead\n3. Lower with control\n4. Avoid arching back', 'Shoulders, Triceps, Core', 'all', 1),
('Bicep Curls', 'Arm strengthening exercise', 'strength', 'beginner', 'Dumbbells', 3.0, 3.5, 12, 3, 15, '1. Hold dumbbells at sides\n2. Curl up to shoulders\n3. Keep elbows stationary\n4. Lower slowly', 'Biceps, Forearms', 'all', 1),

-- Flexibility Exercises
('Yoga Flow', 'Full body flexibility and mindfulness', 'flexibility', 'beginner', 'Yoga mat', 2.5, 3.0, 30, 1, 0, '1. Follow basic yoga sequence\n2. Focus on breathing\n3. Hold poses 5-10 breaths\n4. Move mindfully', 'Full body, Core, Balance', 'all', 1),
('Stretching Routine', 'Full body stretching', 'flexibility', 'beginner', 'None', 2.3, 2.5, 20, 1, 0, '1. Warm up first\n2. Hold each stretch 30 seconds\n3. Never bounce\n4. Breathe deeply', 'Full body flexibility', 'all', 1),
('Pilates', 'Core-focused flexibility and strength', 'flexibility', 'intermediate', 'Mat', 3.0, 3.5, 30, 1, 0, '1. Focus on core engagement\n2. Control movements\n3. Coordinate breathing\n4. Maintain alignment', 'Core, Flexibility, Posture', 'all', 1),

-- Sports Activities
('Tennis Singles', 'Competitive sport activity', 'sports', 'intermediate', 'Tennis racket, court', 8.0, 9.0, 45, 1, 0, '1. Warm up properly\n2. Focus on footwork\n3. Stay hydrated\n4. Cool down after', 'Full body, Cardiovascular, Agility', 'normal', 1),
('Basketball', 'Team sport with high intensity', 'sports', 'intermediate', 'Basketball, court', 7.0, 8.0, 40, 1, 0, '1. Dynamic warm-up\n2. Practice dribbling and shooting\n3. Stay active\n4. Communicate with team', 'Legs, Cardiovascular, Upper body', 'normal', 1),
('Dancing', 'Fun cardio activity', 'sports', 'beginner', 'None', 5.0, 6.0, 30, 1, 0, '1. Choose music you enjoy\n2. Start slow\n3. Build up intensity\n4. Have fun!', 'Full body, Cardiovascular, Coordination', 'all', 1);

-- Insert Achievement Badges
INSERT INTO achievements (achievement_name, description, badge_type, badge_level, requirement_value) VALUES
-- Weight Milestones
('First BMI Record', 'Recorded your first BMI measurement', 'weight_milestone', 'bronze', 1),
('5 BMI Records', 'Tracked BMI 5 times', 'weight_milestone', 'bronze', 5),
('Weight Goal Achiever', 'Reached your weight goal', 'weight_milestone', 'gold', 1),
('10 kg Lost', 'Lost 10 kg from starting weight', 'weight_milestone', 'platinum', 10),

-- Consistency Badges
('7-Day Streak', 'Logged health data for 7 consecutive days', 'consistency', 'bronze', 7),
('30-Day Streak', 'Logged health data for 30 consecutive days', 'consistency', 'silver', 30),
('100-Day Streak', 'Logged health data for 100 consecutive days', 'consistency', 'gold', 100),
('365-Day Warrior', 'Logged health data for a full year', 'consistency', 'platinum', 365),

-- Strength Achievements
('First Workout', 'Completed your first workout', 'strength', 'bronze', 1),
('10 Workouts', 'Completed 10 workouts', 'strength', 'bronze', 10),
('50 Workouts', 'Completed 50 workouts', 'strength', 'silver', 50),
('100 Workouts Strong', 'Completed 100 workouts', 'strength', 'gold', 100),

-- Nutrition Achievements
('Water Warrior', 'Met water intake goal for 7 days', 'nutrition', 'bronze', 7),
('Hydration Hero', 'Met water intake goal for 30 days', 'nutrition', 'silver', 30),
('Nutrition Novice', 'Followed diet plan for 7 days', 'nutrition', 'bronze', 7),
('Meal Master', 'Followed diet plan for 30 days', 'nutrition', 'gold', 30),

-- Special Achievements
('Early Bird', 'Logged activity before 7 AM', 'special', 'bronze', 1),
('Night Owl', 'Logged workout after 9 PM', 'special', 'bronze', 1),
('Weekend Warrior', 'Maintained routine over weekend', 'special', 'silver', 2),
('Health Nova Champion', 'Used all features of the app', 'special', 'platinum', 1);