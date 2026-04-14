<?php
session_start();
require_once '../config/config.php';

// Redirect if already logged in as admin
if(isset($_SESSION['admin_id'])) {
    header("Location: index.php");
    exit;
}

$pageTitle = "Admin Login";
$errors = [];

if($_SERVER['REQUEST_METHOD'] == 'POST') {
    $username = sanitize($_POST['username']);
    $password = $_POST['password'];
    
    if(empty($username) || empty($password)) {
        $errors[] = "Username and password are required.";
    }
    
    if(empty($errors)) {
        $db = new Database();
        $conn = $db->getConnection();
        
        $stmt = $conn->prepare("SELECT * FROM admin WHERE username = ? OR email = ?");
        $stmt->bind_param("ss", $username, $username);
        $stmt->execute();
        $result = $stmt->get_result();
        
        if($result->num_rows > 0) {
            $admin = $result->fetch_assoc();
            
            if(verifyPassword($password, $admin['password'])) {
                // Set admin session
                $_SESSION['admin_id'] = $admin['admin_id'];
                $_SESSION['admin_username'] = $admin['username'];
                $_SESSION['admin_name'] = $admin['full_name'];
                $_SESSION['user_role'] = 'admin';
                $_SESSION['last_activity'] = time();
                
                // Update last login
                $stmt2 = $conn->prepare("UPDATE admin SET last_login = NOW() WHERE admin_id = ?");
                $stmt2->bind_param("i", $admin['admin_id']);
                $stmt2->execute();
                $stmt2->close();
                
                // Log activity
                $ip_address = $_SERVER['REMOTE_ADDR'];
                $user_agent = $_SERVER['HTTP_USER_AGENT'];
                $stmt3 = $conn->prepare("INSERT INTO activity_log (admin_id, action, ip_address, user_agent) VALUES (?, 'Admin Login', ?, ?)");
                $stmt3->bind_param("iss", $admin['admin_id'], $ip_address, $user_agent);
                $stmt3->execute();
                $stmt3->close();
                
                header("Location: index.php");
                exit;
            } else {
                $errors[] = "Invalid username or password.";
            }
        } else {
            $errors[] = "Invalid username or password.";
        }
        
        $stmt->close();
        $db->closeConnection();
    }
}

require_once '../includes/header.php';
?>

<section class="py-5" style="min-height: 100vh; display: flex; align-items: center; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-5 col-md-7">
                <div class="card shadow-lg">
                    <div class="card-body p-5">
                        <div class="text-center mb-4">
                            <i class="fas fa-user-shield fa-3x text-primary mb-3"></i>
                            <h3>Admin Panel Login</h3>
                            <p class="text-muted">Health Nova Administration</p>
                        </div>
                        
                        <?php if(!empty($errors)): ?>
                            <div class="alert alert-danger">
                                <?php foreach($errors as $error): ?>
                                    <div><?php echo htmlspecialchars($error); ?></div>
                                <?php endforeach; ?>
                            </div>
                        <?php endif; ?>
                        
                        <form method="POST">
                            <div class="form-group mb-3">
                                <label class="form-label">
                                    <i class="fas fa-user"></i> Username or Email
                                </label>
                                <input type="text" 
                                       class="form-control form-control-lg" 
                                       name="username" 
                                       placeholder="Enter username or email"
                                       required 
                                       autofocus>
                            </div>
                            
                            <div class="form-group mb-4">
                                <label class="form-label">
                                    <i class="fas fa-lock"></i> Password
                                </label>
                                <input type="password" 
                                       class="form-control form-control-lg" 
                                       name="password" 
                                       placeholder="Enter password"
                                       required>
                            </div>
                            
                            <div class="d-grid mb-3">
                                <button type="submit" class="btn btn-primary btn-lg">
                                    <i class="fas fa-sign-in-alt"></i> Login to Admin Panel
                                </button>
                            </div>
                        </form>
                        
                        <hr>
                        
                        <div class="text-center">
                            <a href="<?php echo SITE_URL; ?>" class="text-muted">
                                <i class="fas fa-arrow-left"></i> Back to Website
                            </a>
                        </div>
                        
                        <div class="alert alert-info mt-4 mb-0">
                            <small>
                                <strong>Default Credentials:</strong><br>
                                Username: <code>admin</code><br>
                                Password: <code>Admin@123</code>
                            </small>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<?php require_once '../includes/footer.php'; ?>