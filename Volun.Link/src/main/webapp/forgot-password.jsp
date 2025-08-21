<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Forgot Password - NGO Connect</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .forgot-password-container {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.1);
            overflow: hidden;
            width: 100%;
            max-width: 500px;
            animation: slideUp 0.8s ease;
        }

        .header {
            background: linear-gradient(135deg, #2c5aa0 0%, #1e3a8a 100%);
            color: white;
            padding: 2rem;
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .header::before {
            content: '';
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><circle cx="50" cy="50" r="30" fill="none" stroke="white" stroke-width="0.5" opacity="0.1"/></svg>');
            animation: rotate 20s linear infinite;
        }

        .header-content {
            position: relative;
            z-index: 2;
        }

        .header-content i {
            font-size: 3rem;
            color: #fbbf24;
            margin-bottom: 1rem;
        }

        .header-content h1 {
            font-size: 2rem;
            margin-bottom: 0.5rem;
            font-weight: 700;
        }

        .header-content p {
            opacity: 0.9;
            font-size: 1rem;
        }

        .back-btn {
            position: absolute;
            top: 20px;
            left: 20px;
            color: white;
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 8px;
            font-weight: 500;
            transition: all 0.3s ease;
            z-index: 10;
        }

        .back-btn:hover {
            color: #fbbf24;
            transform: translateX(-5px);
        }

        .form-container {
            padding: 2rem;
        }

        .step {
            display: none;
        }

        .step.active {
            display: block;
            animation: fadeIn 0.5s ease;
        }

        .step-indicator {
            display: flex;
            justify-content: center;
            margin-bottom: 2rem;
        }

        .step-indicator .step-item {
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .step-indicator .step-number {
            width: 30px;
            height: 30px;
            border-radius: 50%;
            background: #e5e7eb;
            color: #9ca3af;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 600;
            font-size: 14px;
        }

        .step-indicator .step-item.active .step-number {
            background: #2c5aa0;
            color: white;
        }

        .step-indicator .step-item.completed .step-number {
            background: #16a34a;
            color: white;
        }

        .step-indicator .step-line {
            width: 50px;
            height: 2px;
            background: #e5e7eb;
            margin: 0 10px;
        }

        .step-indicator .step-item.completed + .step-line {
            background: #16a34a;
        }

        .form-group {
            margin-bottom: 1.5rem;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #374151;
            font-weight: 600;
            font-size: 14px;
        }

        .form-input {
            width: 100%;
            padding: 15px 20px;
            border: 2px solid #e5e7eb;
            border-radius: 12px;
            font-size: 16px;
            transition: all 0.3s ease;
            background: #fafafa;
        }

        .form-input:focus {
            outline: none;
            border-color: #2c5aa0;
            background: white;
            box-shadow: 0 0 0 3px rgba(44, 90, 160, 0.1);
        }

        .form-input.error {
            border-color: #dc2626;
            background: #fef2f2;
        }

        .form-input.success {
            border-color: #16a34a;
            background: #f0fdf4;
        }

        .error-message, .success-message, .info-message {
            padding: 12px 16px;
            border-radius: 8px;
            margin-bottom: 20px;
            display: none;
        }

        .error-message {
            background: #fee2e2;
            color: #dc2626;
            border-left: 4px solid #dc2626;
        }

        .success-message {
            background: #dcfce7;
            color: #16a34a;
            border-left: 4px solid #16a34a;
        }

        .info-message {
            background: #dbeafe;
            color: #1d4ed8;
            border-left: 4px solid #1d4ed8;
        }

        .submit-btn {
            width: 100%;
            background: linear-gradient(135deg, #2c5aa0 0%, #1e3a8a 100%);
            color: white;
            border: none;
            padding: 15px;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }

        .submit-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(44, 90, 160, 0.3);
        }

        .submit-btn:disabled {
            opacity: 0.6;
            cursor: not-allowed;
            transform: none;
        }

        .spinner {
            display: none;
            width: 20px;
            height: 20px;
            border: 2px solid transparent;
            border-top: 2px solid white;
            border-radius: 50%;
            animation: spin 1s linear infinite;
        }

        .submit-btn.loading .spinner {
            display: inline-block;
        }

        .password-requirements {
            margin-top: 10px;
            font-size: 12px;
            color: #6b7280;
        }

        .requirement {
            display: flex;
            align-items: center;
            gap: 5px;
            margin-top: 4px;
        }

        .requirement i {
            font-size: 10px;
        }

        .requirement.met {
            color: #16a34a;
        }

        .password-strength {
            margin-top: 8px;
            height: 4px;
            background: #e5e7eb;
            border-radius: 2px;
            overflow: hidden;
        }

        .password-strength-fill {
            height: 100%;
            width: 0%;
            transition: all 0.3s ease;
            border-radius: 2px;
        }

        .strength-weak { background: #dc2626; width: 25%; }
        .strength-fair { background: #f59e0b; width: 50%; }
        .strength-good { background: #10b981; width: 75%; }
        .strength-strong { background: #059669; width: 100%; }

        .back-to-login {
            text-align: center;
            margin-top: 2rem;
            padding-top: 2rem;
            border-top: 1px solid #e5e7eb;
        }

        .back-to-login a {
            color: #2c5aa0;
            text-decoration: none;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            transition: color 0.3s ease;
        }

        .back-to-login a:hover {
            color: #1e3a8a;
        }

        .resend-code {
            text-align: center;
            margin-top: 1rem;
        }

        .resend-link {
            color: #2c5aa0;
            text-decoration: none;
            font-size: 14px;
            cursor: pointer;
        }

        .resend-link:hover {
            text-decoration: underline;
        }

        .resend-link.disabled {
            color: #9ca3af;
            cursor: not-allowed;
        }

        .countdown {
            color: #9ca3af;
            font-size: 14px;
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(50px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        @keyframes rotate {
            from { transform: rotate(0deg); }
            to { transform: rotate(360deg); }
        }

        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        @media (max-width: 768px) {
            .forgot-password-container {
                margin: 0 10px;
            }

            .header {
                padding: 1.5rem;
            }

            .header-content h1 {
                font-size: 1.5rem;
            }

            .form-container {
                padding: 1.5rem;
            }

            .step-indicator .step-line {
                width: 30px;
            }
        }
    </style>
</head>
<body>
    <div class="forgot-password-container">
        <!-- Header -->
        <div class="header">
            <a href="login.jsp" class="back-btn">
                <i class="fas fa-arrow-left"></i>
                Back to Login
            </a>
            <div class="header-content">
                <i class="fas fa-key"></i>
                <h1>Reset Password</h1>
                <p>We'll help you get back into your account</p>
            </div>
        </div>

        <!-- Form Container -->
        <div class="form-container">
            <!-- Step Indicator -->
            <div class="step-indicator">
                <div class="step-item active" id="step1-indicator">
                    <div class="step-number">1</div>
                </div>
                <div class="step-line"></div>
                <div class="step-item" id="step2-indicator">
                    <div class="step-number">2</div>
                </div>
                <div class="step-line"></div>
                <div class="step-item" id="step3-indicator">
                    <div class="step-number">3</div>
                </div>
            </div>

            <!-- Messages -->
            <div class="error-message" id="errorMessage"></div>
            <div class="success-message" id="successMessage"></div>
            <div class="info-message" id="infoMessage"></div>

            <!-- Step 1: Email Input -->
            <div class="step active" id="step1">
                <form id="emailForm">
                    <div class="form-group">
                        <label for="email">Email Address</label>
                        <input type="email" id="email" name="email" class="form-input" 
                               placeholder="Enter your registered email address" required>
                    </div>
                    <button type="submit" class="submit-btn" id="emailSubmitBtn">
                        <div class="spinner"></div>
                        <span>Send Reset Code</span>
                    </button>
                </form>
            </div>

            <!-- Step 2: Verification Code -->
            <div class="step" id="step2">
                <form id="codeForm">
                    <div class="form-group">
                        <label for="resetCode">Verification Code</label>
                        <input type="text" id="resetCode" name="resetCode" class="form-input" 
                               placeholder="Enter 6-digit code" maxlength="6" required>
                        <small style="color: #6b7280; font-size: 12px;">
                            Check your email for the 6-digit verification code
                        </small>
                    </div>
                    <button type="submit" class="submit-btn" id="codeSubmitBtn">
                        <div class="spinner"></div>
                        <span>Verify Code</span>
                    </button>
                    <div class="resend-code">
                        <span class="countdown" id="countdown"></span>
                        <a href="#" class="resend-link disabled" id="resendLink">Resend Code</a>
                    </div>
                </form>
            </div>

            <!-- Step 3: New Password -->
            <div class="step" id="step3">
                <form id="passwordForm">
                    <div class="form-group">
                        <label for="newPassword">New Password</label>
                        <input type="password" id="newPassword" name="newPassword" class="form-input" required>
                        <div class="password-strength">
                            <div class="password-strength-fill" id="passwordStrength"></div>
                        </div>
                        <div class="password-requirements">
                            <div class="requirement" id="lengthReq">
                                <i class="fas fa-times"></i> At least 8 characters
                            </div>
                            <div class="requirement" id="uppercaseReq">
                                <i class="fas fa-times"></i> One uppercase letter
                            </div>
                            <div class="requirement" id="numberReq">
                                <i class="fas fa-times"></i> One number
                            </div>
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="confirmPassword">Confirm New Password</label>
                        <input type="password" id="confirmPassword" name="confirmPassword" class="form-input" required>
                    </div>
                    <button type="submit" class="submit-btn" id="passwordSubmitBtn">
                        <div class="spinner"></div>
                        <span>Reset Password</span>
                    </button>
                </form>
            </div>

            <div class="back-to-login">
                <a href="login.jsp">
                    <i class="fas fa-arrow-left"></i>
                    Back to Login
                </a>
            </div>
        </div>
    </div>

    <script>
        let currentStep = 1;
        let userEmail = '';
        let resetToken = '';
        let resendCountdown = 0;

        // Step navigation
        function showStep(stepNumber) {
            document.querySelectorAll('.step').forEach(step => step.classList.remove('active'));
            document.getElementById('step' + stepNumber).classList.add('active');
            
            // Update step indicators
            for (let i = 1; i <= 3; i++) {
                const indicator = document.getElementById('step' + i + '-indicator');
                indicator.classList.remove('active', 'completed');
                if (i < stepNumber) {
                    indicator.classList.add('completed');
                } else if (i === stepNumber) {
                    indicator.classList.add('active');
                }
            }
            
            currentStep = stepNumber;
        }

        // Message functions
        function showMessage(type, message) {
            hideAllMessages();
            const messageEl = document.getElementById(type + 'Message');
            messageEl.textContent = message;
            messageEl.style.display = 'block';
            messageEl.scrollIntoView({ behavior: 'smooth' });
        }

        function hideAllMessages() {
            document.querySelectorAll('.error-message, .success-message, .info-message').forEach(msg => {
                msg.style.display = 'none';
            });
        }

        // Step 1: Email Form
        document.getElementById('emailForm').addEventListener('submit', async function(e) {
            e.preventDefault();
            
            const email = document.getElementById('email').value.trim();
            const submitBtn = document.getElementById('emailSubmitBtn');
            
            if (!email) {
                showMessage('error', 'Please enter your email address');
                return;
            }

            submitBtn.classList.add('loading');
            submitBtn.disabled = true;

            try {
                const response = await fetch('ForgotPasswordServlet', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/x-www-form-urlencoded',
                    },
                    body: 'action=sendCode&email=' + encodeURIComponent(email)
                });

                const result = await response.json();

                if (result.success) {
                    userEmail = email;
                    showMessage('success', 'Verification code sent to your email');
                    showStep(2);
                    startResendCountdown();
                } else {
                    showMessage('error', result.message || 'Failed to send verification code');
                }
            } catch (error) {
                showMessage('error', 'Network error. Please try again.');
            } finally {
                submitBtn.classList.remove('loading');
                submitBtn.disabled = false;
            }
        });

        // Step 2: Code Form
        document.getElementById('codeForm').addEventListener('submit', async function(e) {
            e.preventDefault();
            
            const code = document.getElementById('resetCode').value.trim();
            const submitBtn = document.getElementById('codeSubmitBtn');
            
            if (!code || code.length !== 6) {
                showMessage('error', 'Please enter the 6-digit verification code');
                return;
            }

            submitBtn.classList.add('loading');
            submitBtn.disabled = true;

            try {
                const response = await fetch('ForgotPasswordServlet', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/x-www-form-urlencoded',
                    },
                    body: 'action=verifyCode&email=' + encodeURIComponent(userEmail) + '&code=' + encodeURIComponent(code)
                });

                const result = await response.json();

                if (result.success) {
                    resetToken = result.token;
                    showMessage('success', 'Code verified successfully');
                    showStep(3);
                } else {
                    showMessage('error', result.message || 'Invalid verification code');
                }
            } catch (error) {
                showMessage('error', 'Network error. Please try again.');
            } finally {
                submitBtn.classList.remove('loading');
                submitBtn.disabled = false;
            }
        });

        // Step 3: Password Form
        document.getElementById('passwordForm').addEventListener('submit', async function(e) {
            e.preventDefault();
            
            const newPassword = document.getElementById('newPassword').value;
            const confirmPassword = document.getElementById('confirmPassword').value;
            const submitBtn = document.getElementById('passwordSubmitBtn');
            
            if (!validatePassword(newPassword)) {
                showMessage('error', 'Password does not meet requirements');
                return;
            }

            if (newPassword !== confirmPassword) {
                showMessage('error', 'Passwords do not match');
                return;
            }

            submitBtn.classList.add('loading');
            submitBtn.disabled = true;

            try {
                const response = await fetch('ForgotPasswordServlet', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/x-www-form-urlencoded',
                    },
                    body: 'action=resetPassword&token=' + encodeURIComponent(resetToken) + 
                          '&password=' + encodeURIComponent(newPassword)
                });

                const result = await response.json();

                if (result.success) {
                    showMessage('success', 'Password reset successfully! Redirecting to login...');
                    setTimeout(() => {
                        window.location.href = 'login.jsp?reset=success';
                    }, 2000);
                } else {
                    showMessage('error', result.message || 'Failed to reset password');
                }
            } catch (error) {
                showMessage('error', 'Network error. Please try again.');
            } finally {
                submitBtn.classList.remove('loading');
                submitBtn.disabled = false;
            }
        });

        // Password strength validation
        document.getElementById('newPassword').addEventListener('input', function() {
            const password = this.value;
            checkPasswordStrength(password);
        });

        function checkPasswordStrength(password) {
            const strengthIndicator = document.getElementById('passwordStrength');
            const lengthReq = document.getElementById('lengthReq');
            const uppercaseReq = document.getElementById('uppercaseReq');
            const numberReq = document.getElementById('numberReq');
            
            let score = 0;
            
            // Check length
            if (password.length >= 8) {
                lengthReq.classList.add('met');
                lengthReq.querySelector('i').className = 'fas fa-check';
                score++;
            } else {
                lengthReq.classList.remove('met');
                lengthReq.querySelector('i').className = 'fas fa-times';
            }
            
            // Check uppercase
            if (/[A-Z]/.test(password)) {
                uppercaseReq.classList.add('met');
                uppercaseReq.querySelector('i').className = 'fas fa-check';
                score++;
            } else {
                uppercaseReq.classList.remove('met');
                uppercaseReq.querySelector('i').className = 'fas fa-times';
            }
            
            // Check number
            if (/[0-9]/.test(password)) {
                numberReq.classList.add('met');
                numberReq.querySelector('i').className = 'fas fa-check';
                score++;
            } else {
                numberReq.classList.remove('met');
                numberReq.querySelector('i').className = 'fas fa-times';
            }
            
            // Update strength indicator
            strengthIndicator.className = 'password-strength-fill';
            if (score === 1) {
                strengthIndicator.classList.add('strength-weak');
            } else if (score === 2) {
                strengthIndicator.classList.add('strength-fair');
            } else if (score === 3) {
                strengthIndicator.classList.add('strength-strong');
            }
        }

        function validatePassword(password) {
            return password.length >= 8 && /[A-Z]/.test(password) && /[0-9]/.test(password);
        }

        // Resend code functionality
        function startResendCountdown() {
            resendCountdown = 60;
            const countdownEl = document.getElementById('countdown');
            const resendLink = document.getElementById('resendLink');
            
            resendLink.classList.add('disabled');
            
            const timer = setInterval(() => {
                countdownEl.textContent = `Resend code in ${resendCountdown}s`;
                resendCountdown--;
                
                if (resendCountdown < 0) {
                    clearInterval(timer);
                    countdownEl.textContent = '';
                    resendLink.classList.remove('disabled');
                }
            }, 1000);
        }

        document.getElementById('resendLink').addEventListener('click', async function(e) {
            e.preventDefault();
            
            if (this.classList.contains('disabled')) return;
            
            try {
                const response = await fetch('ForgotPasswordServlet', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/x-www-form-urlencoded',
                    },
                    body: 'action=sendCode&email=' + encodeURIComponent(userEmail)
                });

                const result = await response.json();

                if (result.success) {
                    showMessage('success', 'New verification code sent');
                    startResendCountdown();
                } else {
                    showMessage('error', result.message || 'Failed to resend code');
                }
            } catch (error) {
                showMessage('error', 'Network error. Please try again.');
            }
        });

        // Auto-format verification code
        document.getElementById('resetCode').addEventListener('input', function(e) {
            this.value = this.value.replace(/\D/g, '').substring(0, 6);
        });
    </script>
</body>
</html>