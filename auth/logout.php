<?php
require_once '../config/config.php';

// Log activity before destroying session
if(isLoggedIn()) {
    $db = new Database();
    $conn = $db->getConnection();
    
    $user_id = $_SESSION['user_id'];
    $ip_address = $_SERVER['REMOTE_ADDR'];
    $user_agent = $_SERVER['HTTP_USER_AGENT'];
    
    $stmt = $conn->prepare("INSERT INTO activity_log (user_id, action, ip_address, user_agent) VALUES (?, 'User Logout', ?, ?)");
    $stmt->bind_param("iss", $user_id, $ip_address, $user_agent);
    $stmt->execute();
    $stmt->close();
    
    $db->closeConnection();
}

// Clear session
session_unset();
session_destroy();

// Clear remember me cookie
if(isset($_COOKIE['remember_token'])) {
    setcookie('remember_token', '', time() - 3600, '/');
}

// Redirect to login
setMessage('success', 'You have been logged out successfully.');
redirect('auth/login.php');
?>