<?php
require_once '../config/config.php';

if(!isLoggedIn()) {
    redirect('auth/login.php');
}

$pageTitle = "My Profile";
$user_id = $_SESSION['user_id'];
$errors = [];
$success = false;

$db = new Database();
$conn = $db->getConnection();

// Get user data
$stmt = $conn->prepare("SELECT u.*, up.* FROM users u 
                        LEFT JOIN user_profiles up ON u.user_id = up.user_id 
                        WHERE u.user_id = ?");
$stmt->bind_param("i", $user_id);
$stmt->execute();
$user = $stmt->get_result()->fetch_assoc();
$stmt->close();

// Handle profile update
if($_SERVER['REQUEST_METHOD'] == 'POST') {
    if(isset($_POST['update_basic'])) {
        $full_name = sanitize($_POST['full_name']);
        $phone = sanitize($_POST['phone']);
        $date_of_birth = sanitize($_POST['date_of_birth']);
        $gender = sanitize($_POST['gender']);
        
        if(empty($full_name) || strlen($full_name) < 2) {
            $errors[] = "Full name must be at least 2 characters.";
        }
        
        if(empty($errors)) {
            $stmt = $conn->prepare("UPDATE users SET full_name = ?, phone = ?, date_of_birth = ?, gender = ? WHERE user_id = ?");
            $stmt->bind_param("ssssi", $full_name, $phone, $date_of_birth, $gender, $user_id);
            
            if($stmt->execute()) {
                $_SESSION['user_name'] = $full_name;
                setMessage('success', 'Basic information updated successfully!');
                header("Location: profile.php");
                exit;
            } else {
                $errors[] = "Failed to update profile.";
            }
            $stmt->close();
        }
    }
    
    // Handle health profile update
    if(isset($_POST['update_health'])) {
        $height = floatval($_POST['height']);
        $weight = floatval($_POST['weight']);
        $activity_level = sanitize($_POST['activity_level']);
        $health_goal = sanitize($_POST['health_goal']);
        $dietary_preference = sanitize($_POST['dietary_preference']);
        $allergies = sanitize($_POST['allergies']);
        $medical_conditions = sanitize($_POST['medical_conditions']);
        
        if($height < 50 || $height > 250) {
            $errors[] = "Height must be between 50 and 250 cm.";
        }
        
        if($weight < 10 || $weight > 300) {
            $errors[] = "Weight must be between 10 and 300 kg.";
        }
        
        if(empty($errors)) {
            $stmt = $conn->prepare("UPDATE user_profiles SET height = ?, weight = ?, activity_level = ?, health_goal = ?, dietary_preference = ?, allergies = ?, medical_conditions = ? WHERE user_id = ?");
            $stmt->bind_param("ddsssssi", $height, $weight, $activity_level, $health_goal, $dietary_preference, $allergies, $medical_conditions, $user_id);
            
            if($stmt->execute()) {
                setMessage('success', 'Health profile updated successfully!');
                header("Location: profile.php");
                exit;
            } else {
                $errors[] = "Failed to update health profile.";
            }
            $stmt->close();
        }
    }
    
    // Handle password change
    if(isset($_POST['change_password'])) {
        $current_password = $_POST['current_password'];
        $new_password = $_POST['new_password'];
        $confirm_password = $_POST['confirm_password'];
        
        if(!verifyPassword($current_password, $user['password'])) {
            $errors[] = "Current password is incorrect.";
        }
        
        if(!validatePassword($new_password)) {
            $errors[] = "New password must be at least 8 characters with 1 uppercase, 1 number, and 1 special character.";
        }
        
        if($new_password !== $confirm_password) {
            $errors[] = "New passwords do not match.";
        }
        
        if(empty($errors)) {
            $hashed_password = hashPassword($new_password);
            $stmt = $conn->prepare("UPDATE users SET password = ? WHERE user_id = ?");
            $stmt->bind_param("si", $hashed_password, $user_id);
            
            if($stmt->execute()) {
                setMessage('success', 'Password changed successfully!');
                header("Location: profile.php");
                exit;
            } else {
                $errors[] = "Failed to change password.";
            }
            $stmt->close();
        }
    }
    
    // Handle profile picture upload
    if(isset($_FILES['profile_picture']) && $_FILES['profile_picture']['error'] == 0) {
        $allowed_types = ['image/jpeg', 'image/png', 'image/jpg'];
        $file_type = $_FILES['profile_picture']['type'];
        $file_size = $_FILES['profile_picture']['size'];
        
        if(!in_array($file_type, $allowed_types)) {
            $errors[] = "Only JPG and PNG images are allowed.";
        }
        
        if($file_size > MAX_FILE_SIZE) {
            $errors[] = "File size must be less than 2MB.";
        }
        
        if(empty($errors)) {
            $file_extension = pathinfo($_FILES['profile_picture']['name'], PATHINFO_EXTENSION);
            $new_filename = 'profile_' . $user_id . '_' . time() . '.' . $file_extension;
            $upload_path = PROFILE_UPLOAD_PATH . $new_filename;
            
            if(move_uploaded_file($_FILES['profile_picture']['tmp_name'], $upload_path)) {
                // Delete old profile picture
                if($user['profile_picture'] && $user['profile_picture'] != 'default-avatar.png') {
                    $old_file = PROFILE_UPLOAD_PATH . $user['profile_picture'];
                    if(file_exists($old_file)) {
                        unlink($old_file);
                    }
                }
                
                $stmt = $conn->prepare("UPDATE users SET profile_picture = ? WHERE user_id = ?");
                $stmt->bind_param("si", $new_filename, $user_id);
                $stmt->execute();
                $stmt->close();
                // ✅ ADD THIS LINE - Updates session immediately
                $_SESSION['user_profile_picture'] = $new_filename;
                
                setMessage('success', 'Profile picture updated successfully!');
                header("Location: profile.php");
                exit;
            } else {
                $errors[] = "Failed to upload profile picture.";
            }
        }
    }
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
            <h2 class="mb-4"><i class="fas fa-user"></i> My Profile</h2>
            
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
            
            <!-- Profile Picture -->
            <div class="card mb-4">
                <div class="card-body text-center">
                    <h5 class="card-title mb-4">Profile Picture</h5>
                    <form method="POST" enctype="multipart/form-data">
                        <div class="profile-avatar-upload">
                            <img src="<?php echo SITE_URL . 'uploads/profiles/' . ($user['profile_picture'] ?? 'default-avatar.png'); ?>" 
                                 alt="Profile" 
                                 class="profile-avatar"
                                 id="profilePreview">
                            <label for="profilePictureInput">
                                <i class="fas fa-camera"></i>
                            </label>
                            <input type="file" 
                                   id="profilePictureInput" 
                                   name="profile_picture" 
                                   accept="image/jpeg,image/png,image/jpg"
                                   onchange="this.form.submit()">
                        </div>
                        <p class="text-muted mt-3 mb-0">
                            <small>Allowed: JPG, PNG • Max size: 2MB • Recommended: 500x500px</small>
                        </p>
                    </form>
                </div>
            </div>
            
            <!-- Basic Information -->
            <div class="card mb-4">
                <div class="card-header">
                    <h5 class="mb-0"><i class="fas fa-info-circle"></i> Basic Information</h5>
                </div>
                <div class="card-body">
                    <form method="POST">
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Full Name</label>
                                <input type="text" class="form-control" name="full_name" 
                                       value="<?php echo htmlspecialchars($user['full_name']); ?>" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Email</label>
                                <input type="email" class="form-control" 
                                       value="<?php echo htmlspecialchars($user['email']); ?>" disabled>
                                <small class="text-muted">Email cannot be changed</small>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Phone</label>
                                <input type="tel" class="form-control" name="phone" 
                                       value="<?php echo htmlspecialchars($user['phone'] ?? ''); ?>">
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Date of Birth</label>
                                <input type="date" class="form-control" name="date_of_birth" 
                                       value="<?php echo htmlspecialchars($user['date_of_birth'] ?? ''); ?>">
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Gender</label>
                                <select class="form-control" name="gender">
                                    <option value="">Select Gender</option>
                                    <option value="male" <?php echo ($user['gender'] ?? '') == 'male' ? 'selected' : ''; ?>>Male</option>
                                    <option value="female" <?php echo ($user['gender'] ?? '') == 'female' ? 'selected' : ''; ?>>Female</option>
                                    <option value="other" <?php echo ($user['gender'] ?? '') == 'other' ? 'selected' : ''; ?>>Other</option>
                                </select>
                            </div>
                        </div>
                        <button type="submit" name="update_basic" class="btn btn-primary">
                            <i class="fas fa-save"></i> Update Basic Info
                        </button>
                    </form>
                </div>
            </div>
            
            <!-- Health Profile -->
            <div class="card mb-4">
                <div class="card-header">
                    <h5 class="mb-0"><i class="fas fa-heartbeat"></i> Health Profile</h5>
                </div>
                <div class="card-body">
                    <form method="POST">
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Height (cm)</label>
                                <input type="number" step="0.1" class="form-control" name="height" 
                                       value="<?php echo htmlspecialchars($user['height'] ?? ''); ?>" 
                                       min="50" max="250">
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Weight (kg)</label>
                                <input type="number" step="0.1" class="form-control" name="weight" 
                                       value="<?php echo htmlspecialchars($user['weight'] ?? ''); ?>" 
                                       min="10" max="300">
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Activity Level</label>
                                <select class="form-control" name="activity_level">
                                    <option value="sedentary" <?php echo ($user['activity_level'] ?? '') == 'sedentary' ? 'selected' : ''; ?>>Sedentary (Little/No Exercise)</option>
                                    <option value="light" <?php echo ($user['activity_level'] ?? '') == 'light' ? 'selected' : ''; ?>>Light (1-3 days/week)</option>
                                    <option value="moderate" <?php echo ($user['activity_level'] ?? '') == 'moderate' ? 'selected' : ''; ?>>Moderate (3-5 days/week)</option>
                                    <option value="very_active" <?php echo ($user['activity_level'] ?? '') == 'very_active' ? 'selected' : ''; ?>>Very Active (6-7 days/week)</option>
                                    <option value="extra_active" <?php echo ($user['activity_level'] ?? '') == 'extra_active' ? 'selected' : ''; ?>>Extra Active (Intense Daily)</option>
                                </select>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Health Goal</label>
                                <select class="form-control" name="health_goal">
                                    <option value="lose_weight" <?php echo ($user['health_goal'] ?? '') == 'lose_weight' ? 'selected' : ''; ?>>Lose Weight</option>
                                    <option value="gain_weight" <?php echo ($user['health_goal'] ?? '') == 'gain_weight' ? 'selected' : ''; ?>>Gain Weight</option>
                                    <option value="maintain" <?php echo ($user['health_goal'] ?? '') == 'maintain' ? 'selected' : ''; ?>>Maintain Weight</option>
                                    <option value="build_muscle" <?php echo ($user['health_goal'] ?? '') == 'build_muscle' ? 'selected' : ''; ?>>Build Muscle</option>
                                </select>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Dietary Preference</label>
                                <select class="form-control" name="dietary_preference">
                                    <option value="non_vegetarian" <?php echo ($user['dietary_preference'] ?? '') == 'non_vegetarian' ? 'selected' : ''; ?>>Non-Vegetarian</option>
                                    <option value="vegetarian" <?php echo ($user['dietary_preference'] ?? '') == 'vegetarian' ? 'selected' : ''; ?>>Vegetarian</option>
                                    <option value="vegan" <?php echo ($user['dietary_preference'] ?? '') == 'vegan' ? 'selected' : ''; ?>>Vegan</option>
                                    <option value="pescatarian" <?php echo ($user['dietary_preference'] ?? '') == 'pescatarian' ? 'selected' : ''; ?>>Pescatarian</option>
                                </select>
                            </div>
                            <div class="col-md-12 mb-3">
                                <label class="form-label">Allergies (comma-separated)</label>
                                <input type="text" class="form-control" name="allergies" 
                                       value="<?php echo htmlspecialchars($user['allergies'] ?? ''); ?>" 
                                       placeholder="e.g., Peanuts, Dairy, Gluten">
                            </div>
                            <div class="col-md-12 mb-3">
                                <label class="form-label">Medical Conditions</label>
                                <textarea class="form-control" name="medical_conditions" rows="3" 
                                          placeholder="Any medical conditions we should know about..."><?php echo htmlspecialchars($user['medical_conditions'] ?? ''); ?></textarea>
                            </div>
                        </div>
                        <button type="submit" name="update_health" class="btn btn-primary">
                            <i class="fas fa-save"></i> Update Health Profile
                        </button>
                    </form>
                </div>
            </div>
            
            <!-- Change Password -->
            <div class="card">
                <div class="card-header">
                    <h5 class="mb-0"><i class="fas fa-lock"></i> Change Password</h5>
                </div>
                <div class="card-body">
                    <form method="POST" id="changePasswordForm">
                        <div class="mb-3">
                            <label class="form-label">Current Password</label>
                            <input type="password" class="form-control" name="current_password" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">New Password</label>
                            <input type="password" class="form-control" name="new_password" id="newPassword" required minlength="8">
                            <div id="passwordStrength"></div>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Confirm New Password</label>
                            <input type="password" class="form-control" name="confirm_password" id="confirmPassword" required>
                            <div id="passwordMatch"></div>
                        </div>
                        <button type="submit" name="change_password" class="btn btn-primary">
                            <i class="fas fa-key"></i> Change Password
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
// Password strength checker
document.getElementById('newPassword').addEventListener('keyup', function() {
    const password = this.value;
    let strength = 0;
    
    if(password.length >= 8) strength++;
    if(password.match(/[a-z]+/)) strength++;
    if(password.match(/[A-Z]+/)) strength++;
    if(password.match(/[0-9]+/)) strength++;
    if(password.match(/[@$!%*?&#]+/)) strength++;
    
    const strengthDiv = document.getElementById('passwordStrength');
    
    if(password.length === 0) {
        strengthDiv.innerHTML = '';
        return;
    }
    
    let feedback = '';
    switch(strength) {
        case 0:
        case 1:
            feedback = '<small class="text-danger"><i class="fas fa-times-circle"></i> Weak password</small>';
            break;
        case 2:
        case 3:
            feedback = '<small class="text-warning"><i class="fas fa-exclamation-circle"></i> Medium password</small>';
            break;
        case 4:
        case 5:
            feedback = '<small class="text-success"><i class="fas fa-check-circle"></i> Strong password</small>';
            break;
    }
    
    strengthDiv.innerHTML = feedback;
});

// Password match checker
document.getElementById('confirmPassword').addEventListener('keyup', function() {
    const password = document.getElementById('newPassword').value;
    const confirmPassword = this.value;
    const matchDiv = document.getElementById('passwordMatch');
    
    if(confirmPassword.length === 0) {
        matchDiv.innerHTML = '';
        return;
    }
    
    if(password === confirmPassword) {
        matchDiv.innerHTML = '<small class="text-success"><i class="fas fa-check-circle"></i> Passwords match</small>';
    } else {
        matchDiv.innerHTML = '<small class="text-danger"><i class="fas fa-times-circle"></i> Passwords do not match</small>';
    }
});
</script>

<?php require_once '../includes/footer.php'; ?>