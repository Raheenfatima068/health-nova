<?php
require_once 'config/config.php';
$pageTitle = "Contact Us";
$success = '';
$error   = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $name    = sanitize($_POST['name']    ?? '');
    $email   = sanitize($_POST['email']   ?? '');
    $subject = sanitize($_POST['subject'] ?? '');
    $message = sanitize($_POST['message'] ?? '');

    if (empty($name) || empty($email) || empty($subject) || empty($message)) {
        $error = 'All fields are required.';
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $error = 'Please enter a valid email address.';
    } else {
        // To actually send email: use PHPMailer + SMTP
        // mail($toEmail, $subject, $message); — basic fallback
        $success = 'Thank you for contacting us! We will get back to you within 24–48 hours.';
    }
}

require_once 'includes/header.php';
require_once 'includes/navbar.php';
?>

<section class="features-section" style="padding-top:80px;">
    <div class="container">
        <div class="text-center mb-5">
            <h2>Contact <span class="text-primary">Us</span></h2>
            <p class="text-muted">We'd love to hear from you</p>
        </div>

        <div class="row g-5">
            <div class="col-lg-4">
                <div class="card feature-box h-100">
                    <div class="card-body">
                        <h5 class="mb-4 text-primary"><i class="fas fa-map-marker-alt"></i> &nbsp;Address</h5>
                        <p class="text-muted mb-4">Karachi, Pakistan</p>

                        <h5 class="mb-2 text-primary"><i class="fas fa-envelope"></i> &nbsp;Email</h5>
                        <p class="text-muted mb-4">support@healthnova.com</p>

                        <h5 class="mb-2 text-primary"><i class="fas fa-phone"></i> &nbsp;Phone</h5>
                        <p class="text-muted">+92 300 1234567</p>
                    </div>
                </div>
            </div>

            <div class="col-lg-8">
                <?php if ($success): ?>
                    <div class="alert alert-success"><i class="fas fa-check-circle"></i> <?php echo $success; ?></div>
                <?php endif; ?>
                <?php if ($error): ?>
                    <div class="alert alert-danger"><i class="fas fa-exclamation-circle"></i> <?php echo $error; ?></div>
                <?php endif; ?>

                <div class="card feature-box">
                    <div class="card-body">
                        <h5 class="mb-4">Send a Message</h5>
                        <form method="POST" action="">
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label class="form-label">Your Name *</label>
                                    <input type="text" class="form-control" name="name"
                                           value="<?php echo htmlspecialchars($_POST['name'] ?? ''); ?>" required>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">Email Address *</label>
                                    <input type="email" class="form-control" name="email"
                                           value="<?php echo htmlspecialchars($_POST['email'] ?? ''); ?>" required>
                                </div>
                                <div class="col-12">
                                    <label class="form-label">Subject *</label>
                                    <input type="text" class="form-control" name="subject"
                                           value="<?php echo htmlspecialchars($_POST['subject'] ?? ''); ?>" required>
                                </div>
                                <div class="col-12">
                                    <label class="form-label">Message *</label>
                                    <textarea class="form-control" name="message" rows="6" required><?php echo htmlspecialchars($_POST['message'] ?? ''); ?></textarea>
                                </div>
                                <div class="col-12">
                                    <button type="submit" class="btn btn-primary">
                                        <i class="fas fa-paper-plane"></i> Send Message
                                    </button>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<?php require_once 'includes/footer.php'; ?>