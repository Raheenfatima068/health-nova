<?php
session_start();
require_once '../config/config.php';

// Log activity before logout
if(isset($_SESSION['admin_id'])) {
    $db = new Database();
    $conn = $db->getConnection();
    
    $admin_id = $_SESSION['admin_id'];
    $ip_address = $_SERVER['REMOTE_ADDR'];
    $user_agent = $_SERVER['HTTP_USER_AGENT'];
    
    $stmt = $conn->prepare("INSERT INTO activity_log (admin_id, action, ip_address, user_agent) VALUES (?, 'Admin Logout', ?, ?)");
    $stmt->bind_param("iss", $admin_id, $ip_address, $user_agent);
    $stmt->execute();
    $stmt->close();
    
    $db->closeConnection();
}

// Clear session
session_unset();
session_destroy();

// Redirect to admin login
header("Location: login.php");
exit;
?>