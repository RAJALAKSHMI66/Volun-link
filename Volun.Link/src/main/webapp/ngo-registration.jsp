<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>NGO Registration - NGO Connect</title>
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

        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }

        .registration-header {
            background: linear-gradient(135deg, #2c5aa0 0%, #1e3a8a 100%);
            color: white;
            text-align: center;
            padding: 60px 40px;
            border-radius: 20px 20px 0 0;
            position: relative;
            overflow: hidden;
        }

        .registration-header::before {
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
            font-size: 4rem;
            color: #fbbf24;
            margin-bottom: 20px;
        }

        .header-content h1 {
            font-size: 3rem;
            margin-bottom: 15px;
            font-weight: 700;
        }

        .header-content p {
            font-size: 1.2rem;
            opacity: 0.9;
            max-width: 600px;
            margin: 0 auto;
            line-height: 1.6;
        }

        .registration-card {
            background: white;
            border-radius: 0 0 20px 20px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.1);
            overflow: hidden;
            animation: slideUp 0.8s ease;
        }

        .progress-bar {
            background: #f1f5f9;
            height: 6px;
            position: relative;
        }

        .progress-fill {
            background: linear-gradient(90deg, #2c5aa0, #fbbf24);
            height: 100%;
            width: 0%;
            transition: width 0.5s ease;
        }

        .form-container {
            padding: 50px;
        }

        .form-steps {
            display: flex;
            justify-content: center;
            margin-bottom: 40px;
            gap: 20px;
        }

        .step {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 12px 20px;
            border-radius: 25px;
            background: #f1f5f9;
            color: #64748b;
            font-weight: 500;
            transition: all 0.3s ease;
        }

        .step.active {
            background: #2c5aa0;
            color: white;
        }

        .step.completed {
            background: #16a34a;
            color: white;
        }

        .step-number {
            width: 25px;
            height: 25px;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.2);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 12px;
            font-weight: bold;
        }

        .form-section {
            display: none;
            opacity: 0;
            transition: opacity 0.3s ease;
        }

        .form-section.active {
            display: block !important;
            opacity: 1;
            animation: fadeIn 0.5s ease;
        }

        .section-title {
            font-size: 1.8rem;
            color: #1e3a8a;
            margin-bottom: 10px;
            font-weight: 600;
        }

        .section-subtitle {
            color: #6b7280;
            margin-bottom: 30px;
            font-size: 1rem;
        }

        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 25px;
            margin-bottom: 25px;
        }

        .form-group {
            margin-bottom: 25px;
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

        .file-upload {
            position: relative;
            display: inline-block;
            width: 100%;
        }

        .file-upload input[type="file"] {
            position: absolute;
            left: -9999px;
        }

        .file-upload-label {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            padding: 40px 20px;
            border: 2px dashed #d1d5db;
            border-radius: 12px;
            background: #fafafa;
            cursor: pointer;
            transition: all 0.3s ease;
            text-align: center;
            font-weight: 500;
            color: #6b7280;
        }

        .file-upload-label:hover {
            border-color: #2c5aa0;
            background: #f0f7ff;
            color: #2c5aa0;
        }

        .file-upload-label i {
            font-size: 2rem;
        }

        .uploaded-files {
            margin-top: 10px;
        }

        .uploaded-file {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 10px 15px;
            background: #f0fdf4;
            border: 1px solid #16a34a;
            border-radius: 8px;
            margin-bottom: 8px;
        }

        .uploaded-file span {
            color: #16a34a;
            font-weight: 500;
        }

        .remove-file {
            color: #dc2626;
            cursor: pointer;
            font-size: 1.2rem;
        }

        .checkbox-group {
            display: flex;
            flex-wrap: wrap;
            gap: 15px;
        }

        .checkbox-item {
            display: flex;
            align-items: center;
            gap: 8px;
            padding: 10px 15px;
            border: 2px solid #e5e7eb;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
            user-select: none;
        }

        .checkbox-item:hover {
            border-color: #2c5aa0;
            background: #f0f7ff;
        }

        .checkbox-item.selected {
            border-color: #2c5aa0;
            background: #2c5aa0;
            color: white;
        }

        .checkbox-item input[type="checkbox"] {
            display: none;
        }

        .social-links {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
        }

        .social-input {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .social-icon {
            width: 40px;
            height: 40px;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 1.2rem;
        }

        .facebook { background: #1877f2; }
        .twitter { background: #1da1f2; }
        .instagram { background: #e4405f; }
        .linkedin { background: #0077b5; }

        .form-navigation {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 40px;
            padding-top: 30px;
            border-top: 1px solid #e5e7eb;
        }

        .btn {
            padding: 12px 30px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .btn-secondary {
            background: #f1f5f9;
            color: #64748b;
        }

        .btn-secondary:hover {
            background: #e2e8f0;
        }

        .btn-primary {
            background: linear-gradient(135deg, #2c5aa0 0%, #1e3a8a 100%);
            color: white;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(44, 90, 160, 0.3);
        }

        .btn-primary:disabled {
            opacity: 0.6;
            cursor: not-allowed;
            transform: none;
        }

        .btn-success {
            background: linear-gradient(135deg, #16a34a 0%, #15803d 100%);
            color: white;
            font-size: 18px;
            padding: 15px 40px;
        }

        .btn-success:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(22, 163, 74, 0.3);
        }

        .spinner {
            display: none;
            width: 20px;
            height: 20px;
            border: 2px solid transparent;
            border-top: 2px solid currentColor;
            border-radius: 50%;
            animation: spin 1s linear infinite;
            margin-right: 8px;
        }

        .btn.loading .spinner {
            display: inline-block;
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

        .help-text {
            font-size: 12px;
            color: #6b7280;
            margin-top: 5px;
        }

        .verification-info {
            background: #fef3c7;
            border: 1px solid #f59e0b;
            border-radius: 8px;
            padding: 15px;
            margin-bottom: 25px;
        }

        .verification-info h4 {
            color: #92400e;
            margin-bottom: 8px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .verification-info p {
            color: #92400e;
            font-size: 14px;
            line-height: 1.5;
        }

        .completion-animation {
            text-align: center;
            padding: 60px 20px;
        }

        .success-icon {
            width: 100px;
            height: 100px;
            border-radius: 50%;
            background: linear-gradient(135deg, #16a34a, #15803d);
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 30px;
            animation: bounceIn 0.8s ease;
        }

        .success-icon i {
            font-size: 3rem;
            color: white;
        }

        .completion-title {
            font-size: 2.5rem;
            color: #1e3a8a;
            margin-bottom: 15px;
            font-weight: 700;
        }

        .completion-message {
            font-size: 1.1rem;
            color: #6b7280;
            margin-bottom: 30px;
            line-height: 1.6;
        }

        .next-steps {
            background: #f8fafc;
            border-radius: 12px;
            padding: 25px;
            margin: 30px 0;
            text-align: left;
        }

        .next-steps h4 {
            color: #1e3a8a;
            margin-bottom: 15px;
            font-size: 1.2rem;
        }

        .next-steps ul {
            list-style: none;
            padding: 0;
        }

        .next-steps li {
            padding: 8px 0;
            display: flex;
            align-items: center;
            gap: 10px;
            color: #64748b;
        }

        .next-steps li i {
            color: #16a34a;
            width: 20px;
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

        @keyframes bounceIn {
            0% {
                opacity: 0;
                transform: scale(0.3);
            }
            50% {
                opacity: 1;
                transform: scale(1.05);
            }
            70% {
                transform: scale(0.9);
            }
            100% {
                opacity: 1;
                transform: scale(1);
            }
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .container {
                padding: 0 10px;
            }

            .registration-header {
                padding: 40px 20px;
            }

            .header-content h1 {
                font-size: 2.2rem;
            }

            .form-container {
                padding: 30px 20px;
            }

            .form-grid {
                grid-template-columns: 1fr;
            }

            .form-steps {
                flex-direction: column;
                gap: 10px;
            }

            .step {
                justify-content: center;
            }

            .form-navigation {
                flex-direction: column;
                gap: 15px;
            }

            .social-links {
                grid-template-columns: 1fr;
            }

            .checkbox-group {
                justify-content: center;
            }

            .back-home {
                position: relative;
                top: 0;
                left: 0;
                margin-bottom: 20px;
                justify-content: center;
            }
        }

        @media (max-width: 480px) {
            .header-content h1 {
                font-size: 1.8rem;
            }

            .btn {
                width: 100%;
                justify-content: center;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="registration-card">
            <!-- Header -->
            <div class="registration-header">
                <a href="index.jsp" class="back-home">
                    <i class="fas fa-arrow-left"></i>
                    Back to Home
                </a>
                <div class="header-content">
                    <i class="fas fa-building"></i>
                    <h1>Register Your NGO</h1>
                    <p>Join our platform to connect with passionate volunteers and amplify your organization's impact in the community</p>
                </div>
            </div>

            <!-- Progress Bar -->
            <div class="progress-bar">
                <div class="progress-fill" id="progressFill"></div>
            </div>

            <!-- Form Container -->
            <div class="form-container">
                <!-- Form Steps -->
                <div class="form-steps">
                    <div class="step active" data-step="1">
                        <div class="step-number">1</div>
                        <span>Basic Info</span>
                    </div>
                    <div class="step" data-step="2">
                        <div class="step-number">2</div>
                        <span>Organization Details</span>
                    </div>
                    <div class="step" data-step="3">
                        <div class="step-number">3</div>
                        <span>Verification</span>
                    </div>
                    <div class="step" data-step="4">
                        <div class="step-number">4</div>
                        <span>Complete</span>
                    </div>
                </div>

                <!-- Error/Success Messages -->
                <div class="error-message" id="errorMessage"></div>
                <div class="success-message" id="successMessage"></div>

                <!-- Registration Form -->
                <form id="ngoRegistrationForm" action="NGORegisterServlet" method="post" enctype="multipart/form-data">
                    
                    <!-- Step 1: Basic Information -->
                    <div class="form-section active" data-section="1">
                        <h2 class="section-title">Basic Information</h2>
                        <p class="section-subtitle">Tell us about your organization's basic details</p>

                        <div class="form-group">
                            <label for="organizationName">Organization Name <span class="required">*</span></label>
                            <input type="text" id="organizationName" name="organizationName" class="form-input" required>
                            <div class="field-error" id="organizationName_error"></div>
                        </div>

                        <div class="form-grid">
                            <div class="form-group">
                                <label for="email">Official Email Address <span class="required">*</span></label>
                                <input type="email" id="email" name="email" class="form-input" required>
                                <div class="help-text">This will be your login email</div>
                                <div class="field-error" id="email_error"></div>
                            </div>
                            <div class="form-group">
                                <label for="phone">Contact Number <span class="required">*</span></label>
                                <input type="tel" id="phone" name="phone" class="form-input" required>
                                <div class="field-error" id="phone_error"></div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label for="website">Website URL</label>
                            <input type="url" id="website" name="website" class="form-input" 
                                   placeholder="https://www.yourorganization.org">
                            <div class="help-text">Your organization's official website (if available)</div>
                        </div>

                        <div class="form-grid">
                            <div class="form-group">
                                <label for="contactPerson">Primary Contact Person <span class="required">*</span></label>
                                <input type="text" id="contactPerson" name="contactPerson" class="form-input" required>
                                <div class="field-error" id="contactPerson_error"></div>
                            </div>
                            <div class="form-group">
                                <label for="designation">Designation <span class="required">*</span></label>
                                <input type="text" id="designation" name="designation" class="form-input" 
                                       placeholder="e.g., President, Director, Coordinator" required>
                                <div class="field-error" id="designation_error"></div>
                            </div>
                        </div>

                        <div class="form-grid">
                            <div class="form-group">
                                <label for="password">Password <span class="required">*</span></label>
                                <input type="password" id="password" name="password" class="form-input" required>
                                <div class="help-text">Minimum 8 characters with uppercase, lowercase, and number</div>
                                <div class="field-error" id="password_error"></div>
                            </div>
                            <div class="form-group">
                                <label for="confirmPassword">Confirm Password <span class="required">*</span></label>
                                <input type="password" id="confirmPassword" name="confirmPassword" class="form-input" required>
                                <div class="field-error" id="confirmPassword_error"></div>
                            </div>
                        </div>
                    </div>

                    <!-- Step 2: Organization Details -->
                    <div class="form-section" data-section="2">
                        <h2 class="section-title">Organization Details</h2>
                        <p class="section-subtitle">Provide detailed information about your organization</p>

                        <div class="form-group">
                            <label for="description">Organization Description <span class="required">*</span></label>
                            <textarea id="description" name="description" class="form-textarea" 
                                      placeholder="Describe your organization's mission, vision, and key activities..." required></textarea>
                            <div class="help-text">Minimum 100 characters - help volunteers understand your cause</div>
                            <div class="field-error" id="description_error"></div>
                        </div>

                        <div class="form-grid">
                            <div class="form-group">
                                <label for="category">Primary Focus Area <span class="required">*</span></label>
                                <select id="category" name="category" class="form-select" required>
                                    <option value="">Select primary focus area</option>
                                    <option value="education">Education & Literacy</option>
                                    <option value="healthcare">Healthcare & Medical</option>
                                    <option value="environment">Environment & Conservation</option>
                                    <option value="poverty">Poverty Alleviation</option>
                                    <option value="elderly">Elderly Care</option>
                                    <option value="children">Child Welfare & Protection</option>
                                    <option value="disaster">Disaster Relief & Management</option>
                                    <option value="animals">Animal Welfare</option>
                                    <option value="human-rights">Human Rights & Justice</option>
                                    <option value="community">Community Development</option>
                                    <option value="women">Women Empowerment</option>
                                    <option value="rural">Rural Development</option>
                                </select>
                                <div class="field-error" id="category_error"></div>
                            </div>
                            <div class="form-group">
                                <label for="yearEstablished">Year Established</label>
                                <input type="number" id="yearEstablished" name="yearEstablished" 
                                       class="form-input" min="1900" max="2024">
                                <div class="help-text">When was your organization founded?</div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label>Additional Focus Areas</label>
                            <div class="checkbox-group">
                                <div class="checkbox-item">
                                    <input type="checkbox" name="additionalAreas" value="education" id="add_education">
                                    <label for="add_education">Education</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="additionalAreas" value="healthcare" id="add_healthcare">
                                    <label for="add_healthcare">Healthcare</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="additionalAreas" value="environment" id="add_environment">
                                    <label for="add_environment">Environment</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="additionalAreas" value="women" id="add_women">
                                    <label for="add_women">Women Empowerment</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="additionalAreas" value="children" id="add_children">
                                    <label for="add_children">Child Welfare</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="additionalAreas" value="elderly" id="add_elderly">
                                    <label for="add_elderly">Elderly Care</label>
                                </div>
                            </div>
                            <div class="help-text">Select all areas your organization works in</div>
                        </div>

                        <div class="form-group">
                            <label for="address">Complete Address <span class="required">*</span></label>
                            <textarea id="address" name="address" class="form-textarea" 
                                      placeholder="Enter your organization's complete address..." required></textarea>
                            <div class="field-error" id="address_error"></div>
                        </div>

                        <div class="form-grid">
                            <div class="form-group">
                                <label for="city">City <span class="required">*</span></label>
                                <input type="text" id="city" name="city" class="form-input" required>
                                <div class="field-error" id="city_error"></div>
                            </div>
                            <div class="form-group">
                                <label for="state">State <span class="required">*</span></label>
                                <input type="text" id="state" name="state" class="form-input" required>
                                <div class="field-error" id="state_error"></div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label>Social Media Presence</label>
                            <div class="social-links">
                                <div class="social-input">
                                    <div class="social-icon facebook">
                                        <i class="fab fa-facebook-f"></i></div>
                                    <input type="url" name="facebook" class="form-input" 
                                           placeholder="https://facebook.com/yourorganization">
                                </div>
                                <div class="social-input">
                                    <div class="social-icon twitter">
                                        <i class="fab fa-twitter"></i>
                                    </div>
                                    <input type="url" name="twitter" class="form-input" 
                                           placeholder="https://twitter.com/yourorganization">
                                </div>
                                <div class="social-input">
                                    <div class="social-icon instagram">
                                        <i class="fab fa-instagram"></i>
                                    </div>
                                    <input type="url" name="instagram" class="form-input" 
                                           placeholder="https://instagram.com/yourorganization">
                                </div>
                                <div class="social-input">
                                    <div class="social-icon linkedin">
                                        <i class="fab fa-linkedin-in"></i>
                                    </div>
                                    <input type="url" name="linkedin" class="form-input" 
                                           placeholder="https://linkedin.com/company/yourorganization">
                                </div>
                            </div>
                            <div class="help-text">Add your social media profiles to help volunteers connect with you</div>
                        </div>
                    </div>

                    <!-- Step 3: Verification Documents -->
                    <div class="form-section" data-section="3">
                        <h2 class="section-title">Verification & Documents</h2>
                        <p class="section-subtitle">Upload required documents for verification</p>

                        <div class="verification-info">
                            <h4><i class="fas fa-info-circle"></i> Verification Process</h4>
                            <p>All documents will be reviewed by our team within 3-5 business days. You'll receive an email notification once your registration is approved.</p>
                        </div>

                        <div class="form-group">
                            <label for="registrationCertificate">Registration Certificate <span class="required">*</span></label>
                            <div class="file-upload">
                                <input type="file" id="registrationCertificate" name="registrationCertificate" 
                                       accept=".pdf,.jpg,.jpeg,.png" required>
                                <label for="registrationCertificate" class="file-upload-label">
                                    <i class="fas fa-cloud-upload-alt"></i>
                                    <div>
                                        <strong>Upload Registration Certificate</strong>
                                        <br><small>PDF, JPG, PNG (Max 5MB)</small>
                                    </div>
                                </label>
                            </div>
                            <div class="uploaded-files" id="regCertFiles"></div>
                            <div class="field-error" id="registrationCertificate_error"></div>
                        </div>

                        <div class="form-group">
                            <label for="taxExemption">Tax Exemption Certificate</label>
                            <div class="file-upload">
                                <input type="file" id="taxExemption" name="taxExemption" 
                                       accept=".pdf,.jpg,.jpeg,.png">
                                <label for="taxExemption" class="file-upload-label">
                                    <i class="fas fa-cloud-upload-alt"></i>
                                    <div>
                                        <strong>Upload Tax Exemption Certificate</strong>
                                        <br><small>80G, 12A, FCRA etc. (Optional)</small>
                                    </div>
                                </label>
                            </div>
                            <div class="uploaded-files" id="taxExemptionFiles"></div>
                        </div>

                        <div class="form-group">
                            <label for="additionalDocs">Additional Documents</label>
                            <div class="file-upload">
                                <input type="file" id="additionalDocs" name="additionalDocs" 
                                       accept=".pdf,.jpg,.jpeg,.png" multiple>
                                <label for="additionalDocs" class="file-upload-label">
                                    <i class="fas fa-cloud-upload-alt"></i>
                                    <div>
                                        <strong>Upload Additional Documents</strong>
                                        <br><small>Annual reports, brochures, etc. (Optional)</small>
                                    </div>
                                </label>
                            </div>
                            <div class="uploaded-files" id="additionalDocsFiles"></div>
                        </div>

                        <div class="form-grid">
                            <div class="form-group">
                                <label for="registrationNumber">Registration Number</label>
                                <input type="text" id="registrationNumber" name="registrationNumber" class="form-input"
                                       placeholder="Your official registration number">
                                <div class="help-text">As mentioned in your registration certificate</div>
                            </div>
                            <div class="form-group">
                                <label for="panNumber">PAN Number</label>
                                <input type="text" id="panNumber" name="panNumber" class="form-input"
                                       placeholder="ABCDE1234F" pattern="[A-Z]{5}[0-9]{4}[A-Z]{1}">
                                <div class="help-text">Organization's PAN number (if available)</div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label>
                                <input type="checkbox" id="termsConditions" name="termsConditions" required>
                                I agree to the <a href="#" target="_blank">Terms and Conditions</a> and 
                                <a href="#" target="_blank">Privacy Policy</a> <span class="required">*</span>
                            </label>
                            <div class="field-error" id="termsConditions_error"></div>
                        </div>

                        <div class="form-group">
                            <label>
                                <input type="checkbox" id="dataConsent" name="dataConsent" required>
                                I consent to the processing of my organization's data for verification and platform services <span class="required">*</span>
                            </label>
                            <div class="field-error" id="dataConsent_error"></div>
                        </div>
                    </div>

                    <!-- Step 4: Completion -->
                    <div class="form-section" data-section="4">
                        <div class="completion-animation">
                            <div class="success-icon">
                                <i class="fas fa-check"></i>
                            </div>
                            <h2 class="completion-title">Registration Submitted!</h2>
                            <p class="completion-message">
                                Thank you for registering with NGO Connect. Your application has been submitted successfully 
                                and is now under review by our verification team.
                            </p>
                            
                            <div class="next-steps">
                                <h4>What happens next?</h4>
                                <ul>
                                    <li><i class="fas fa-search"></i> Our team will review your documents and information</li>
                                    <li><i class="fas fa-envelope"></i> You'll receive email updates about your application status</li>
                                    <li><i class="fas fa-clock"></i> Verification typically takes 3-5 business days</li>
                                    <li><i class="fas fa-key"></i> Once approved, you can start posting volunteer opportunities</li>
                                    <li><i class="fas fa-users"></i> Connect with passionate volunteers in your area</li>
                                </ul>
                            </div>

                            <div style="margin-top: 30px;">
                                <a href="index.jsp" class="btn btn-primary">
                                    <i class="fas fa-home"></i>
                                    Return to Home
                                </a>
                            </div>
                        </div>
                    </div>

                    <!-- Form Navigation -->
                    <div class="form-navigation">
                        <button type="button" class="btn btn-secondary" id="prevBtn" onclick="changeStep(-1)">
                            <i class="fas fa-arrow-left"></i>
                            Previous
                        </button>
                        <div style="display: flex; gap: 15px;">
                            <button type="button" class="btn btn-primary" id="nextBtn" onclick="changeStep(1)">
                                Next
                                <i class="fas fa-arrow-right"></i>
                            </button>
                            <button type="submit" class="btn btn-success" id="submitBtn" style="display: none;">
                                <div class="spinner"></div>
                                <i class="fas fa-paper-plane"></i>
                                Submit Registration
                            </button>
                        </div>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script>
        let currentStep = 1;
        const totalSteps = 4;

        // Initialize form
        document.addEventListener('DOMContentLoaded', function() {
            updateProgressBar();
            showCurrentStep();
            updateNavigationButtons();
            
            // Add file upload handlers
            setupFileUploads();
            
            // Add checkbox group handlers
            setupCheckboxGroups();
            
            // Add form validation only on submit
            setupFormValidation();
        });

        function changeStep(direction) {
            if (direction === 1) {
                if (currentStep < totalSteps) {
                    currentStep++;
                }
            } else {
                if (currentStep > 1) {
                    currentStep--;
                }
            }
            
            updateProgressBar();
            updateStepIndicators();
            showCurrentStep();
            updateNavigationButtons();
        }

        function updateProgressBar() {
            const progressFill = document.getElementById('progressFill');
            const percentage = ((currentStep - 1) / (totalSteps - 1)) * 100;
            progressFill.style.width = percentage + '%';
        }

        function updateStepIndicators() {
            const steps = document.querySelectorAll('.step');
            steps.forEach((step, index) => {
                const stepNumber = index + 1;
                step.classList.remove('active', 'completed');
                
                if (stepNumber < currentStep) {
                    step.classList.add('completed');
                } else if (stepNumber === currentStep) {
                    step.classList.add('active');
                }
            });
        }

        function showCurrentStep() {
            const sections = document.querySelectorAll('.form-section');
            sections.forEach((section, index) => {
                section.classList.remove('active');
                if (index + 1 === currentStep) {
                    section.classList.add('active');
                }
            });
        }

        function updateNavigationButtons() {
            const prevBtn = document.getElementById('prevBtn');
            const nextBtn = document.getElementById('nextBtn');
            const submitBtn = document.getElementById('submitBtn');
            
            prevBtn.style.display = currentStep === 1 ? 'none' : 'inline-flex';
            
            if (currentStep === totalSteps) {
                nextBtn.style.display = 'none';
                submitBtn.style.display = 'none';
            } else if (currentStep === totalSteps - 1) {
                nextBtn.style.display = 'none';
                submitBtn.style.display = 'inline-flex';
            } else {
                nextBtn.style.display = 'inline-flex';
                submitBtn.style.display = 'none';
            }
        }

        function validateCurrentStep() {
            const currentSection = document.querySelector(`.form-section[data-section="${currentStep}"]`);
            const requiredFields = currentSection.querySelectorAll('[required]');
            let isValid = true;
            
            // Clear previous errors
            clearErrors();
            
            requiredFields.forEach(field => {
                if (!validateField(field)) {
                    isValid = false;
                }
            });
            
            // Additional step-specific validations
            if (currentStep === 1) {
                isValid = validateStep1() && isValid;
            } else if (currentStep === 2) {
                isValid = validateStep2() && isValid;
            } else if (currentStep === 3) {
                isValid = validateStep3() && isValid;
            }
            
            return isValid;
        }

        function validateField(field) {
            const value = field.value.trim();
            const fieldName = field.name;
            let isValid = true;
            
            if (field.hasAttribute('required') && !value) {
                showFieldError(fieldName, 'This field is required');
                field.classList.add('error');
                isValid = false;
            } else if (field.type === 'checkbox' && field.hasAttribute('required') && !field.checked) {
                showFieldError(fieldName, 'This field is required');
                isValid = false;
            } else {
                field.classList.remove('error');
                if (value) {
                    field.classList.add('success');
                }
            }
            
            return isValid;
        }

        function validateStep1() {
            let isValid = true;
            
            // Email validation
            const email = document.getElementById('email');
            if (email.value.trim()) {
                const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
                if (!emailRegex.test(email.value)) {
                    showFieldError('email', 'Please enter a valid email address');
                    email.classList.add('error');
                    isValid = false;
                }
            }
            
            // Phone validation
            const phone = document.getElementById('phone');
            if (phone.value.trim()) {
                const phoneRegex = /^[0-9+\-\s()]{10,}$/;
                if (!phoneRegex.test(phone.value.replace(/\D/g, '')) || phone.value.replace(/\D/g, '').length < 10) {
                    showFieldError('phone', 'Please enter a valid phone number');
                    phone.classList.add('error');
                    isValid = false;
                }
            }
            
            // Password validation
            const password = document.getElementById('password');
            const confirmPassword = document.getElementById('confirmPassword');
            
            if (password.value.trim() && password.value.length < 8) {
                showFieldError('password', 'Password must be at least 8 characters long');
                password.classList.add('error');
                isValid = false;
            }
            
            if (password.value.trim() && confirmPassword.value.trim() && password.value !== confirmPassword.value) {
                showFieldError('confirmPassword', 'Passwords do not match');
                confirmPassword.classList.add('error');
                isValid = false;
            }
            
            return isValid;
        }

        function validateStep2() {
            let isValid = true;
            
            // Description minimum length (only if filled)
            const description = document.getElementById('description');
            if (description.value.trim() && description.value.length < 100) {
                showFieldError('description', 'Description must be at least 100 characters long');
                description.classList.add('error');
                isValid = false;
            }
            
            return isValid;
        }

        function validateStep3() {
            let isValid = true;
            
            // Check if registration certificate is uploaded
            const regCert = document.getElementById('registrationCertificate');
            if (!regCert.files.length) {
                showFieldError('registrationCertificate', 'Registration certificate is required');
                isValid = false;
            }
            
            // Check terms and conditions
            const terms = document.getElementById('termsConditions');
            if (!terms.checked) {
                showFieldError('termsConditions', 'You must agree to the terms and conditions');
                isValid = false;
            }
            
            const consent = document.getElementById('dataConsent');
            if (!consent.checked) {
                showFieldError('dataConsent', 'Data processing consent is required');
                isValid = false;
            }
            
            return isValid;
        }

        function showFieldError(fieldName, message) {
            const errorElement = document.getElementById(fieldName + '_error');
            if (errorElement) {
                errorElement.textContent = message;
                errorElement.style.display = 'block';
            }
        }

        function clearErrors() {
            const errorElements = document.querySelectorAll('.field-error');
            errorElements.forEach(element => {
                element.style.display = 'none';
                element.textContent = '';
            });
            
            const inputs = document.querySelectorAll('.form-input, .form-select, .form-textarea');
            inputs.forEach(input => {
                input.classList.remove('error', 'success');
            });
        }

        function setupFileUploads() {
            const fileInputs = document.querySelectorAll('input[type="file"]');
            
            fileInputs.forEach(input => {
                input.addEventListener('change', function(e) {
                    handleFileUpload(e.target);
                });
            });
        }

        function handleFileUpload(input) {
            const files = input.files;
            const containerId = input.id + 'Files';
            const container = document.getElementById(containerId);
            
            if (!container) return;
            
            container.innerHTML = '';
            
            Array.from(files).forEach((file, index) => {
                if (file.size > 5 * 1024 * 1024) { // 5MB limit
                    alert(`File ${file.name} is too large. Maximum size is 5MB.`);
                    return;
                }
                
                const fileElement = document.createElement('div');
                fileElement.className = 'uploaded-file';
                fileElement.innerHTML = `
                    <span><i class="fas fa-file"></i> ${file.name}</span>
                    <i class="fas fa-times remove-file" onclick="removeFile(this, '${input.id}', ${index})"></i>
                `;
                container.appendChild(fileElement);
            });
        }

        function removeFile(button, inputId, fileIndex) {
            const input = document.getElementById(inputId);
            const dt = new DataTransfer();
            
            Array.from(input.files).forEach((file, index) => {
                if (index !== fileIndex) {
                    dt.items.add(file);
                }
            });
            
            input.files = dt.files;
            handleFileUpload(input);
        }

        function setupCheckboxGroups() {
            const checkboxItems = document.querySelectorAll('.checkbox-item');
            
            checkboxItems.forEach(item => {
                item.addEventListener('click', function() {
                    const checkbox = this.querySelector('input[type="checkbox"]');
                    checkbox.checked = !checkbox.checked;
                    this.classList.toggle('selected', checkbox.checked);
                });
            });
        }

        function setupFormValidation() {
            const form = document.getElementById('ngoRegistrationForm');
            
            form.addEventListener('submit', function(e) {
                e.preventDefault();
                
                // Only validate on final submit
                if (!validateAllSteps()) {
                    alert('Please fill in all required fields correctly.');
                    return;
                }
                
                // Show loading state
                const submitBtn = document.getElementById('submitBtn');
                submitBtn.classList.add('loading');
                submitBtn.disabled = true;
                
                // Simulate form submission (replace with actual submission)
                setTimeout(() => {
                    currentStep = totalSteps;
                    updateProgressBar();
                    updateStepIndicators();
                    showCurrentStep();
                    updateNavigationButtons();
                    
                    submitBtn.classList.remove('loading');
                    submitBtn.disabled = false;
                }, 2000);
            });
        }

        function validateAllSteps() {
            // Simple validation - check if required fields are filled
            const requiredFields = document.querySelectorAll('[required]');
            let allValid = true;
            
            requiredFields.forEach(field => {
                if (field.type === 'checkbox') {
                    if (!field.checked) {
                        allValid = false;
                    }
                } else if (!field.value.trim()) {
                    allValid = false;
                }
            });
            
            return allValid;
        }

        // Real-time validation
        document.addEventListener('DOMContentLoaded', function() {
            const inputs = document.querySelectorAll('.form-input, .form-select, .form-textarea');
            
            inputs.forEach(input => {
                input.addEventListener('blur', function() {
                    if (this.value.trim()) {
                        validateField(this);
                    }
                });
                
                input.addEventListener('input', function() {
                    if (this.classList.contains('error')) {
                        validateField(this);
                    }
                });
            });
        });
    </script>
</body>
</html>