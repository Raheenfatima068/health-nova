<footer class="footer">
    <div class="container">
        <div class="row">
            <div class="col-md-4 mb-4">
                <h5><i class="fas fa-heartbeat"></i> Health Nova</h5>
                <p>Your smart companion for health and fitness journey. Track, plan, and achieve your wellness goals.</p>
                <div class="social-icons">
                    <a href="#" title="Facebook"><i class="fab fa-facebook-f"></i></a>
                    <a href="#" title="Twitter"><i class="fab fa-twitter"></i></a>
                    <a href="#" title="Instagram"><i class="fab fa-instagram"></i></a>
                    <a href="#" title="LinkedIn"><i class="fab fa-linkedin-in"></i></a>
                </div>
            </div>
            
            <div class="col-md-4 mb-4">
                <h5>Quick Links</h5>
                <a href="<?php echo SITE_URL; ?>"><i class="fas fa-angle-right"></i> Home</a>
                <a href="<?php echo SITE_URL; ?>about.php"><i class="fas fa-angle-right"></i> About Us</a>
                <a href="<?php echo SITE_URL; ?>contact.php"><i class="fas fa-angle-right"></i> Contact</a>
                <a href="<?php echo SITE_URL; ?>privacy-policy.php"><i class="fas fa-angle-right"></i> Privacy Policy</a>
            </div>
            
            <div class="col-md-4 mb-4">
                <h5>Contact Info</h5>
                <p><i class="fas fa-envelope"></i> support@healthnova.com</p>
                <p><i class="fas fa-phone"></i> +92 300 1234567</p>
                <p><i class="fas fa-map-marker-alt"></i> Karachi, Pakistan</p>
                <p class="mt-3">
                    <small><i class="fas fa-exclamation-triangle"></i> <strong>Disclaimer:</strong> Health Nova provides general health information and is not a substitute for professional medical advice.</small>
                </p>
            </div>
        </div>
        
        <div class="footer-bottom">
            <p>&copy; <?php echo date('Y'); ?> Health Nova. All Rights Reserved. | Developed by Team Health Nova</p>
            <p><small>Syeda Malaika Fatima | Raheen Fatima | Zainab Alvi</small></p>
        </div>
    </div>
</footer>

<!-- Bootstrap 5 JS Bundle -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<!-- jQuery -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<!-- Custom JavaScript -->
<script src="<?php echo SITE_URL; ?>assets/js/main.js"></script>

<?php if(isset($additionalJS)) echo $additionalJS; ?>

</body>
</html>