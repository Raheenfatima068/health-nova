<?php
require_once 'config/config.php';
$pageTitle = "Privacy Policy";
require_once 'includes/header.php';
require_once 'includes/navbar.php';
?>

<section class="features-section" style="padding-top:80px;">
    <div class="container">
        <div class="text-center mb-5">
            <h2>Privacy <span class="text-primary">Policy</span></h2>
            <p class="text-muted">Last updated: <?php echo date('F Y'); ?></p>
        </div>

        <div class="card feature-box">
            <div class="card-body" style="line-height:1.9;">

                <div class="alert alert-warning mb-4">
                    <i class="fas fa-exclamation-triangle"></i>
                    <strong>Health Disclaimer (SRS FR-43):</strong> Health Nova provides general health and fitness information for educational purposes only. It is <strong>not</strong> a substitute for professional medical advice, diagnosis, or treatment. Always consult a qualified healthcare provider before starting any health programme.
                </div>

                <h5 class="mt-4">1. Information We Collect</h5>
                <p>We collect information you provide during registration (name, email, date of birth, gender), health data you log (weight, height, BMI, diet, exercise, sleep, steps, water intake), and usage data to improve our services.</p>

                <h5 class="mt-4">2. How We Use Your Information</h5>
                <p>Your data is used to personalise your health recommendations, generate BMI and diet plans, track your progress, send you relevant notifications, and improve the platform. We do not sell your data to third parties.</p>

                <h5 class="mt-4">3. Data Security</h5>
                <p>All data is transmitted over HTTPS. Passwords are stored using bcrypt hashing. We apply role-based access control and protection against SQL injection and XSS attacks.</p>

                <h5 class="mt-4">4. Your Rights (SRS FR-44, FR-45)</h5>
                <p>You have the right to:</p>
                <ul>
                    <li>Access all personal data we hold about you</li>
                    <li>Request correction of inaccurate data</li>
                    <li>Request deletion of your account and associated data</li>
                    <li>Download a copy of your personal data (GDPR compliance)</li>
                </ul>
                <p>To exercise these rights, contact us at <strong>support@healthnova.com</strong> or use your profile settings.</p>

                <h5 class="mt-4">5. Minimum Age (SRS FR-42)</h5>
                <p>Health Nova is intended for users aged 13 and above. We do not knowingly collect data from children under 13.</p>

                <h5 class="mt-4">6. Cookies</h5>
                <p>We use session cookies to keep you logged in, and optional "remember me" cookies for convenience. No third-party advertising cookies are used.</p>

                <h5 class="mt-4">7. Data Retention (SRS FR-39-A)</h5>
                <p>Your data is retained for as long as your account is active. If you delete your account, data is soft-deleted first and permanently removed after 30 days.</p>

                <h5 class="mt-4">8. Changes to This Policy</h5>
                <p>We may update this Privacy Policy periodically. Registered users will be notified of significant changes via email or a dashboard notification.</p>

                <h5 class="mt-4">9. Contact</h5>
                <p>For any privacy-related queries, email us at <strong>support@healthnova.com</strong> or visit our <a href="<?php echo SITE_URL; ?>contact.php">Contact page</a>.</p>

            </div>
        </div>
    </div>
</section>

<?php require_once 'includes/footer.php'; ?>