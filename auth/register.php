<?php
error_reporting(E_ALL);
ini_set('display_errors', 1);

require_once '../config/config.php';

if(isLoggedIn()) {
    redirect('user/dashboard.php');
}

$pageTitle = "Register";
$errors = [];
$success = false;

if($_SERVER['REQUEST_METHOD'] == 'POST') {
    $full_name = sanitize($_POST['full_name']);
    $email = sanitize($_POST['email']);
    $password = $_POST['password'];
    $confirm_password = $_POST['confirm_password'];
    $phone = sanitize($_POST['phone'] ?? '');
    $date_of_birth = sanitize($_POST['date_of_birth'] ?? '');
    $gender = sanitize($_POST['gender'] ?? '');
    $terms_accepted = isset($_POST['terms_accepted']);
    
    // Simple validation
    if(empty($full_name) || strlen($full_name) < 2) {
        $errors[] = "Full name must be at least 2 characters.";
    }
    
    if(empty($email) || !filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = "Valid email is required.";
    }
    
    if(empty($password)) {
        $errors[] = "Password is required.";
    } elseif(strlen($password) < 8) {
        $errors[] = "Password must be at least 8 characters.";
    } elseif(!preg_match('/[A-Z]/', $password)) {
        $errors[] = "Password must contain at least 1 uppercase letter.";
    } elseif(!preg_match('/[0-9]/', $password)) {
        $errors[] = "Password must contain at least 1 number.";
    } elseif(!preg_match('/[@$!%*?&#]/', $password)) {
        $errors[] = "Password must contain at least 1 special character (@$!%*?&#).";
    }
    
    if($password !== $confirm_password) {
        $errors[] = "Passwords do not match.";
    }
    
    if(!empty($date_of_birth)) {
        $dob = new DateTime($date_of_birth);
        $today = new DateTime();
        $age = $today->diff($dob)->y;
        if($age < 13) {
            $errors[] = "Must be at least 13 years old.";
        }
    }
    
    if(!$terms_accepted) {
        $errors[] = "You must accept Terms & Conditions.";
    }
    
    if(empty($errors)) {
        $db = new Database();
        $conn = $db->getConnection();
        
        // Check existing email
        $stmt = $conn->prepare("SELECT user_id FROM users WHERE email = ?");
        $stmt->bind_param("s", $email);
        $stmt->execute();
        if($stmt->get_result()->num_rows > 0) {
            $errors[] = "Email already registered.";
        }
        $stmt->close();
        
        if(empty($errors)) {
            // Hash password
            $hashed_password = password_hash($password, PASSWORD_BCRYPT);
            $verification_token = bin2hex(random_bytes(32));
            
            // Insert user (auto-verify for testing)
            $stmt = $conn->prepare("INSERT INTO users (full_name, email, password, phone, date_of_birth, gender, verification_token, email_verified, is_active) VALUES (?, ?, ?, ?, ?, ?, ?, 1, 1)");
            $stmt->bind_param("sssssss", $full_name, $email, $hashed_password, $phone, $date_of_birth, $gender, $verification_token);
            
            if($stmt->execute()) {
                $user_id = $conn->insert_id;
                
                // Create profile
                $stmt2 = $conn->prepare("INSERT INTO user_profiles (user_id) VALUES (?)");
                $stmt2->bind_param("i", $user_id);
                $stmt2->execute();
                $stmt2->close();
                
                // Create streaks
                $stmt3 = $conn->prepare("INSERT INTO streaks (user_id, streak_type, current_streak, longest_streak) VALUES (?, 'workout', 0, 0), (?, 'nutrition', 0, 0), (?, 'water', 0, 0), (?, 'sleep', 0, 0)");
                $stmt3->bind_param("iiii", $user_id, $user_id, $user_id, $user_id);
                $stmt3->execute();
                $stmt3->close();
                
                $success = true;
                setMessage('success', 'Registration successful! You can now login.');
                
                echo '<script>
                    setTimeout(function() {
                        window.location.href = "login.php";
                    }, 2000);
                </script>';
            } else {
                $errors[] = "Registration failed: " . $stmt->error;
            }
            $stmt->close();
        }
        $db->closeConnection();
    }
}

require_once '../includes/header.php';
require_once '../includes/navbar.php';
?>

<section class="py-5">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-6 col-md-8">
                <div class="card shadow-lg">
                    <div class="card-header text-center">
                        <h3><i class="fas fa-user-plus"></i> Create Account</h3>
                    </div>
                    <div class="card-body p-4">
                        
                        <?php if(!empty($errors)): ?>
                            <div class="alert alert-danger">
                                <strong>Please fix these errors:</strong>
                                <ul class="mb-0 mt-2">
                                    <?php foreach($errors as $error): ?>
                                        <li><?php echo $error; ?></li>
                                    <?php endforeach; ?>
                                </ul>
                            </div>
                        <?php endif; ?>
                        
                        <?php if($success): ?>
                            <div class="alert alert-success">
                                <i class="fas fa-check-circle"></i> <strong>Success!</strong> Redirecting to login...
                            </div>
                        <?php else: ?>
                        
                        <form method="POST">
                            <div class="mb-3">
                                <label class="form-label">Full Name *</label>
                                <input type="text" class="form-control" name="full_name" 
                                       value="<?php echo htmlspecialchars($_POST['full_name'] ?? ''); ?>" required>
                            </div>
                            
                            <div class="mb-3">
                                <label class="form-label">Email *</label>
                                <input type="email" class="form-control" name="email" 
                                       value="<?php echo htmlspecialchars($_POST['email'] ?? ''); ?>" required>
                            </div>
                            
                            <div class="mb-3">
                                <label class="form-label">Phone</label>
                                <input type="text" class="form-control" name="phone" 
                                       value="<?php echo htmlspecialchars($_POST['phone'] ?? ''); ?>">
                            </div>
                            
                            <div class="mb-3">
                                <label class="form-label">Date of Birth</label>
                                <input type="date" class="form-control" name="date_of_birth" 
                                       value="<?php echo htmlspecialchars($_POST['date_of_birth'] ?? ''); ?>">
                            </div>
                            
                            <div class="mb-3">
                                <label class="form-label">Gender</label><br>
                                <input type="radio" name="gender" value="male" id="male"> <label for="male">Male</label>
                                <input type="radio" name="gender" value="female" id="female" class="ms-3"> <label for="female">Female</label>
                                <input type="radio" name="gender" value="other" id="other" class="ms-3"> <label for="other">Other</label>
                            </div>
                            
                            <div class="mb-3">
                                <label class="form-label">Password *</label>
                                <input type="password" class="form-control" name="password" required>
                                <small class="text-muted">Min 8 chars, 1 uppercase, 1 number, 1 special (@$!%*?&#)</small>
                            </div>
                            
                            <div class="mb-3">
                                <label class="form-label">Confirm Password *</label>
                                <input type="password" class="form-control" name="confirm_password" required>
                            </div>
                            
                            <div class="mb-3">
                                <input type="checkbox" name="terms_accepted" id="terms" required>
                                <label for="terms">I accept Terms & Conditions *</label>
                            </div>
                            
                            <button type="submit" class="btn btn-primary w-100">
                                <i class="fas fa-user-plus"></i> Register
                            </button>
                        </form>
                        
                        <?php endif; ?>
                        
                        <hr>
                        <div class="text-center">
                            <a href="login.php">Already have an account? Login</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<?php require_once '../includes/footer.php'; ?>