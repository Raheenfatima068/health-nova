<?php
// Start session
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

// Timezone
date_default_timezone_set('Asia/Karachi');

// Site configuration
define('SITE_NAME', 'Health Nova');
define('SITE_URL', 'http://localhost/health-nova/');
define('SITE_EMAIL', 'support@healthnova.com');

// Security
define('SESSION_TIMEOUT', 1800); // 30 minutes in seconds
define('MAX_LOGIN_ATTEMPTS', 3);
define('LOCKOUT_TIME', 900); // 15 minutes

// Upload settings
define('UPLOAD_PATH', __DIR__ . '/../uploads/');
define('PROFILE_UPLOAD_PATH', UPLOAD_PATH . 'profiles/');
define('MAX_FILE_SIZE', 2097152); // 2MB in bytes
define('ALLOWED_IMAGE_TYPES', ['image/jpeg', 'image/png', 'image/jpg']);

// Pagination
define('RECORDS_PER_PAGE', 10);

// Password requirements
define('MIN_PASSWORD_LENGTH', 8);
define('PASSWORD_PATTERN', '/^(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$/');

// BMI Ranges
define('BMI_UNDERWEIGHT', 18.5);
define('BMI_NORMAL', 24.9);
define('BMI_OVERWEIGHT', 29.9);

// Health tracking defaults
define('DEFAULT_WATER_GOAL', 8); // cups
define('DEFAULT_STEP_GOAL', 10000);
define('DEFAULT_SLEEP_GOAL', 8); // hours

// Error reporting (turn off in production)
error_reporting(E_ALL);
ini_set('display_errors', 1);

// Include database
require_once __DIR__ . '/database.php';

// Helper functions
function sanitize($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data, ENT_QUOTES, 'UTF-8');
    return $data;
}

function isLoggedIn() {
    return isset($_SESSION['user_id']) && !empty($_SESSION['user_id']);
}

function isAdmin() {
    return isset($_SESSION['user_role']) && $_SESSION['user_role'] === 'admin';
}

function redirect($url) {
    header("Location: " . SITE_URL . $url);
    exit();
}

function setMessage($type, $message) {
    $_SESSION['message'] = $message;
    $_SESSION['message_type'] = $type; // success, error, warning, info
}

function displayMessage() {
    if(isset($_SESSION['message'])) {
        $type = $_SESSION['message_type'] ?? 'info';
        $message = $_SESSION['message'];
        
        $alertClass = [
            'success' => 'alert-success',
            'error' => 'alert-danger',
            'warning' => 'alert-warning',
            'info' => 'alert-info'
        ];
        
        echo '<div class="alert ' . $alertClass[$type] . ' alert-dismissible fade show" role="alert">
                ' . htmlspecialchars($message) . '
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
              </div>';
        
        unset($_SESSION['message']);
        unset($_SESSION['message_type']);
    }
}

function checkSessionTimeout() {
    if (isset($_SESSION['last_activity'])) {
        if (time() - $_SESSION['last_activity'] > SESSION_TIMEOUT) {
            session_unset();
            session_destroy();
            redirect('auth/login.php?timeout=1');
        }
    }
    $_SESSION['last_activity'] = time();
}

function generateToken() {
    return bin2hex(random_bytes(32));
}

function validateEmail($email) {
    return filter_var($email, FILTER_VALIDATE_EMAIL);
}

function validatePassword($password) {
    return preg_match(PASSWORD_PATTERN, $password);
}

function hashPassword($password) {
    return password_hash($password, PASSWORD_BCRYPT, ['cost' => 12]);
}

function verifyPassword($password, $hash) {
    return password_verify($password, $hash);
}

// Auto-check session timeout for logged-in users
if(isLoggedIn()) {
    checkSessionTimeout();
}
// Always refresh profile picture from database
if(isLoggedIn()) {
    $db_pic = new Database();
    $conn_pic = $db_pic->getConnection();
    $stmt_pic = $conn_pic->prepare("SELECT profile_picture, full_name, email FROM users WHERE user_id = ?");
    $stmt_pic->bind_param("i", $_SESSION['user_id']);
    $stmt_pic->execute();
    $result_pic = $stmt_pic->get_result();
    if($result_pic->num_rows > 0) {
        $user_pic = $result_pic->fetch_assoc();
        $_SESSION['user_profile_picture'] = $user_pic['profile_picture'] ?? 'default-avatar.png';
        $_SESSION['user_name'] = $user_pic['full_name'];
        $_SESSION['user_email'] = $user_pic['email'];
    }
    $stmt_pic->close();
    $db_pic->closeConnection();
}
?>