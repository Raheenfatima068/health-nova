<?php
session_start();
require_once '../config/config.php';

if(!isset($_SESSION['admin_id'])) {
    header("Location: login.php");
    exit;
}

$pageTitle = "Manage Users";
$admin_id = $_SESSION['admin_id'];

$db = new Database();
$conn = $db->getConnection();

// Handle user deletion (soft delete)
if(isset($_GET['delete']) && isset($_GET['user_id'])) {
    $user_id = intval($_GET['user_id']);
    
    $stmt = $conn->prepare("UPDATE users SET is_active = 0 WHERE user_id = ?");
    $stmt->bind_param("i", $user_id);
    
    if($stmt->execute()) {
        // Log activity
        $ip_address = $_SERVER['REMOTE_ADDR'];
        $user_agent = $_SERVER['HTTP_USER_AGENT'];
        $stmt2 = $conn->prepare("INSERT INTO activity_log (admin_id, action, table_affected, record_id, ip_address, user_agent) VALUES (?, 'User Deactivated', 'users', ?, ?, ?)");
        $stmt2->bind_param("iiss", $admin_id, $user_id, $ip_address, $user_agent);
        $stmt2->execute();
        $stmt2->close();
        
        setMessage('success', 'User deactivated successfully.');
    }
    $stmt->close();
    header("Location: manage-users.php");
    exit;
}

// Handle user activation
if(isset($_GET['activate']) && isset($_GET['user_id'])) {
    $user_id = intval($_GET['user_id']);
    
    $stmt = $conn->prepare("UPDATE users SET is_active = 1 WHERE user_id = ?");
    $stmt->bind_param("i", $user_id);
    
    if($stmt->execute()) {
        setMessage('success', 'User activated successfully.');
    }
    $stmt->close();
    header("Location: manage-users.php");
    exit;
}

// Search and filter
$search = $_GET['search'] ?? '';
$status_filter = $_GET['status'] ?? 'all';

// Build query
$query = "SELECT u.*, up.height, up.weight, 
          (SELECT COUNT(*) FROM bmi_records WHERE user_id = u.user_id) as bmi_count,
          (SELECT COUNT(*) FROM workout_tracker WHERE user_id = u.user_id) as workout_count
          FROM users u
          LEFT JOIN user_profiles up ON u.user_id = up.user_id
          WHERE 1=1";
$params = [];
$types = "";

if(!empty($search)) {
    $query .= " AND (u.full_name LIKE ? OR u.email LIKE ?)";
    $search_param = "%$search%";
    $params[] = $search_param;
    $params[] = $search_param;
    $types .= "ss";
}

if($status_filter == 'active') {
    $query .= " AND u.is_active = 1";
} elseif($status_filter == 'inactive') {
    $query .= " AND u.is_active = 0";
}

$query .= " ORDER BY u.created_at DESC";

$stmt = $conn->prepare($query);
if(!empty($params)) {
    $stmt->bind_param($types, ...$params);
}
$stmt->execute();
$users = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
$stmt->close();

$db->closeConnection();

$additionalCSS = '<link rel="stylesheet" href="' . SITE_URL . 'assets/css/dashboard.css">';
require_once '../includes/header.php';
?>

<div class="container-fluid py-4">
    <div class="row">
        <div class="col-lg-3 col-md-4">
            <?php include 'sidebar.php'; ?>
        </div>
        
        <div class="col-lg-9 col-md-8">
            <h2 class="mb-4"><i class="fas fa-users"></i> Manage Users</h2>
            
            <?php displayMessage(); ?>
            
            <!-- Search and Filter -->
            <div class="card mb-4">
                <div class="card-body">
                    <form method="GET" class="row g-3">
                        <div class="col-md-6">
                            <label class="form-label">Search Users</label>
                            <input type="text" 
                                   class="form-control" 
                                   name="search" 
                                   placeholder="Search by name or email..."
                                   value="<?php echo htmlspecialchars($search); ?>">
                        </div>
                        <div class="col-md-4">
                            <label class="form-label">Status</label>
                            <select name="status" class="form-control">
                                <option value="all" <?php echo $status_filter == 'all' ? 'selected' : ''; ?>>All Users</option>
                                <option value="active" <?php echo $status_filter == 'active' ? 'selected' : ''; ?>>Active Only</option>
                                <option value="inactive" <?php echo $status_filter == 'inactive' ? 'selected' : ''; ?>>Inactive Only</option>
                            </select>
                        </div>
                        <div class="col-md-2 d-flex align-items-end">
                            <button type="submit" class="btn btn-primary w-100">
                                <i class="fas fa-search"></i> Search
                            </button>
                        </div>
                    </form>
                </div>
            </div>
            
            <!-- Users Table -->
            <div class="card">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <h5 class="mb-0">All Users (<?php echo count($users); ?>)</h5>
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-striped table-hover">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Name</th>
                                    <th>Email</th>
                                    <th>Height/Weight</th>
                                    <th>BMI Records</th>
                                    <th>Workouts</th>
                                    <th>Joined</th>
                                    <th>Status</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <?php foreach($users as $user): ?>
                                    <tr>
                                        <td><?php echo $user['user_id']; ?></td>
                                        <td>
                                            <strong><?php echo htmlspecialchars($user['full_name']); ?></strong>
                                            <?php if($user['email_verified']): ?>
                                                <i class="fas fa-check-circle text-success" title="Email Verified"></i>
                                            <?php endif; ?>
                                        </td>
                                        <td><?php echo htmlspecialchars($user['email']); ?></td>
                                        <td>
                                            <?php if($user['height'] && $user['weight']): ?>
                                                <?php echo $user['height']; ?>cm / <?php echo $user['weight']; ?>kg
                                            <?php else: ?>
                                                <span class="text-muted">Not set</span>
                                            <?php endif; ?>
                                        </td>
                                        <td><?php echo $user['bmi_count']; ?></td>
                                        <td><?php echo $user['workout_count']; ?></td>
                                        <td><?php echo date('M d, Y', strtotime($user['created_at'])); ?></td>
                                        <td>
                                            <?php if($user['is_active']): ?>
                                                <span class="badge bg-success">Active</span>
                                            <?php else: ?>
                                                <span class="badge bg-danger">Inactive</span>
                                            <?php endif; ?>
                                        </td>
                                        <td>
                                            <div class="btn-group btn-group-sm">
                                                <button class="btn btn-info" 
                                                        data-bs-toggle="modal" 
                                                        data-bs-target="#userModal<?php echo $user['user_id']; ?>"
                                                        title="View Details">
                                                    <i class="fas fa-eye"></i>
                                                </button>
                                                
                                                <?php if($user['is_active']): ?>
                                                    <a href="?delete=1&user_id=<?php echo $user['user_id']; ?>" 
                                                       class="btn btn-danger"
                                                       onclick="return confirm('Are you sure you want to deactivate this user?')"
                                                       title="Deactivate">
                                                        <i class="fas fa-ban"></i>
                                                    </a>
                                                <?php else: ?>
                                                    <a href="?activate=1&user_id=<?php echo $user['user_id']; ?>" 
                                                       class="btn btn-success"
                                                       title="Activate">
                                                        <i class="fas fa-check"></i>
                                                    </a>
                                                <?php endif; ?>
                                            </div>
                                        </td>
                                    </tr>
                                    
                                    <!-- User Details Modal -->
                                    <div class="modal fade" id="userModal<?php echo $user['user_id']; ?>" tabindex="-1">
                                        <div class="modal-dialog modal-lg">
                                            <div class="modal-content">
                                                <div class="modal-header">
                                                    <h5 class="modal-title">User Details: <?php echo htmlspecialchars($user['full_name']); ?></h5>
                                                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                                </div>
                                                <div class="modal-body">
                                                    <div class="row">
                                                        <div class="col-md-6 mb-3">
                                                            <strong>User ID:</strong> <?php echo $user['user_id']; ?>
                                                        </div>
                                                        <div class="col-md-6 mb-3">
                                                            <strong>Email:</strong> <?php echo htmlspecialchars($user['email']); ?>
                                                        </div>
                                                        <div class="col-md-6 mb-3">
                                                            <strong>Phone:</strong> <?php echo htmlspecialchars($user['phone'] ?? 'N/A'); ?>
                                                        </div>
                                                        <div class="col-md-6 mb-3">
                                                            <strong>Gender:</strong> <?php echo ucfirst($user['gender'] ?? 'N/A'); ?>
                                                        </div>
                                                        <div class="col-md-6 mb-3">
                                                            <strong>Date of Birth:</strong> <?php echo $user['date_of_birth'] ? date('M d, Y', strtotime($user['date_of_birth'])) : 'N/A'; ?>
                                                        </div>
                                                        <div class="col-md-6 mb-3">
                                                            <strong>Account Created:</strong> <?php echo date('M d, Y - h:i A', strtotime($user['created_at'])); ?>
                                                        </div>
                                                        <div class="col-md-6 mb-3">
                                                            <strong>Last Login:</strong> <?php echo $user['last_login'] ? date('M d, Y - h:i A', strtotime($user['last_login'])) : 'Never'; ?>
                                                        </div>
                                                        <div class="col-md-6 mb-3">
                                                            <strong>Email Verified:</strong> 
                                                            <?php echo $user['email_verified'] ? '<span class="badge bg-success">Yes</span>' : '<span class="badge bg-danger">No</span>'; ?>
                                                        </div>
                                                    </div>
                                                    
                                                    <hr>
                                                    
                                                    <h6>Activity Summary</h6>
                                                    <div class="row text-center">
                                                        <div class="col-4">
                                                            <h4 class="text-primary"><?php echo $user['bmi_count']; ?></h4>
                                                            <p class="text-muted mb-0">BMI Records</p>
                                                        </div>
                                                        <div class="col-4">
                                                            <h4 class="text-success"><?php echo $user['workout_count']; ?></h4>
                                                            <p class="text-muted mb-0">Workouts</p>
                                                        </div>
                                                        <div class="col-4">
                                                            <h4 class="text-warning">
                                                                <?php 
                                                                $db2 = new Database();
                                                                $conn2 = $db2->getConnection();
                                                                $stmt2 = $conn2->prepare("SELECT COUNT(*) as count FROM goals WHERE user_id = ? AND is_active = 1");
                                                                $stmt2->bind_param("i", $user['user_id']);
                                                                $stmt2->execute();
                                                                echo $stmt2->get_result()->fetch_assoc()['count'];
                                                                $stmt2->close();
                                                                $db2->closeConnection();
                                                                ?>
                                                            </h4>
                                                            <p class="text-muted mb-0">Active Goals</p>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="modal-footer">
                                                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                <?php endforeach; ?>
                            </tbody>
                        </table>
                    </div>
                    
                    <?php if(count($users) == 0): ?>
                        <div class="text-center py-5">
                            <i class="fas fa-users fa-4x text-muted mb-3"></i>
                            <h5>No users found</h5>
                            <p class="text-muted">Try adjusting your search criteria</p>
                        </div>
                    <?php endif; ?>
                </div>
            </div>
        </div>
    </div>
</div>

<?php require_once '../includes/footer.php'; ?>