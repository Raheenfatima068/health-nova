/**
 * HEALTH NOVA - Main JavaScript File
 * Production-Level JavaScript with validation and interactions
 */

// Document Ready
$(document).ready(function() {
    // Initialize tooltips
    var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));
    var tooltipList = tooltipTriggerList.map(function (tooltipTriggerEl) {
        return new bootstrap.Tooltip(tooltipTriggerEl);
    });
    
    // Auto-hide alerts after 5 seconds
    setTimeout(function() {
        $('.alert').fadeOut('slow');
    }, 5000);
    
    // Smooth scroll for anchor links
    $('a[href^="#"]').on('click', function(e) {
        e.preventDefault();
        var target = $(this.getAttribute('href'));
        if(target.length) {
            $('html, body').stop().animate({
                scrollTop: target.offset().top - 100
            }, 800);
        }
    });
    
    // Form validation styling
    $('form').on('submit', function() {
        $(this).find('.btn[type="submit"]').prop('disabled', true).html('<i class="fas fa-spinner fa-spin"></i> Processing...');
    });
});

// Password strength checker
function checkPasswordStrength(password) {
    let strength = 0;
    let feedback = '';
    
    if(password.length >= 8) strength++;
    if(password.match(/[a-z]+/)) strength++;
    if(password.match(/[A-Z]+/)) strength++;
    if(password.match(/[0-9]+/)) strength++;
    if(password.match(/[@$!%*?&#]+/)) strength++;
    
    switch(strength) {
        case 0:
        case 1:
            feedback = '<span class="text-danger">Weak</span>';
            break;
        case 2:
        case 3:
            feedback = '<span class="text-warning">Medium</span>';
            break;
        case 4:
        case 5:
            feedback = '<span class="text-success">Strong</span>';
            break;
    }
    
    return feedback;
}

// Email validation
function validateEmail(email) {
    const re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    return re.test(email);
}

// Confirm dialog helper
function confirmAction(message) {
    return confirm(message || 'Are you sure you want to proceed?');
}

// Number formatting
function formatNumber(num, decimals = 2) {
    return parseFloat(num).toFixed(decimals);
}

// Date formatting
function formatDate(date) {
    const d = new Date(date);
    return d.toLocaleDateString('en-US', { year: 'numeric', month: 'long', day: 'numeric' });
}

// Console message
console.log('%c Health Nova ', 'background: #7c3aed; color: white; font-size: 20px; padding: 10px;');
console.log('%c Developed by: Syeda Malaika Fatima, Raheen Fatima, Zainab Alvi ', 'color: #7c3aed; font-size: 12px;');