<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - NGO Connect</title>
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
            padding: 20px 0;
        }

        .register-container {
            max-width: 1000px;
            margin: 0 auto;
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.1);
            overflow: hidden;
            animation: slideUp 0.8s ease;
        }

        .register-header {
            background: linear-gradient(135deg, #2c5aa0 0%, #1e3a8a 100%);
            color: white;
            padding: 40px;
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .register-header::before {
            content: '';
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><circle cx="50" cy="50" r="30" fill="none" stroke="white" stroke-width="0.5" opacity="0.1"/><circle cx="20" cy="20" r="15" fill="none" stroke="white" stroke-width="0.3" opacity="0.1"/></svg>');
            animation: rotate 20s linear infinite;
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

        .header-content {
            position: relative;
            z-index: 2;
        }

        .header-content i {
            font-size: 3rem;
            color: #fbbf24;
            margin-bottom: 20px;
        }

        .header-content h1 {
            font-size: 2.5rem;
            margin-bottom: 10px;
            font-weight: 700;
        }

        .header-content p {
            font-size: 1.1rem;
            opacity: 0.9;
        }

        .register-body {
            padding: 40px;
        }

        .user-type-selector {
            display: flex;
            background: #f1f5f9;
            border-radius: 15px;
            padding: 8px;
            margin-bottom: 40px;
            position: relative;
        }

        .user-type-option {
            flex: 1;
            text-align: center;
            padding: 20px;
            border-radius: 10px;
            cursor: pointer;
            transition: all 0.3s ease;
            font-weight: 600;
            color: #64748b;
            position: relative;
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 8px;
        }

        .user-type-option i {
            font-size: 2rem;
        }

        .user-type-option.active {
            color: white;
            background: linear-gradient(135deg, #2c5aa0 0%, #1e3a8a 100%);
            box-shadow: 0 8px 25px rgba(44, 90, 160, 0.3);
            transform: translateY(-2px);
        }

        .user-type-option .description {
            font-size: 0.85rem;
            opacity: 0.8;
            font-weight: 400;
        }

        .form-container {
            display: none;
        }

        .form-container.active {
            display: block;
            animation: fadeIn 0.5s ease;
        }

        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 25px;
            margin-bottom: 25px;
        }

        .form-group {
            margin-bottom: 25px;
            position: relative;
        }

        .form-group.full-width {
            grid-column: 1 / -1;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #374151;
            font-weight: 600;
            font-size: 14px;
        }

        .required {
            color: #dc2626;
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

        .form-select {
            width: 100%;
            padding: 15px 20px;
            border: 2px solid #e5e7eb;
            border-radius: 12px;
            font-size: 16px;
            background: #fafafa;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .form-select:focus {
            outline: none;
            border-color: #2c5aa0;
            background: white;
            box-shadow: 0 0 0 3px rgba(44, 90, 160, 0.1);
        }

        .form-textarea {
            width: 100%;
            padding: 15px 20px;
            border: 2px solid #e5e7eb;
            border-radius: 12px;
            font-size: 16px;
            background: #fafafa;
            resize: vertical;
            min-height: 120px;
            font-family: inherit;
            transition: all 0.3s ease;
        }

        .form-textarea:focus {
            outline: none;
            border-color: #2c5aa0;
            background: white;
            box-shadow: 0 0 0 3px rgba(44, 90, 160, 0.1);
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

        .skills-container {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            margin-top: 10px;
        }

        .skill-tag {
            background: #e5e7eb;
            color: #374151;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 14px;
            cursor: pointer;
            transition: all 0.3s ease;
            user-select: none;
        }

        .skill-tag.selected {
            background: #2c5aa0;
            color: white;
        }

        .skill-tag:hover {
            background: #d1d5db;
        }

        .skill-tag.selected:hover {
            background: #1e3a8a;
        }

        .terms-checkbox {
            display: flex;
            align-items: flex-start;
            gap: 12px;
            margin: 30px 0;
        }

        .terms-checkbox input[type="checkbox"] {
            width: 20px;
            height: 20px;
            accent-color: #2c5aa0;
            margin-top: 2px;
        }

        .terms-checkbox label {
            color: #6b7280;
            font-size: 14px;
            line-height: 1.5;
            margin: 0;
        }

        .terms-checkbox a {
            color: #2c5aa0;
            text-decoration: none;
            font-weight: 500;
        }

        .terms-checkbox a:hover {
            text-decoration: underline;
        }

        .register-btn {
            width: 100%;
            background: linear-gradient(135deg, #2c5aa0 0%, #1e3a8a 100%);
            color: white;
            border: none;
            padding: 18px;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .register-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(44, 90, 160, 0.3);
        }

        .register-btn:disabled {
            opacity: 0.6;
            cursor: not-allowed;
            transform: none;
        }

        .register-btn .spinner {
            display: none;
            width: 20px;
            height: 20px;
            border: 2px solid transparent;
            border-top: 2px solid white;
            border-radius: 50%;
            animation: spin 1s linear infinite;
            margin-right: 10px;
        }

        .register-btn.loading .spinner {
            display: inline-block;
        }

        .login-link {
            text-align: center;
            margin-top: 30px;
            color: #6b7280;
        }

        .login-link a {
            color: #2c5aa0;
            text-decoration: none;
            font-weight: 600;
            transition: color 0.3s ease;
        }

        .login-link a:hover {
            color: #1e3a8a;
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

        .field-error {
            color: #dc2626;
            font-size: 12px;
            margin-top: 5px;
            display: none;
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

        /* Responsive Design */
        @media (max-width: 768px) {
            .register-container {
                margin: 0 10px;
            }

            .register-header {
                padding: 30px 20px;
            }

            .header-content h1 {
                font-size: 2rem;
            }

            .register-body {
                padding: 30px 20px;
            }

            .form-grid {
                grid-template-columns: 1fr;
                gap: 20px;
            }

            .user-type-selector {
                flex-direction: column;
                gap: 0;
            }

            .user-type-option {
                padding: 15px;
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

        @media (max-width: 480px) {
            .user-type-option {
                flex-direction: row;
                justify-content: center;
                text-align: left;
            }

            .user-type-option i {
                font-size: 1.5rem;
            }

            .skills-container {
                justify-content: center;
            }
        }
    </style>
</head>
<body>
    <div class="register-container">
        <!-- Header -->
        <div class="register-header">
            <a href="index.jsp" class="back-home">
                <i class="fas fa-arrow-left"></i>
                Back to Home
            </a>
            <div class="header-content">
                <i class="fas fa-user-plus"></i>
                <h1>Join NGO Connect</h1>
                <p>Start your journey of making a meaningful difference in the world</p>
            </div>
        </div>

        <!-- Body -->
        <div class="register-body">
            <!-- User Type Selector -->
            <div class="user-type-selector">
                <div class="user-type-option active" data-type="volunteer">
                    <i class="fas fa-user"></i>
                    <span>Volunteer</span>
                    <div class="description">Join as an individual volunteer</div>
                </div>
                <div class="user-type-option" data-type="ngo">
                    <i class="fas fa-building"></i>
                    <span>NGO</span>
                    <div class="description">Register your organization</div>
                </div>
            </div>

            <!-- Error/Success Messages -->
            <div class="error-message" id="errorMessage"></div>
            <div class="success-message" id="successMessage"></div>

            <!-- Volunteer Registration Form -->
            <div class="form-container active" id="volunteerForm">
                <form id="volunteerRegForm" action="VolunteerRegisterServlet" method="post">
                    <input type="hidden" name="userType" value="volunteer">
                    
                    <div class="form-grid">
                        <div class="form-group">
                            <label for="vol_firstName">First Name <span class="required">*</span></label>
                            <input type="text" id="vol_firstName" name="firstName" class="form-input" required>
                            <div class="field-error" id="vol_firstName_error"></div>
                        </div>
                        <div class="form-group">
                            <label for="vol_lastName">Last Name <span class="required">*</span></label>
                            <input type="text" id="vol_lastName" name="lastName" class="form-input" required>
                            <div class="field-error" id="vol_lastName_error"></div>
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="vol_email">Email Address <span class="required">*</span></label>
                        <input type="email" id="vol_email" name="email" class="form-input" required>
                        <div class="field-error" id="vol_email_error"></div>
                    </div>

                    <div class="form-grid">
                        <div class="form-group">
                            <label for="vol_phone">Phone Number <span class="required">*</span></label>
                            <input type="tel" id="vol_phone" name="phone" class="form-input" required>
                            <div class="field-error" id="vol_phone_error"></div>
                        </div>
                        <div class="form-group">
                            <label for="vol_age">Age</label>
                            <input type="number" id="vol_age" name="age" class="form-input" min="16" max="100">
                        </div>
                    </div>

                    <div class="form-grid">
                        <div class="form-group">
                            <label for="vol_city">City <span class="required">*</span></label>
                            <input type="text" id="vol_city" name="city" class="form-input" required>
                        </div>
                        <div class="form-group">
                            <label for="vol_state">State <span class="required">*</span></label>
                            <input type="text" id="vol_state" name="state" class="form-input" required>
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="vol_interests">Areas of Interest</label>
                        <select id="vol_interests" name="interests" class="form-select">
                            <option value="">Select your primary interest</option>
                            <option value="education">Education</option>
                            <option value="healthcare">Healthcare</option>
                            <option value="environment">Environment</option>
                            <option value="poverty">Poverty Alleviation</option>
                            <option value="elderly">Elderly Care</option>
                            <option value="children">Child Welfare</option>
                            <option value="disaster">Disaster Relief</option>
                            <option value="animals">Animal Welfare</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label>Skills (Select all that apply)</label>
                        <div class="skills-container">
                            <div class="skill-tag" data-skill="teaching">Teaching</div>
                            <div class="skill-tag" data-skill="medical">Medical</div>
                            <div class="skill-tag" data-skill="technology">Technology</div>
                            <div class="skill-tag" data-skill="marketing">Marketing</div>
                            <div class="skill-tag" data-skill="fundraising">Fundraising</div>
                            <div class="skill-tag" data-skill="event-planning">Event Planning</div>
                            <div class="skill-tag" data-skill="communication">Communication</div>
                            <div class="skill-tag" data-skill="leadership">Leadership</div>
                            <div class="skill-tag" data-skill="art">Art & Design</div>
                            <div class="skill-tag" data-skill="sports">Sports</div>
                        </div>
                        <input type="hidden" id="vol_skills" name="skills">
                    </div>

                    <div class="form-group">
                        <label for="vol_availability">Availability</label>
                        <select id="vol_availability" name="availability" class="form-select">
                            <option value="">Select your availability</option>
                            <option value="weekends">Weekends only</option>
                            <option value="weekdays">Weekdays only</option>
                            <option value="flexible">Flexible</option>
                            <option value="full-time">Full-time volunteer</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label for="vol_password">Password <span class="required">*</span></label>
                        <input type="password" id="vol_password" name="password" class="form-input" required>
                        <div class="password-strength">
                            <div class="password-strength-fill" id="vol_password_strength"></div>
                        </div>
                        <div class="password-requirements">
                            <div class="requirement" id="vol_length">
                                <i class="fas fa-times"></i> At least 8 characters
                            </div>
                            <div class="requirement" id="vol_uppercase">
                                <i class="fas fa-times"></i> One uppercase letter
                            </div>
                            <div class="requirement" id="vol_number">
                                <i class="fas fa-times"></i> One number
                            </div>
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="vol_confirmPassword">Confirm Password <span class="required">*</span></label>
                        <input type="password" id="vol_confirmPassword" name="confirmPassword" class="form-input" required>
                        <div class="field-error" id="vol_confirmPassword_error"></div>
                    </div>

                    <div class="terms-checkbox">
                        <input type="checkbox" id="vol_terms" name="terms" required>
                        <label for="vol_terms">
                            I agree to the <a href="terms.jsp" target="_blank">Terms of Service</a> 
                            and <a href="privacy.jsp" target="_blank">Privacy Policy</a>
                        </label>
                    </div>

                    <button type="submit" class="register-btn" id="vol_registerBtn">
                        <div class="spinner"></div>
                        <span>Create Volunteer Account</span>
                    </button>
                </form>
            </div>

            <!-- NGO Registration Form -->
            <div class="form-container" id="ngoForm">
                <form id="ngoRegForm" action="NGORegisterServlet" method="post">
                    <input type="hidden" name="userType" value="ngo">
                    
                    <div class="form-group">
                        <label for="ngo_name">Organization Name <span class="required">*</span></label>
                        <input type="text" id="ngo_name" name="organizationName" class="form-input" required>
                        <div class="field-error" id="ngo_name_error"></div>
                    </div>

                    <div class="form-grid">
                        <div class="form-group">
                            <label for="ngo_email">Official Email <span class="required">*</span></label>
                            <input type="email" id="ngo_email" name="email" class="form-input" required>
                            <div class="field-error" id="ngo_email_error"></div>
                        </div>
                        <div class="form-group">
                            <label for="ngo_phone">Contact Number <span class="required">*</span></label>
                            <input type="tel" id="ngo_phone" name="phone" class="form-input" required>
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="ngo_website">Website URL</label>
                        <input type="url" id="ngo_website" name="website" class="form-input" placeholder="https://www.yourorganization.org">
                    </div>

                    <div class="form-grid">
                        <div class="form-group">
                            <label for="ngo_registration">Registration Number</label>
                            <input type="text" id="ngo_registration" name="registrationNumber" class="form-input">
                        </div>
                        <div class="form-group">
                            <label for="ngo_established">Year Established</label>
                            <input type="number" id="ngo_established" name="yearEstablished" class="form-input" min="1900" max="2024">
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="ngo_address">Address <span class="required">*</span></label>
                        <input type="text" id="ngo_address" name="address" class="form-input" required>
                    </div>

                    <div class="form-grid">
                        <div class="form-group">
                            <label for="ngo_city">City <span class="required">*</span></label>
                            <input type="text" id="ngo_city" name="city" class="form-input" required>
                        </div>
                        <div class="form-group">
                            <label for="ngo_state">State <span class="required">*</span></label>
                            <input type="text" id="ngo_state" name="state" class="form-input" required>
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="ngo_category">Primary Focus Area <span class="required">*</span></label>
                        <select id="ngo_category" name="category" class="form-select" required>
                            <option value="">Select primary focus area</option>
                            <option value="education">Education</option>
                            <option value="healthcare">Healthcare</option>
                            <option value="environment">Environment</option>
                            <option value="poverty">Poverty Alleviation</option>
                            <option value="elderly">Elderly Care</option>
                            <option value="children">Child Welfare</option>
                            <option value="disaster">Disaster Relief</option>
                            <option value="animals">Animal Welfare</option>
                            <option value="human-rights">Human Rights</option>
                            <option value="community">Community Development</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label for="ngo_description">Organization Description <span class="required">*</span></label>
                        <textarea id="ngo_description" name="description" class="form-textarea" 
                                  placeholder="Describe your organization's mission, vision, and activities..." required></textarea>
                    </div>

                    <div class="form-grid">
                        <div class="form-group">
                            <label for="ngo_contact_person">Contact Person <span class="required">*</span></label>
                            <input type="text" id="ngo_contact_person" name="contactPerson" class="form-input" required>
                        </div>
                        <div class="form-group">
                            <label for="ngo_designation">Designation <span class="required">*</span></label>
                            <input type="text" id="ngo_designation" name="designation" class="form-input" required>
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="ngo_password">Password <span class="required">*</span></label>
                        <input type="password" id="ngo_password" name="password" class="form-input" required>
                        <div class="password-strength">
                            <div class="password-strength-fill" id="ngo_password_strength"></div>
                        </div>
                        <div class="password-requirements">
                            <div class="requirement" id="ngo_length">
                                <i class="fas fa-times"></i> At least 8 characters
                            </div>
                            <div class="requirement" id="ngo_uppercase">
                                <i class="fas fa-times"></i> One uppercase letter
                            </div>
                            <div class="requirement" id="ngo_number">
                                <i class="fas fa-times"></i> One number
                            </div>
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="ngo_confirmPassword">Confirm Password <span class="required">*</span></label>
                        <input type="password" id="ngo_confirmPassword" name="confirmPassword" class="form-input" required>
                        <div class="field-error" id="ngo_confirmPassword_error"></div>
                    </div>

                    <div class="terms-checkbox">
                        <input type="checkbox" id="ngo_terms" name="terms" required>
                        <label for="ngo_terms">
                            I agree to the <a href="terms.jsp" target="_blank">Terms of Service</a>, 
                            <a href="privacy.jsp" target="_blank">Privacy Policy</a>, and confirm that 
                            all information provided is accurate
                        </label>
                    </div>

                    <button type="submit" class="register-btn" id="ngo_registerBtn">
                        <div class="spinner"></div>
                        <span>Create NGO Account</span>
                    </button>
                </form>
            </div>

            <div class="login-link">
                Already have an account? <a href="login.jsp">Sign in here</a>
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
                
                // Hide all forms
                document.querySelectorAll('.form-container').forEach(form => 
                    form.classList.remove('active'));
                
                // Show selected form
                const formId = this.dataset.type + 'Form';
                document.getElementById(// User type selector functionality
        document.querySelectorAll('.user-type-option').forEach(option => {
            option.addEventListener('click', function() {
                // Remove active class from all options
                document.querySelectorAll('.user-type-option').forEach(opt => 
                    opt.classList.remove('active'));
                
                // Add active class to clicked option
                this.classList.add('active');
                
                // Hide all forms
                document.querySelectorAll('.form-container').forEach(form => 
                    form.classList.remove('active'));
                
                // Show selected form
                const formId = this.dataset.type + 'Form';
                document.getElementById(formId).classList.add('active');
            });
        });

        // Skills selection functionality
        document.querySelectorAll('.skill-tag').forEach(tag => {
            tag.addEventListener('click', function() {
                this.classList.toggle('selected');
                updateSkillsInput();
            });
        });

        function updateSkillsInput() {
            const selectedSkills = Array.from(document.querySelectorAll('.skill-tag.selected'))
                .map(tag => tag.dataset.skill);
            document.getElementById('vol_skills').value = selectedSkills.join(',');
        }

        // Password strength checker
        function checkPasswordStrength(password, prefix) {
            const strengthIndicator = document.getElementById(prefix + '_password_strength');
            const lengthReq = document.getElementById(prefix + '_length');
            const uppercaseReq = document.getElementById(prefix + '_uppercase');
            const numberReq = document.getElementById(prefix + '_number');
            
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
            
            return score === 3;
        }

        // Password validation
        document.getElementById('vol_password').addEventListener('input', function() {
            checkPasswordStrength(this.value, 'vol');
        });

        document.getElementById('ngo_password').addEventListener('input', function() {
            checkPasswordStrength(this.value, 'ngo');
        });

        // Confirm password validation
        function validatePasswordMatch(password, confirmPassword, errorElementId) {
            const errorElement = document.getElementById(errorElementId);
            const confirmInput = document.getElementById(confirmPassword);
            
            if (confirmInput.value && confirmInput.value !== document.getElementById(password).value) {
                errorElement.textContent = 'Passwords do not match';
                errorElement.style.display = 'block';
                confirmInput.classList.add('error');
                return false;
            } else {
                errorElement.style.display = 'none';
                confirmInput.classList.remove('error');
                if (confirmInput.value) {
                    confirmInput.classList.add('success');
                }
                return true;
            }
        }

        document.getElementById('vol_confirmPassword').addEventListener('input', function() {
            validatePasswordMatch('vol_password', 'vol_confirmPassword', 'vol_confirmPassword_error');
        });

        document.getElementById('ngo_confirmPassword').addEventListener('input', function() {
            validatePasswordMatch('ngo_password', 'ngo_confirmPassword', 'ngo_confirmPassword_error');
        });

        // Email validation
        function validateEmail(email) {
            const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            return emailRegex.test(email);
        }

        // Phone validation
        function validatePhone(phone) {
            const phoneRegex = /^[\+]?[1-9][\d]{0,15}$/;
            return phoneRegex.test(phone.replace(/[\s\-\(\)]/g, ''));
        }

        // Form validation
        function validateForm(formId) {
            const form = document.getElementById(formId);
            const inputs = form.querySelectorAll('input[required], select[required], textarea[required]');
            let isValid = true;

            inputs.forEach(input => {
                const errorElement = document.getElementById(input.id + '_error');
                
                if (!input.value.trim()) {
                    if (errorElement) {
                        errorElement.textContent = 'This field is required';
                        errorElement.style.display = 'block';
                    }
                    input.classList.add('error');
                    isValid = false;
                } else {
                    if (errorElement) {
                        errorElement.style.display = 'none';
                    }
                    input.classList.remove('error');
                    
                    // Additional validations
                    if (input.type === 'email' && !validateEmail(input.value)) {
                        if (errorElement) {
                            errorElement.textContent = 'Please enter a valid email address';
                            errorElement.style.display = 'block';
                        }
                        input.classList.add('error');
                        isValid = false;
                    } else if (input.type === 'tel' && !validatePhone(input.value)) {
                        if (errorElement) {
                            errorElement.textContent = 'Please enter a valid phone number';
                            errorElement.style.display = 'block';
                        }
                        input.classList.add('error');
                        isValid = false;
                    }
                }
            });

            return isValid;
        }

        // Form submission
        document.getElementById('volunteerRegForm').addEventListener('submit', function(e) {
            e.preventDefault();
            
            if (!validateForm('volunteerRegForm')) {
                showErrorMessage('Please correct the errors above');
                return;
            }

            const password = document.getElementById('vol_password').value;
            if (!checkPasswordStrength(password, 'vol')) {
                showErrorMessage('Password does not meet the requirements');
                return;
            }

            if (!validatePasswordMatch('vol_password', 'vol_confirmPassword', 'vol_confirmPassword_error')) {
                showErrorMessage('Passwords do not match');
                return;
            }

            if (!document.getElementById('vol_terms').checked) {
                showErrorMessage('Please accept the terms and conditions');
                return;
            }

            // Show loading state
            const submitBtn = document.getElementById('vol_registerBtn');
            submitBtn.classList.add('loading');
            submitBtn.disabled = true;

            // Submit the form
            this.submit();
        });

        document.getElementById('ngoRegForm').addEventListener('submit', function(e) {
            e.preventDefault();
            
            if (!validateForm('ngoRegForm')) {
                showErrorMessage('Please correct the errors above');
                return;
            }

            const password = document.getElementById('ngo_password').value;
            if (!checkPasswordStrength(password, 'ngo')) {
                showErrorMessage('Password does not meet the requirements');
                return;
            }

            if (!validatePasswordMatch('ngo_password', 'ngo_confirmPassword', 'ngo_confirmPassword_error')) {
                showErrorMessage('Passwords do not match');
                return;
            }

            if (!document.getElementById('ngo_terms').checked) {
                showErrorMessage('Please accept the terms and conditions');
                return;
            }

            // Show loading state
            const submitBtn = document.getElementById('ngo_registerBtn');
            submitBtn.classList.add('loading');
            submitBtn.disabled = true;

            // Submit the form
            this.submit();
        });

        // Utility functions for messages
        function showErrorMessage(message) {
            const errorDiv = document.getElementById('errorMessage');
            errorDiv.textContent = message;
            errorDiv.style.display = 'block';
            errorDiv.scrollIntoView({ behavior: 'smooth' });
            
            setTimeout(() => {
                errorDiv.style.display = 'none';
            }, 5000);
        }

        function showSuccessMessage(message) {
            const successDiv = document.getElementById('successMessage');
            successDiv.textContent = message;
            successDiv.style.display = 'block';
            successDiv.scrollIntoView({ behavior: 'smooth' });
        }

        // Real-time validation for inputs
        document.querySelectorAll('.form-input, .form-select, .form-textarea').forEach(input => {
            input.addEventListener('blur', function() {
                const errorElement = document.getElementById(this.id + '_error');
                
                if (this.hasAttribute('required') && !this.value.trim()) {
                    if (errorElement) {
                        errorElement.textContent = 'This field is required';
                        errorElement.style.display = 'block';
                    }
                    this.classList.add('error');
                } else {
                    if (errorElement) {
                        errorElement.style.display = 'none';
                    }
                    this.classList.remove('error');
                    
                    // Additional validations
                    if (this.type === 'email' && this.value && !validateEmail(this.value)) {
                        if (errorElement) {
                            errorElement.textContent = 'Please enter a valid email address';
                            errorElement.style.display = 'block';
                        }
                        this.classList.add('error');
                    } else if (this.type === 'tel' && this.value && !validatePhone(this.value)) {
                        if (errorElement) {
                            errorElement.textContent = 'Please enter a valid phone number';
                            errorElement.style.display = 'block';
                        }
                        this.classList.add('error');
                    } else if (this.value) {
                        this.classList.add('success');
                    }
                }
            });
        });

        // Handle form submission responses (if using AJAX)
        function handleRegistrationResponse(response, userType) {
            const submitBtn = document.getElementById(userType + '_registerBtn');
            submitBtn.classList.remove('loading');
            submitBtn.disabled = false;
            
            if (response.success) {
                showSuccessMessage('Registration successful! Please check your email for verification.');
                // Optionally redirect after a delay
                setTimeout(() => {
                    window.location.href = 'login.jsp';
                }, 3000);
            } else {
                showErrorMessage(response.message || 'Registration failed. Please try again.');
            }
        }

        // Initialize form
        document.addEventListener('DOMContentLoaded', function() {
            // Focus on first input when form loads
            const firstInput = document.querySelector('.form-container.active .form-input');
            if (firstInput) {
                firstInput.focus();
            }
            <form action="VolunteerRegisterServlet" method="post">
            <form action="VolunteerRegisterServlet" method="post">
            <input type="text" name="name" required />
            <input type="email" name="email" required />
            <input type="password" name="password" required />
            <input type="text" name="phone" />
            <input type="text" name="city" />
            <input type="text" name="skills" />
            <input type="text" name="availability" />
            <button type="submit">Register</button>
          </form>

        });
    </script>
</body>
</html>