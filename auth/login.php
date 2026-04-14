<?php
require_once '../config/config.php';

// Redirect if already logged in
if(isLoggedIn()) {
    redirect('user/dashboard.php');
}

$pageTitle = "Login";
$errors = [];

// Handle form submission
if($_SERVER['REQUEST_METHOD'] == 'POST') {
    $email = sanitize($_POST['email']);
    $password = $_POST['password'];
    $remember_me = isset($_POST['remember_me']);
    
    // Validation
    if(empty($email) || !validateEmail($email)) {
        $errors[] = "Please enter a valid email address.";
    }
    
    if(empty($password)) {
        $errors[] = "Password is required.";
    }
    
    if(empty($errors)) {
        $db = new Database();
        $conn = $db->getConnection();
        
        // Get user by email
        $stmt = $conn->prepare("SELECT user_id, full_name, email, password, email_verified, is_active, failed_login_attempts, lockout_until FROM users WHERE email = ?");
        $stmt->bind_param("s", $email);
        $stmt->execute();
        $result = $stmt->get_result();
        
        if($result->num_rows > 0) {
            $user = $result->fetch_assoc();
            
            // Check if account is locked
            if($user['lockout_until'] && strtotime($user['lockout_until']) > time()) {
                $remaining_minutes = ceil((strtotime($user['lockout_until']) - time()) / 60);
                $errors[] = "Account locked due to multiple failed login attempts. Please try again in {$remaining_minutes} minutes.";
            }
            // Check if account is active
            elseif($user['is_active'] != 1) {
                $errors[] = "Your account has been deactivated. Please contact support.";
            }
            // Check if email is verified
            elseif($user['email_verified'] != 1) {
                $errors[] = "Please verify your email address before logging in.";
            }
            // Verify password
            elseif(verifyPassword($password, $user['password'])) {
                // Reset failed attempts
                $stmt2 = $conn->prepare("UPDATE users SET failed_login_attempts = 0, lockout_until = NULL, last_login = NOW() WHERE user_id = ?");
                $stmt2->bind_param("i", $user['user_id']);
                $stmt2->execute();
                $stmt2->close();
                
                                // Set session variables
                $_SESSION['user_id'] = $user['user_id'];
                $_SESSION['user_name'] = $user['full_name'];
                $_SESSION['user_email'] = $user['email'];
                $_SESSION['user_role'] = 'user';
                $_SESSION['last_activity'] = time();
                
                // ✅ Load profile picture into session
                $stmt_pic = $conn->prepare("SELECT profile_picture FROM users WHERE user_id = ?");
                $stmt_pic->bind_param("i", $user['user_id']);
                $stmt_pic->execute();
                $pic_data = $stmt_pic->get_result()->fetch_assoc();
                $_SESSION['user_profile_picture'] = $pic_data['profile_picture'] ?? 'default-avatar.png';
                $stmt_pic->close();
                
                // Remember me functionality
                if($remember_me) {
                    $token = generateToken();
                    setcookie('remember_token', $token, time() + (30 * 24 * 60 * 60), '/'); // 30 days
                }
                
                // Log activity
                $ip_address = $_SERVER['REMOTE_ADDR'];
                $user_agent = $_SERVER['HTTP_USER_AGENT'];
                $stmt3 = $conn->prepare("INSERT INTO activity_log (user_id, action, ip_address, user_agent) VALUES (?, 'User Login', ?, ?)");
                $stmt3->bind_param("iss", $user['user_id'], $ip_address, $user_agent);
                $stmt3->execute();
                $stmt3->close();
                
                // Redirect to dashboard
                setMessage('success', 'Welcome back, ' . $user['full_name'] . '!');
                redirect('user/dashboard.php');
            } else {
                // Increment failed attempts
                $failed_attempts = $user['failed_login_attempts'] + 1;
                
                if($failed_attempts >= MAX_LOGIN_ATTEMPTS) {
                    $lockout_until = date('Y-m-d H:i:s', time() + LOCKOUT_TIME);
                    $stmt2 = $conn->prepare("UPDATE users SET failed_login_attempts = ?, lockout_until = ? WHERE user_id = ?");
                    $stmt2->bind_param("isi", $failed_attempts, $lockout_until, $user['user_id']);
                    $stmt2->execute();
                    $stmt2->close();
                    $errors[] = "Too many failed login attempts. Account locked for 15 minutes.";
                } else {
                    $stmt2 = $conn->prepare("UPDATE users SET failed_login_attempts = ? WHERE user_id = ?");
                    $stmt2->bind_param("ii", $failed_attempts, $user['user_id']);
                    $stmt2->execute();
                    $stmt2->close();
                    $remaining_attempts = MAX_LOGIN_ATTEMPTS - $failed_attempts;
                    $errors[] = "Invalid email or password. {$remaining_attempts} attempts remaining.";
                }
            }
        } else {
            $errors[] = "Invalid email or password.";
        }
        
        $stmt->close();
        $db->closeConnection();
    }
}

// Check for timeout message
if(isset($_GET['timeout'])) {
    $errors[] = "Your session has expired. Please login again.";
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
                        <h3><i class="fas fa-sign-in-alt"></i> Login to Health Nova</h3>
                        <p class="mb-0 text-white">Welcome back! Continue your fitness journey</p>
                    </div>
                    <div class="card-body p-4">
                        
                        <?php if(!empty($errors)): ?>
                            <div class="alert alert-danger">
                                <strong><i class="fas fa-exclamation-triangle"></i> Error:</strong>
                                <ul class="mb-0 mt-2">
                                    <?php foreach($errors as $error): ?>
                                        <li><?php echo htmlspecialchars($error); ?></li>
                                    <?php endforeach; ?>
                                </ul>
                            </div>
                        <?php endif; ?>
                        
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
                                       value="<?php echo htmlspecialchars($_POST['email'] ?? ''); ?>"
                                       required
                                       autofocus>
                            </div>
                            
                            <!-- Password -->
                            <div class="form-group mb-3">
                                <label for="password" class="form-label">
                                    <i class="fas fa-lock"></i> Password
                                </label>
                                <div class="input-group">
                                    <input type="password" 
                                           class="form-control" 
                                           id="password" 
                                           name="password" 
                                           placeholder="Enter your password"
                                           required>
                                    <button class="btn btn-outline-secondary" type="button" id="togglePassword">
                                        <i class="fas fa-eye"></i>
                                    </button>
                                </div>
                            </div>
                            
                            <!-- Remember Me & Forgot Password -->
                            <div class="d-flex justify-content-between align-items-center mb-3">
                                <div class="form-check">
                                    <input class="form-check-input" 
                                           type="checkbox" 
                                           id="remember_me" 
                                           name="remember_me">
                                    <label class="form-check-label" for="remember_me">
                                        Remember me
                                    </label>
                                </div>
                                <a href="forgot-password.php" class="text-primary">Forgot Password?</a>
                            </div>
                            
                            <!-- Submit Button -->
                            <div class="d-grid">
                                <button type="submit" class="btn btn-primary btn-lg">
                                    <i class="fas fa-sign-in-alt"></i> Login
                                </button>
                            </div>
                        </form>
                        
                        <hr class="my-4">
                        
                        <!-- Admin Login Link -->
                        <div class="text-center mb-3">
                            <a href="../admin/login.php" class="text-muted">
                                <i class="fas fa-user-shield"></i> Admin Login
                            </a>
                        </div>
                        
                        <!-- Register Link -->
                        <div class="text-center">
                            <p class="mb-0">Don't have an account? 
                                <a href="register.php" class="text-primary fw-bold">Register now</a>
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
</script>

<?php require_once '../includes/footer.php'; ?>