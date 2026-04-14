<?php
require_once '../config/config.php';

// Redirect if already logged in
if(isLoggedIn()) {
    redirect('user/dashboard.php');
}

$pageTitle = "Reset Password";
$errors = [];
$success = false;
$valid_token = false;
$user_id = null;

// Verify token
if(isset($_GET['token'])) {
    $token = sanitize($_GET['token']);
    
    $db = new Database();
    $conn = $db->getConnection();
    
    $stmt = $conn->prepare("SELECT user_id, full_name, reset_token_expiry FROM users WHERE reset_token = ? AND is_active = 1");
    $stmt->bind_param("s", $token);
    $stmt->execute();
    $result = $stmt->get_result();
    
    if($result->num_rows > 0) {
        $user = $result->fetch_assoc();
        
        // Check if token is expired
        if(strtotime($user['reset_token_expiry']) > time()) {
            $valid_token = true;
            $user_id = $user['user_id'];
        } else {
            $errors[] = "Password reset link has expired. Please request a new one.";
        }
    } else {
        $errors[] = "Invalid password reset link.";
    }
    
    $stmt->close();
    $db->closeConnection();
}

// Handle password reset
if($_SERVER['REQUEST_METHOD'] == 'POST' && $valid_token) {
    $password = $_POST['password'];
    $confirm_password = $_POST['confirm_password'];
    
    if(empty($password)) {
        $errors[] = "Password is required.";
    } elseif(!validatePassword($password)) {
        $errors[] = "Password must be at least 8 characters with 1 uppercase, 1 number, and 1 special character.";
    }
    
    if($password !== $confirm_password) {
        $errors[] = "Passwords do not match.";
    }
    
    if(empty($errors)) {
        $db = new Database();
        $conn = $db->getConnection();
        
        $hashed_password = hashPassword($password);
        
        $stmt = $conn->prepare("UPDATE users SET password = ?, reset_token = NULL, reset_token_expiry = NULL, failed_login_attempts = 0, lockout_until = NULL WHERE user_id = ?");
        $stmt->bind_param("si", $hashed_password, $user_id);
        
        if($stmt->execute()) {
            $success = true;
            setMessage('success', 'Password reset successful! You can now login with your new password.');
            header("refresh:3;url=login.php");
        } else {
            $errors[] = "Failed to reset password. Please try again.";
        }
        
        $stmt->close();
        $db->closeConnection();
    }
}

require_once '../includes/header.php';
require_once '../includes/navbar.php';
?>

<section class="py-5">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-5 col-md-7">
                <div class="card shadow-lg">
                    <div class="card-header text-center">
                        <h3><i class="fas fa-lock"></i> Reset Password</h3>
                        <p class="mb-0 text-white">Create a new password for your account</p>
                    </div>
                    <div class="card-body p-4">
                        
                        <?php if(!empty($errors)): ?>
                            <div class="alert alert-danger">
                                <ul class="mb-0">
                                    <?php foreach($errors as $error): ?>
                                        <li><?php echo htmlspecialchars($error); ?></li>
                                    <?php endforeach; ?>
                                </ul>
                            </div>
                        <?php endif; ?>
                        
                        <?php if($success): ?>
                            <div class="alert alert-success">
                                <i class="fas fa-check-circle"></i> 
                                <strong>Password reset successful!</strong>
                                <p class="mb-0 mt-2">Redirecting to login page...</p>
                            </div>
                        <?php elseif($valid_token): ?>
                            
                            <form method="POST" action="" id="resetPasswordForm">
                                <!-- New Password -->
                                <div class="form-group mb-3">
                                    <label for="password" class="form-label">
                                        <i class="fas fa-lock"></i> New Password
                                    </label>
                                    <div class="input-group">
                                        <input type="password" 
                                               class="form-control" 
                                               id="password" 
                                               name="password" 
                                               placeholder="Create a strong password"
                                               required
                                               minlength="8"
                                               maxlength="72">
                                        <button class="btn btn-outline-secondary" type="button" id="togglePassword">
                                            <i class="fas fa-eye"></i>
                                        </button>
                                    </div>
                                    <div id="passwordStrength" class="mt-2"></div>
                                    <small class="text-muted">
                                        Must include: 8+ characters, 1 uppercase, 1 number, 1 special character
                                    </small>
                                </div>
                                
                                <!-- Confirm Password -->
                                <div class="form-group mb-3">
                                    <label for="confirm_password" class="form-label">
                                        <i class="fas fa-lock"></i> Confirm New Password
                                    </label>
                                    <input type="password" 
                                           class="form-control" 
                                           id="confirm_password" 
                                           name="confirm_password" 
                                           placeholder="Re-enter your password"
                                           required
                                           minlength="8"
                                           maxlength="72">
                                    <div id="passwordMatch" class="mt-2"></div>
                                </div>
                                
                                <!-- Submit Button -->
                                <div class="d-grid">
                                    <button type="submit" class="btn btn-primary btn-lg">
                                        <i class="fas fa-check"></i> Reset Password
                                    </button>
                                </div>
                            </form>
                            
                        <?php else: ?>
                            <div class="alert alert-warning">
                                <i class="fas fa-exclamation-triangle"></i> 
                                Invalid or expired reset link.
                            </div>
                            <a href="forgot-password.php" class="btn btn-primary">
                                <i class="fas fa-arrow-left"></i> Request New Reset Link
                            </a>
                        <?php endif; ?>
                        
                        <hr class="my-4">
                        
                        <div class="text-center">
                            <p class="mb-0">
                                <a href="login.php" class="text-primary">
                                    <i class="fas fa-arrow-left"></i> Back to Login
                                </a>
                            </p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<script>
// Toggle password visibility
document.getElementById('togglePassword').addEventListener('click', function() {
    const password = document.getElementById('password');
    const icon = this.querySelector('i');
    
    if(password.type === 'password') {
        password.type = 'text';
        icon.classList.remove('fa-eye');
        icon.classList.add('fa-eye-slash');
    } else {
        password.type = 'password';
        icon.classList.remove('fa-eye-slash');
        icon.classList.add('fa-eye');
    }
});

// Password strength checker
document.getElementById('password').addEventListener('keyup', function() {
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
document.getElementById('confirm_password').addEventListener('keyup', function() {
    const password = document.getElementById('password').value;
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