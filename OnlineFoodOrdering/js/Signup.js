document.addEventListener('DOMContentLoaded', function () {
    // Password confirmation validation
    const password = document.getElementById('txtPassword');
    const confirmPassword = document.getElementById('txtConfirmPassword');

    if (password && confirmPassword) {
        confirmPassword.addEventListener('input', function () {
            if (password.value !== confirmPassword.value) {
                this.setCustomValidity('Passwords do not match');
            } else {
                this.setCustomValidity('');
            }
        });
    }

    // Input field focus effects
    const inputs = document.querySelectorAll('.form-input');
    inputs.forEach(input => {
        input.addEventListener('focus', function () {
            this.parentElement.querySelector('.input-icon').style.color = 'var(--primary)';
        });

        input.addEventListener('blur', function () {
            this.parentElement.querySelector('.input-icon').style.color = 'var(--text-light)';
        });
    });
});