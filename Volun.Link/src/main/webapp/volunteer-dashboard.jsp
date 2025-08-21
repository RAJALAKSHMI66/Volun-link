<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%
    // Check if user is logged in and is a volunteer
    String userType = (String) session.getAttribute("userType");
    String userName = (String) session.getAttribute("userName");
    String userEmail = (String) session.getAttribute("userEmail");
    
    if (userType == null || !userType.equals("volunteer")) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Volunteer Dashboard - NGO Connect</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f8fafc;
            color: #334155;
        }

        /* Header */
        .header {
            background: linear-gradient(135deg, #2c5aa0 0%, #1e3a8a 100%);
            color: white;
            padding: 1rem 0;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
        }

        .header-content {
            max-width: 1200px;
            margin: 0 auto;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 0 2rem;
        }

        .logo {
            display: flex;
            align-items: center;
            gap: 12px;
            font-size: 1.5rem;
            font-weight: 700;
        }

        .user-menu {
            display: flex;
            align-items: center;
            gap: 1rem;
        }

        .user-info {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .user-avatar {
            width: 40px;
            height: 40px;
            background: #fbbf24;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 600;
            color: #1e3a8a;
        }

        .logout-btn {
            background: rgba(255, 255, 255, 0.2);
            color: white;
            border: none;
            padding: 8px 16px;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .logout-btn:hover {
            background: rgba(255, 255, 255, 0.3);
            color: white;
        }

        /* Main Layout */
        .main-container {
            max-width: 1200px;
            margin: 2rem auto;
            padding: 0 2rem;
            display: grid;
            grid-template-columns: 1fr 3fr;
            gap: 2rem;
        }

        /* Sidebar */
        .sidebar {
            background: white;
            border-radius: 12px;
            padding: 1.5rem;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
            height: fit-content;
            position: sticky;
            top: 2rem;
        }

        .sidebar-menu {
            list-style: none;
        }

        .sidebar-menu li {
            margin-bottom: 8px;
        }

        .sidebar-menu a {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 12px 16px;
            color: #64748b;
            text-decoration: none;
            border-radius: 8px;
            transition: all 0.3s ease;
        }

        .sidebar-menu a:hover,
        .sidebar-menu a.active {
            background: #e0f2fe;
            color: #2c5aa0;
        }

        /* Main Content */
        .main-content {
            display: flex;
            flex-direction: column;
            gap: 2rem;
        }

        /* Welcome Section */
        .welcome-section {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 2rem;
            border-radius: 12px;
            position: relative;
            overflow: hidden;
        }

        .welcome-section::before {
            content: '';
            position: absolute;
            top: -50%;
            right: -50%;
            width: 200%;
            height: 200%;
            background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><circle cx="50" cy="50" r="30" fill="none" stroke="white" stroke-width="0.5" opacity="0.1"/></svg>');
            animation: rotate 20s linear infinite;
        }

        .welcome-content {
            position: relative;
            z-index: 2;
        }

        .welcome-content h1 {
            font-size: 2rem;
            margin-bottom: 0.5rem;
        }

        .welcome-content p {
            opacity: 0.9;
        }

        /* Stats Cards */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 1.5rem;
        }

        .stat-card {
            background: white;
            padding: 1.5rem;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
            display: flex;
            align-items: center;
            gap: 1rem;
            transition: transform 0.3s ease;
        }

        .stat-card:hover {
            transform: translateY(-2px);
        }

        .stat-icon {
            width: 60px;
            height: 60px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            color: white;
        }

        .stat-icon.primary { background: linear-gradient(135deg, #2c5aa0 0%, #1e3a8a 100%); }
        .stat-icon.success { background: linear-gradient(135deg, #16a34a 0%, #15803d 100%); }
        .stat-icon.warning { background: linear-gradient(135deg, #f59e0b 0%, #d97706 100%); }
        .stat-icon.info { background: linear-gradient(135deg, #06b6d4 0%, #0891b2 100%); }

        .stat-info h3 {
            font-size: 1.75rem;
            font-weight: 700;
            color: #1e293b;
            margin-bottom: 4px;
        }

        .stat-info p {
            color: #64748b;
            font-size: 0.9rem;
        }

        /* Content Sections */
        .content-section {
            background: white;
            border-radius: 12px;
            padding: 2rem;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
        }

        .section-header {
            display: flex;
            align-items: center;
            justify-content: between;
            margin-bottom: 1.5rem;
        }

        .section-title {
            font-size: 1.25rem;
            font-weight: 600;
            color: #1e293b;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .view-all-btn {
            color: #2c5aa0;
            text-decoration: none;
            font-weight: 500;
            font-size: 0.9rem;
            transition: color 0.3s ease;
        }

        .view-all-btn:hover {
            color: #1e3a8a;
        }

        /* Opportunity Cards */
        .opportunities-grid {
            display: grid;
            gap: 1rem;
        }

        .opportunity-card {
            border: 1px solid #e2e8f0;
            border-radius: 8px;
            padding: 1.5rem;
            transition: all 0.3s ease;
        }

        .opportunity-card:hover {
            border-color: #2c5aa0;
            box-shadow: 0 4px 15px rgba(44, 90, 160, 0.1);
        }

        .opportunity-header {
            display: flex;
            justify-content: space-between;
            align-items: start;
            margin-bottom: 1rem;
        }

        .opportunity-title {
            font-weight: 600;
            color: #1e293b;
            margin-bottom: 4px;
        }

        .opportunity-ngo {
            color: #64748b;
            font-size: 0.9rem;
        }

        .opportunity-tag {
            background: #e0f2fe;
            color: #0891b2;
            padding: 4px 8px;
            border-radius: 4px;
            font-size: 0.8rem;
        }

        .opportunity-meta {
            display: flex;
            gap: 1rem;
            margin-bottom: 1rem;
            font-size: 0.9rem;
            color: #64748b;
        }

        .opportunity-meta span {
            display: flex;
            align-items: center;
            gap: 4px;
        }

        .opportunity-description {
            color: #64748b;
            margin-bottom: 1rem;
            line-height: 1.5;
        }

        .opportunity-actions {
            display: flex;
            gap: 0.5rem;
        }

        .btn {
            padding: 8px 16px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 0.9rem;
            font-weight: 500;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }

        .btn-primary {
            background: #2c5aa0;
            color: white;
        }

        .btn-primary:hover {
            background: #1e3a8a;
        }

        .btn-outline {
            background: transparent;
            color: #2c5aa0;
            border: 1px solid #2c5aa0;
        }

        .btn-outline:hover {
            background: #2c5aa0;
            color: white;
        }

        /* Activity Feed */
        .activity-feed {
            display: flex;
            flex-direction: column;
            gap: 1rem;
        }

        .activity-item {
            display: flex;
            gap: 1rem;
            padding: 1rem;
            border-radius: 8px;
            background: #f8fafc;
        }

        .activity-icon {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 0.9rem;
            color: white;
            flex-shrink: 0;
        }

        .activity-content {
            flex: 1;
        }

        .activity-text {
            color: #374151;
            margin-bottom: 4px;
        }

        .activity-time {
            color: #9ca3af;
            font-size: 0.8rem;
        }

        /* Modal Styles */
        .modal-overlay {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
            display: flex;
            align-items: center;
            justify-content: center;
            z-index: 1000;
        }
        
        .modal-content {
            background: white;
            border-radius: 12px;
            max-width: 600px;
            max-height: 80vh;
            overflow-y: auto;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
        }
        
        .modal-header {
            padding: 1.5rem;
            border-bottom: 1px solid #e2e8f0;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .modal-close {
            background: none;
            border: none;
            font-size: 1.5rem;
            cursor: pointer;
            color: #64748b;
        }
        
        .modal-body {
            padding: 1.5rem;
        }
        
        .modal-body h3 {
            margin: 1rem 0 0.5rem 0;
            color: #1e293b;
        }
        
        .modal-body ul {
            margin: 0.5rem 0;
            padding-left: 1.5rem;
        }
        
        .modal-body li {
            margin: 0.25rem 0;
            color: #64748b;
        }
        
        .modal-footer {
            padding: 1.5rem;
            border-top: 1px solid #e2e8f0;
            display: flex;
            gap: 1rem;
            justify-content: flex-end;
        }

        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 3rem 1rem;
            color: #64748b;
        }

        .empty-state i {
            font-size: 3rem;
            margin-bottom: 1rem;
            opacity: 0.5;
        }

        /* Animations */
        @keyframes rotate {
            from { transform: rotate(0deg); }
            to { transform: rotate(360deg); }
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .header-content {
                padding: 0 1rem;
            }

            .main-container {
                grid-template-columns: 1fr;
                padding: 0 1rem;
                gap: 1rem;
            }

            .sidebar {
                position: static;
                order: 2;
            }

            .stats-grid {
                grid-template-columns: 1fr;
            }

            .opportunity-header {
                flex-direction: column;
                align-items: start;
                gap: 0.5rem;
            }

            .opportunity-actions {
                flex-direction: column;
            }

            .modal-content {
                max-width: 90%;
                margin: 1rem;
            }
        }
    </style>
</head>
<body>
    <!-- Header -->
    <header class="header">
        <div class="header-content">
            <div class="logo">
                <i class="fas fa-hands-helping"></i>
                NGO Connect
            </div>
            <div class="user-menu">
                <div class="user-info">
                    <div class="user-avatar">
                        <%= userName != null ? String.valueOf(userName.charAt(0)).toUpperCase() : "V" %>
                    </div>
                    <span>Welcome, <%= userName != null ? userName : "Volunteer" %>!</span>
                </div>
                <a href="LogoutServlet" class="logout-btn">
                    <i class="fas fa-sign-out-alt"></i> Logout
                </a>
            </div>
        </div>
    </header>

    <!-- Main Container -->
    <div class="main-container">
        <!-- Sidebar -->
        <aside class="sidebar">
            <ul class="sidebar-menu">
                <li><a href="#dashboard" class="active"><i class="fas fa-tachometer-alt"></i> Dashboard</a></li>
                <li><a href="#opportunities"><i class="fas fa-search"></i> Find Opportunities</a></li>
                <li><a href="#my-applications"><i class="fas fa-file-alt"></i> My Applications</a></li>
                <li><a href="#my-activities"><i class="fas fa-calendar-check"></i> My Activities</a></li>
                <li><a href="#profile"><i class="fas fa-user"></i> Profile</a></li>
                <li><a href="#certificates"><i class="fas fa-certificate"></i> Certificates</a></li>
                <li><a href="#settings"><i class="fas fa-cog"></i> Settings</a></li>
            </ul>
        </aside>

        <!-- Main Content -->
        <main class="main-content">
            <!-- Welcome Section -->
            <section class="welcome-section">
                <div class="welcome-content">
                    <h1>Welcome back, <%= userName != null ? userName : "Volunteer" %>!</h1>
                    <p>Ready to make a difference today? Explore new opportunities and continue your volunteering journey.</p>
                </div>
            </section>

            <!-- Stats Grid -->
            <section class="stats-grid">
                <div class="stat-card">
                    <div class="stat-icon primary">
                        <i class="fas fa-hand-holding-heart"></i>
                    </div>
                    <div class="stat-info">
                        <h3>12</h3>
                        <p>Volunteer Hours</p>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon success">
                        <i class="fas fa-check-circle"></i>
                    </div>
                    <div class="stat-info">
                        <h3>3</h3>
                        <p>Completed Activities</p>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon warning">
                        <i class="fas fa-clock"></i>
                    </div>
                    <div class="stat-info">
                        <h3>2</h3>
                        <p>Pending Applications</p>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon info">
                        <i class="fas fa-star"></i>
                    </div>
                    <div class="stat-info">
                        <h3>4.8</h3>
                        <p>Average Rating</p>
                    </div>
                </div>
            </section>

            <!-- Latest Opportunities -->
            <section class="content-section">
                <div class="section-header">
                    <h2 class="section-title">
                        <i class="fas fa-bullhorn"></i>
                        Latest Opportunities
                    </h2>
                    <a href="#opportunities" class="view-all-btn">View All</a>
                </div>
                <div class="opportunities-grid">
                    <div class="opportunity-card">
                        <div class="opportunity-header">
                            <div>
                                <h3 class="opportunity-title">Teaching Assistant for Underprivileged Children</h3>
                                <p class="opportunity-ngo">by Smile Foundation</p>
                            </div>
                            <span class="opportunity-tag">Education</span>
                        </div>
                        <div class="opportunity-meta">
                            <span><i class="fas fa-map-marker-alt"></i> Mumbai, Maharashtra</span>
                            <span><i class="fas fa-calendar"></i> Weekends</span>
                            <span><i class="fas fa-users"></i> 5 volunteers needed</span>
                        </div>
                        <p class="opportunity-description">
                            Help teach basic literacy and numeracy skills to children from underprivileged backgrounds. 
                            Make a direct impact on their educational journey.
                        </p>
                        <div class="opportunity-actions">
                            <a href="#" class="btn btn-primary">
                                <i class="fas fa-paper-plane"></i> Apply Now
                            </a>
                            <a href="#" class="btn btn-outline">
                                <i class="fas fa-info-circle"></i> Learn More
                            </a>
                        </div>
                    </div>

                    <div class="opportunity-card">
                        <div class="opportunity-header">
                            <div>
                                <h3 class="opportunity-title">Community Health Awareness Program</h3>
                                <p class="opportunity-ngo">by HealthCare NGO</p>
                            </div>
                            <span class="opportunity-tag">Healthcare</span>
                        </div>
                        <div class="opportunity-meta">
                            <span><i class="fas fa-map-marker-alt"></i> Delhi, NCR</span>
                            <span><i class="fas fa-calendar"></i> Flexible</span>
                            <span><i class="fas fa-users"></i> 8 volunteers needed</span>
                        </div>
                        <p class="opportunity-description">
                            Join our team to spread awareness about preventive healthcare measures in rural communities. 
                            Medical background preferred but not required.
                        </p>
                        <div class="opportunity-actions">
                            <a href="#" class="btn btn-primary">
                                <i class="fas fa-paper-plane"></i> Apply Now
                            </a>
                            <a href="#" class="btn btn-outline">
                                <i class="fas fa-info-circle"></i> Learn More
                            </a>
                        </div>
                    </div>
                </div>
            </section>

            <!-- Recent Activity -->
            <section class="content-section">
                <div class="section-header">
                    <h2 class="section-title">
                        <i class="fas fa-history"></i>
                        Recent Activity
                    </h2>
                </div>
                <div class="activity-feed">
                    <div class="activity-item">
                        <div class="activity-icon success">
                            <i class="fas fa-check"></i>
                        </div>
                        <div class="activity-content">
                            <p class="activity-text">Your application for "Tree Plantation Drive" was accepted!</p>
                            <p class="activity-time">2 hours ago</p>
                        </div>
                    </div>
                    <div class="activity-item">
                        <div class="activity-icon primary">
                            <i class="fas fa-paper-plane"></i>
                        </div>
                        <div class="activity-content">
                            <p class="activity-text">You applied for "Food Distribution Program"</p>
                            <p class="activity-time">1 day ago</p>
                        </div>
                    </div>
                    <div class="activity-item">
                        <div class="activity-icon info">
                            <i class="fas fa-star"></i>
                        </div>
                        <div class="activity-content">
                            <p class="activity-text">You received a 5-star rating from Green Earth Foundation</p>
                            <p class="activity-time">3 days ago</p>
                        </div>
                    </div>
                </div>
            </section>
        </main>
    </div>

    <script>
        // Sidebar navigation
        document.querySelectorAll('.sidebar-menu a').forEach(link => {
            link.addEventListener('click', function(e) {
                e.preventDefault();
                
                // Remove active class from all links
                document.querySelectorAll('.sidebar-menu a').forEach(l => 
                    l.classList.remove('active'));
                
                // Add active class to clicked link
                this.classList.add('active');
                
                // Here you can add logic to show/hide different sections
                // For now, we'll just prevent the default behavior
            });
        });

        // Apply Now button functionality
        document.querySelectorAll('.btn-primary').forEach(button => {
            button.addEventListener('click', function(e) {
                e.preventDefault();
                
                // Here you can add logic to handle application submission
                alert('Application submitted successfully!');
                
                // Update the button text to show it's submitted
                this.innerHTML = '<i class="fas fa-check"></i> Applied';
                this.style.background = '#16a34a';
                this.disabled = true;
            });
        });

        // Learn More button functionality
        document.querySelectorAll('.btn-outline').forEach(button => {
            button.addEventListener('click', function(e) {
                e.preventDefault();
                
                // Get the opportunity card that contains this button
                const opportunityCard = this.closest('.opportunity-card');
                const opportunityTitle = opportunityCard.querySelector('.opportunity-title').textContent;
                const opportunityNgo = opportunityCard.querySelector('.opportunity-ngo').textContent;
                
                // Create a modal to show detailed information
                createModal(opportunityTitle, opportunityNgo, opportunityCard);
            });
        });

        // Function to create and show modal with opportunity details
        function createModal(title, ngo, card) {
            // Create modal HTML
            const modal = document.createElement('div');
            modal.className = 'modal-overlay';
            modal.innerHTML = `
                <div class="modal-content">
                    <div class="modal-header">
                        <h2>${title}</h2>
                        <button class="modal-close">&times;</button>
                    </div>
                    <div class="modal-body">
                        <p><strong>Organization:</strong> ${ngo}</p>
                        <p><strong>Location:</strong> ${card.querySelector('.opportunity-meta span:first-child').textContent}</p>
                        <p><strong>Schedule:</strong> ${card.querySelector('.opportunity-meta span:nth-child(2)').textContent}</p>
                        <p><strong>Volunteers Needed:</strong> ${card.querySelector('.opportunity-meta span:nth-child(3)').textContent}</p>
                        <h3>Description</h3>
                        <p>${card.querySelector('.opportunity-description').textContent}</p>
                        <h3>Requirements</h3>
                        <ul>
                            <li>Must be 18 years or older</li>
                            <li>Commitment for minimum duration required</li>
                            <li>Background verification may be required</li>
                            <li>Specific skills as mentioned in description</li>
                            <li>Valid ID proof for registration</li>
                        </ul>
                        <h3>What You'll Gain</h3>
                        <ul>
                            <li>Volunteer experience certificate</li>
                            <li>Skills development opportunities</li>
                            <li>Networking with like-minded individuals</li>
                            <li>Personal satisfaction from helping others</li>
                            <li>Community impact and social awareness</li>
                        </ul>
                        <h3>Application Process</h3>
                        <ul>
                            <li>Submit online application form</li>
                            <li>Attend orientation session</li>
                            <li>Complete required training (if applicable)</li>
                            <li>Begin volunteering activities</li>
                        </ul>
                    </div>
                    <div class="modal-footer">
                        <button class="btn btn-primary modal-apply">Apply Now</button>
                        <button class="btn btn-outline modal-contact">Contact Organization</button>
                    </div>
                </div>
            `;
            
            document.body.appendChild(modal);
            
            // Handle modal close
            modal.querySelector('.modal-close').addEventListener('click', () => {
                document.body.removeChild(modal);
            });
            
            // Close modal when clicking overlay
            modal.addEventListener('click', (e) => {
                if (e.target === modal) {
                    document.body.removeChild(modal);
                }
            });

            // Handle escape key
            const handleEscape = (e) => {
                if (e.key === 'Escape') {
                    document.body.removeChild(modal);
                    document.removeEventListener('keydown', handleEscape);
                }
            };
            document.addEventListener('keydown', handleEscape);
            
            // Handle modal buttons
            modal.querySelector('.modal-apply').addEventListener('click', () => {
                alert('Application submitted successfully!');
                document.body.removeChild(modal);
                
                // Update the original Apply Now button
                const originalApplyBtn = card.querySelector('.btn-primary');
                originalApplyBtn.innerHTML = '<i class="fas fa-check"></i> Applied';
                originalApplyBtn.style.background = '#16a34a';
                originalApplyBtn.disabled = true;
            });
            
            modal.querySelector('.modal-contact').addEventListener('click', () => {
                const contactInfo = getContactInfo(ngo);
                alert(`Contact Information:\n\n${contactInfo}`);
            });
        }

        // Function to get contact information based on NGO
        function getContactInfo(ngo) {
            const contacts = {
                'by Smile Foundation': 'Email: contact@smilefoundation.org\nPhone: +91-11-4353-7800\nWebsite: www.smilefoundation.org',
                'by HealthCare NGO': 'Email: info@healthcarengo.org\nPhone: +91-11-2345-6789\nWebsite: www.healthcarengo.org'
            };
            
            return contacts[ngo] || 'Email: info@organization.org\nPhone: +91-XXXXXXXXXX\nWebsite: www.organization.org';
        }

        // Auto-refresh stats (simulation)
        function updateStats() {
            // This would typically fetch real data from your server
            console.log('Stats updated');
        }

        // Refresh stats every 5 minutes
        setInterval(updateStats, 300000);

        // Welcome animation
        document.addEventListener('DOMContentLoaded', function() {
            const welcomeSection = document.querySelector('.welcome-section');
            welcomeSection.style.opacity = '0';
            welcomeSection.style.transform = 'translateY(20px)';
            
            setTimeout(() => {
                welcomeSection.style.transition = 'all 0.8s ease';
                welcomeSection.style.opacity = '1';
                welcomeSection.style.transform = 'translateY(0)';
            }, 100);
        });
    </script>
</body>
</html>