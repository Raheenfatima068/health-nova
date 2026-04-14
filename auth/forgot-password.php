<?php
require_once '../config/config.php';

// Redirect if already logged in
if(isLoggedIn()) {
    redirect('user/dashboard.php');
}

$pageTitle = "Forgot Password";
$errors = [];
$success = false;

if($_SERVER['REQUEST_METHOD'] == 'POST') {
    $email = sanitize($_POST['email']);
    
    if(empty($email) || !validateEmail($email)) {
        $errors[] = "Please enter a valid email address.";
    }
    
    if(empty($errors)) {
        $db = new Database();
        $conn = $db->getConnection();
        
        $stmt = $conn->prepare("SELECT user_id, full_name FROM users WHERE email = ? AND is_active = 1");
        $stmt->bind_param("s", $email);
        $stmt->execute();
        $result = $stmt->get_result();
        
        if($result->num_rows > 0) {
            $user = $result->fetch_assoc();
            $reset_token = generateToken();
            $reset_expiry = date('Y-m-d H:i:s', time() + 3600); // 1 hour
            
            $stmt2 = $conn->prepare("UPDATE users SET reset_token = ?, reset_token_expiry = ? WHERE user_id = ?");
            $stmt2->bind_param("ssi", $reset_token, $reset_expiry, $user['user_id']);
            $stmt2->execute();
            $stmt2->close();
            
            // In production, send email with reset link
            // For now, show the reset link (FOR TESTING ONLY)
            $reset_link = SITE_URL . "auth/reset-password.php?token=" . $reset_token;
            
            $success = true;
            $_SESSION['reset_link'] = $reset_link; // FOR TESTING ONLY
        } else {
            // Don't reveal if email exists (security best practice)
            $success = true;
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
                        <h3><i class="fas fa-key"></i> Forgot Password</h3>
                        <p class="mb-0 text-white">Reset your account password</p>
                    </div>
                    <div class="card-body p-4">
                        
                        <?php if(!empty($errors)): ?>
                            <div class="alert alert-danger">
                                <?php foreach($errors as $error): ?>
                                    <div><?php echo htmlspecialchars($error); ?></div>
                                <?php endforeach; ?>
                            </div>
                        <?php endif; ?>
                        
                        <?php if($success): ?>
                            <div class="alert alert-success">
                                <i class="fas fa-check-circle"></i> 
                                <strong>Password reset link sent!</strong>
                                <p class="mb-0 mt-2">If an account exists with this email, you will receive a password reset link.</p>
                                
                                <?php if(isset($_SESSION['reset_link'])): ?>
                                    <hr>
                                    <p class="mb-0"><strong>Testing Mode - Reset Link:</strong></p>
                                    <a href="<?php echo $_SESSION['reset_link']; ?>" class="btn btn-sm btn-primary mt-2">
                                        Click here to reset password
                                    </a>
                                    <?php unset($_SESSION['reset_link']); ?>
                                <?php endif; ?>
                            </div>
                        <?php else: ?>
                            
                            <p class="text-muted mb-4">
                                Enter your email address and we'll send you a link to reset your password.
                            </p>
                            
                            <form method="POST" action="">
                                <!-- Email -->
                                <div class="form-group mb-3">
                                    <label for="email" class="form-label">
                                        <i class="fas fa-envelope"></i> Email Address
                                    </label>
                                    <input type="email" 
                                           class="form-control" 
                                           id="email" 
                                           name="email" 
                                           placeholder="your.email@example.com"
                                           required
                                           autofocus>
                                </div>
                                
                                <!-- Submit Button -->
                                <div class="d-grid">
                                    <button type="submit" class="btn btn-primary btn-lg">
                                        <i class="fas fa-paper-plane"></i> Send Reset Link
                                    </button>
                                </div>
                            </form>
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

<?php require_once '../includes/footer.php'; ?>