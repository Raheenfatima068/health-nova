<?php
require_once '../config/config.php';

header('Content-Type: application/json');

if(!isLoggedIn()) {
    echo json_encode(['success' => false, 'message' => 'Not logged in']);
    exit;
}

$user_id = $_SESSION['user_id'];

if(!isset($_FILES['profile_picture']) || $_FILES['profile_picture']['error'] != 0) {
    echo json_encode(['success' => false, 'message' => 'No file uploaded']);
    exit;
}

$file = $_FILES['profile_picture'];
$allowed = ['image/jpeg', 'image/png', 'image/jpg'];

if(!in_array($file['type'], $allowed)) {
    echo json_encode(['success' => false, 'message' => 'Only JPG/PNG allowed']);
    exit;
}

if($file['size'] > 2097152) {
    echo json_encode(['success' => false, 'message' => 'Max 2MB allowed']);
    exit;
}

$ext = pathinfo($file['name'], PATHINFO_EXTENSION);
$new_name = 'profile_' . $user_id . '_' . time() . '.' . $ext;
$upload_dir = '../uploads/profiles/';
$upload_path = $upload_dir . $new_name;

if(!is_dir($upload_dir)) {
    mkdir($upload_dir, 0755, true);
}

if(move_uploaded_file($file['tmp_name'], $upload_path)) {
    $db = new Database();
    $conn = $db->getConnection();
    
    // Delete old picture
    $stmt = $conn->prepare("SELECT profile_picture FROM users WHERE user_id = ?");
    $stmt->bind_param("i", $user_id);
    $stmt->execute();
    $old = $stmt->get_result()->fetch_assoc();
    $stmt->close();
    
    if($old && $old['profile_picture'] != 'default-avatar.png') {
        $old_path = $upload_dir . $old['profile_picture'];
        if(file_exists($old_path)) unlink($old_path);
    }
    
    // Update database
    $stmt = $conn->prepare("UPDATE users SET profile_picture = ? WHERE user_id = ?");
    $stmt->bind_param("si", $new_name, $user_id);
    $stmt->execute();
    $stmt->close();
    $db->closeConnection();
    
    // Update session
    $_SESSION['user_profile_picture'] = $new_name;
    
    echo json_encode([
        'success' => true,
        'message' => 'Picture updated!',
        'url' => SITE_URL . 'uploads/profiles/' . $new_name
    ]);
} else {
    echo json_encode(['success' => false, 'message' => 'Upload failed']);
}
?>