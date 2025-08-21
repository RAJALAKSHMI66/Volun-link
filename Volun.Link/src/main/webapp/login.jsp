<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - NGO Connect</title>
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

        .login-container {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.1);
            overflow: hidden;
            width: 100%;
            max-width: 900px;
            display: grid;
            grid-template-columns: 1fr 1fr;
            min-height: 600px;
            animation: slideUp 0.8s ease;
        }

        .login-form-section {
            padding: 60px 40px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .login-visual-section {
            background: linear-gradient(135deg, #2c5aa0 0%, #1e3a8a 100%);
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            color: white;
            text-align: center;
            padding: 40px;
            position: relative;
            overflow: hidden;
        }

        .login-visual-section::before {
            content: '';
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><circle cx="50" cy="50" r="30" fill="none" stroke="white" stroke-width="0.5" opacity="0.1"/><circle cx="20" cy="20" r="15" fill="none" stroke="white" stroke-width="0.3" opacity="0.1"/><circle cx="80" cy="80" r="20" fill="none" stroke="white" stroke-width="0.4" opacity="0.1"/></svg>');
            animation: rotate 20s linear infinite;
        }

        .brand-logo {
            position: relative;
            z-index: 2;
            margin-bottom: 30px;
        }

        .brand-logo i {
            font-size: 4rem;
            color: #fbbf24;
            margin-bottom: 20px;
            display: block;
        }

        .brand-logo h2 {
            font-size: 2.5rem;
            margin-bottom: 10px;
            font-weight: 700;
        }

        .brand-tagline {
            font-size: 1.1rem;
            opacity: 0.9;
            line-height: 1.6;
            position: relative;
            z-index: 2;
        }

        .form-header {
            text-align: center;
            margin-bottom: 40px;
        }

        .form-header h1 {
            color: #1e3a8a;
            font-size: 2.2rem;
            margin-bottom: 10px;
            font-weight: 600;
        }

        .form-header p {
            color: #6b7280;
            font-size: 1rem;
        }

        .user-type-selector {
            display: flex;
            background: #f1f5f9;
            border-radius: 12px;
            padding: 6px;
            margin-bottom: 30px;
            position: relative;
        }

        .user-type-option {
            flex: 1;
            text-align: center;
            padding: 12px 20px;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
            font-weight: 500;
            color: #64748b;
            position: relative;
            z-index: 2;
        }

        .user-type-option.active {
            color: white;
            background: #2c5aa0;
            box-shadow: 0 4px 12px rgba(44, 90, 160, 0.3);
        }

        .form-group {
            margin-bottom: 25px;
            position: relative;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #374151;
            font-weight: 500;
        }

        .form-input {
            width: 100%;
            padding: 15px 50px 15px 20px;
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

        .input-icon {
            position: absolute;
            right: 20px;
            top: 50%;
            transform: translateY(-50%);
            color: #9ca3af;
            font-size: 18px;
        }

        .password-toggle {
            cursor: pointer;
            transition: color 0.3s ease;
        }

        .password-toggle:hover {
            color: #2c5aa0;
        }

        .form-options {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            flex-wrap: wrap;
            gap: 10px;
        }

        .remember-me {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .remember-me input[type="checkbox"] {
            width: 18px;
            height: 18px;
            accent-color: #2c5aa0;
        }

        .remember-me label {
            color: #6b7280;
            font-size: 14px;
            margin: 0;
        }

        .forgot-password {
            color: #2c5aa0;
            text-decoration: none;
            font-size: 14px;
            font-weight: 500;
            transition: color 0.3s ease;
        }

        .forgot-password:hover {
            color: #1e3a8a;
        }

        .login-btn {
            width: 100%;
            background: linear-gradient(135deg, #2c5aa0 0%, #1e3a8a 100%);
            color: white;
            border: none;
            padding: 16px;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .login-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(44, 90, 160, 0.3);
        }

        .login-btn:active {
            transform: translateY(0);
        }

        .login-btn:disabled {
            opacity: 0.6;
            cursor: not-allowed;
            transform: none;
        }

        .login-btn .spinner {
            display: none;
            width: 20px;
            height: 20px;
            border: 2px solid transparent;
            border-top: 2px solid white;
            border-radius: 50%;
            animation: spin 1s linear infinite;
            margin-right: 10px;
        }

        .login-btn.loading .spinner {
            display: inline-block;
        }

        .divider {
            text-align: center;
            margin: 30px 0;
            position: relative;
            color: #9ca3af;
        }

        .divider::before {
            content: '';
            position: absolute;
            top: 50%;
            left: 0;
            right: 0;
            height: 1px;
            background: #e5e7eb;
        }

        .divider span {
            background: white;
            padding: 0 20px;
        }

        .social-login {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
            margin-bottom: 30px;
        }

        .social-btn {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            padding: 12px;
            border: 2px solid #e5e7eb;
            border-radius: 12px;
            background: white;
            color: #374151;
            text-decoration: none;
            font-weight: 500;
            transition: all 0.3s ease;
        }

        .social-btn:hover {
            border-color: #d1d5db;
            background: #f9fafb;
            transform: translateY(-1px);
        }

        .social-btn i {
            font-size: 18px;
        }

        .google-btn i {
            color: #ea4335;
        }

        .linkedin-btn i {
            color: #0077b5;
        }

        .signup-link {
            text-align: center;
            color: #6b7280;
        }

        .signup-link a {
            color: #2c5aa0;
            text-decoration: none;
            font-weight: 600;
            transition: color 0.3s ease;
        }

        .signup-link a:hover {
            color: #1e3a8a;
        }

        .back-home {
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

        .back-home:hover {
            color: #fbbf24;
            transform: translateX(-5px);
        }

        .error-message {
            background: #fee2e2;
            color: #dc2626;
            padding: 12px 16px;
            border-radius: 8px;
            margin-bottom: 20px;
            border-left: 4px solid #dc2626;
            display: none;
        }

        .success-message {
            background: #dcfce7;
            color: #16a34a;
            padding: 12px 16px;
            border-radius: 8px;
            margin-bottom: 20px;
            border-left: 4px solid #16a34a;
            display: none;
        }

        /* JSP Server Messages */
        .server-message {
            display: block !important;
        }

        /* Animations */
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

        @keyframes rotate {
            from {
                transform: rotate(0deg);
            }
            to {
                transform: rotate(360deg);
            }
        }

        @keyframes spin {
            0% {
                transform: rotate(0deg);
            }
            100% {
                transform: rotate(360deg);
            }
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .login-container {
                grid-template-columns: 1fr;
                max-width: 400px;
            }

            .login-visual-section {
                order: -1;
                min-height: 200px;
                padding: 30px 20px;
            }

            .brand-logo h2 {
                font-size: 2rem;
            }

            .brand-logo i {
                font-size: 3rem;
            }

            .login-form-section {
                padding: 40px 30px;
            }

            .form-header h1 {
                font-size: 1.8rem;
            }

            .social-login {
                grid-template-columns: 1fr;
            }

            .form-options {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }
        }

        @media (max-width: 480px) {
            body {
                padding: 10px;
            }

            .login-form-section {
                padding: 30px 20px;
            }

            .back-home {
                position: relative;
                top: 0;
                left: 0;
                color: #2c5aa0;
                margin-bottom: 20px;
                justify-content: center;
            }
        }
    </style>
</head>
<body>
    <div class="login-container">
        <!-- Visual Section -->
        <div class="login-visual-section">
            <a href="index.jsp" class="back-home">
                <i class="fas fa-arrow-left"></i>
                Back to Home
            </a>
            <div class="brand-logo">
                <i class="fas fa-hands-helping"></i>
                <h2>NGO Connect</h2>
            </div>
            <p class="brand-tagline">
                Join our community of change-makers and start making a difference today. 
                Connect with meaningful opportunities that match your passion.
            </p>
        </div>

        <!-- Form Section -->
        <div class="login-form-section">
            <div class="form-header">
                <h1>Welcome Back!</h1>
                <p>Sign in to continue your journey of making a difference</p>
            </div>

            <!-- User Type Selector -->
            <div class="user-type-selector">
                <div class="user-type-option active" data-type="volunteer">
                    <i class="fas fa-user"></i> Volunteer
                </div>
                <div class="user-type-option" data-type="ngo">
                    <i class="fas fa-building"></i> NGO
                </div>
            </div>

            <!-- Server Messages -->
            <% if ("success".equals(request.getParameter("logout"))) { %>
                <div class="success-message server-message">
                    <i class="fas fa-check-circle"></i> You have been successfully logged out.
                </div>
            <% } %>

            <% if (request.getAttribute("errorMessage") != null) { %>
                <div class="error-message server-message">
                    <i class="fas fa-exclamation-triangle"></i> <%= request.getAttribute("errorMessage") %>
                </div>
            <% } %>

            <!-- Client-side Messages -->
            <div class="error-message" id="errorMessage"></div>
            <div class="success-message" id="successMessage"></div>

            <!-- Login Form -->
            <form id="loginForm" action="VolunteerLoginServlet" method="post">
                <input type="hidden" id="userType" name="userType" value="volunteer">
                
                <div class="form-group">
                    <label for="email">Email Address</label>
                    <input type="email" id="email" name="email" class="form-input" required 
                           value="<%= request.getParameter("email") != null ? request.getParameter("email") : "" %>">
                    <i class="fas fa-envelope input-icon"></i>
                </div>

                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" class="form-input" required>
                    <i class="fas fa-eye password-toggle input-icon" id="passwordToggle"></i>
                </div>

                <div class="form-options">
                    <div class="remember-me">
                        <input type="checkbox" id="rememberMe" name="rememberMe">
                        <label for="rememberMe">Remember me</label>
                    </div>
                    <a href="forgot-password.jsp" class="forgot-password">Forgot Password?</a>
                </div>

                <button type="submit" class="login-btn" id="loginBtn">
                    <div class="spinner"></div>
                    <span>Sign In</span>
                </button>
            </form>

            <div class="divider">
                <span>Or continue with</span>
            </div>

            <div class="social-login">
                <a href="#" class="social-btn google-btn">
                    <i class="fab fa-google"></i>
                    <span>Google</span>
                </a>
                <a href="#" class="social-btn linkedin-btn">
                    <i class="fab fa-linkedin-in"></i>
                    <span>LinkedIn</span>
                </a>
            </div>

            <div class="signup-link">
                Don't have an account? <a href="register.jsp">Sign up here</a>
            </div>
        </div>
    </div>

    <script>
        // User type selector functionality
        document.querySelectorAll('.user-type-option').forEach(option => {
            option.addEventListener('click', function() {
                // Remove active class from all options
                document.querySelectorAll('.user-type-option').forEach(opt => 
                    opt.classList.remove('active'));
                
                // Add active class to clicked option
                this.classList.add('active');
                
                // Update hidden input value
                document.getElementById('userType').value = this.dataset.type;
                
                // Update form action based on user type
                const form = document.getElementById('loginForm');
                if (this.dataset.type === 'ngo') {
                    form.action = 'NGOLoginServlet';
                } else {
                    form.action = 'VolunteerLoginServlet';
                }
            });
        });

        // Password toggle functionality
        document.getElementById('passwordToggle').addEventListener('click', function() {
            const passwordInput = document.getElementById('password');
            const type = passwordInput.getAttribute('type') === 'password' ? 'text' : 'password';
            passwordInput.setAttribute('type', type);
            
            // Toggle eye icon
            this.classList.toggle('fa-eye');
            this.classList.toggle('fa-eye-slash');
        });

        // Form submission with loading state
        document.getElementById('loginForm').addEventListener('submit', function(e) {
            const loginBtn = document.getElementById('loginBtn');
            const email = document.getElementById('email').value;
            const password = document.getElementById('password').value;
            
            // Show loading state
            loginBtn.classList.add('loading');
            loginBtn.querySelector('span').textContent = 'Signing In...';
            loginBtn.disabled = true;
            
            // Hide any previous client-side messages
            hideMessages();
            
            // Basic client-side validation
            if (!email || !password) {
                showError('Please fill in all required fields.');
                resetButton();
                e.preventDefault();
                return;
            }
            
            if (!isValidEmail(email)) {
                showError('Please enter a valid email address.');
                resetButton();
                e.preventDefault();
                return;
            }
            
            // Form will submit normally to server
        });
        
        function resetButton() {
            const loginBtn = document.getElementById('loginBtn');
            loginBtn.classList.remove('loading');
            loginBtn.querySelector('span').textContent = 'Sign In';
            loginBtn.disabled = false;
        }
        
        function showError(message) {
            const errorDiv = document.getElementById('errorMessage');
            errorDiv.textContent = message;
            errorDiv.style.display = 'block';
            setTimeout(() => {
                errorDiv.style.display = 'none';
            }, 5000);
        }
        
        function showSuccess(message) {
            const successDiv = document.getElementById('successMessage');
            successDiv.textContent = message;
            successDiv.style.display = 'block';
        }
        
        function hideMessages() {
            document.getElementById('errorMessage').style.display = 'none';
            document.getElementById('successMessage').style.display = 'none';
        }
        
        function isValidEmail(email) {
            const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            return emailRegex.test(email);
        }

        // Social login handlers
        document.querySelector('.google-btn').addEventListener('click', function(e) {
            e.preventDefault();
            // Implement Google OAuth integration
            showError('Google login integration coming soon!');
        });

        document.querySelector('.linkedin-btn').addEventListener('click', function(e) {
            e.preventDefault();
            // Implement LinkedIn OAuth integration
            showError('LinkedIn login integration coming soon!');
        });

        // Auto-hide server messages after delay
        document.addEventListener('DOMContentLoaded', function() {
            // Auto-focus on email input
            document.getElementById('email').focus();
            
            // Auto-hide success message after 5 seconds
            const successMessage = document.querySelector('.success-message.server-message');
            if (successMessage) {
                setTimeout(() => {
                    successMessage.style.display = 'none';
                }, 5000);
            }

            // Auto-hide error message after 10 seconds
            const errorMessage = document.querySelector('.error-message.server-message');
            if (errorMessage) {
                setTimeout(() => {
                    errorMessage.style.display = 'none';
                }, 10000);
            }
        });
    </script>
</body>
</html>