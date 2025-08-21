<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>NGO Connect - Empowering Communities Through Volunteering</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            line-height: 1.6;
            color: #333;
            overflow-x: hidden;
        }

        /* Header Styles */
        .header {
            background: linear-gradient(135deg, #2c5aa0 0%, #1e3a8a 100%);
            padding: 1rem 0;
            position: fixed;
            width: 100%;
            top: 0;
            z-index: 1000;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        .nav-container {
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
            color: white;
            font-size: 1.5rem;
            font-weight: bold;
            text-decoration: none;
        }

        .logo i {
            margin-right: 0.5rem;
            font-size: 2rem;
            color: #fbbf24;
        }

        .nav-menu {
            display: flex;
            list-style: none;
            gap: 2rem;
        }

        .nav-menu a {
            color: white;
            text-decoration: none;
            transition: color 0.3s ease;
            font-weight: 500;
        }

        .nav-menu a:hover {
            color: #fbbf24;
        }

        .auth-buttons {
            display: flex;
            gap: 1rem;
        }

        .btn {
            padding: 0.5rem 1.5rem;
            border: none;
            border-radius: 25px;
            cursor: pointer;
            font-weight: 500;
            text-decoration: none;
            display: inline-block;
            transition: all 0.3s ease;
        }

        .btn-login {
            background: transparent;
            color: white;
            border: 2px solid white;
        }

        .btn-login:hover {
            background: white;
            color: #2c5aa0;
        }

        .btn-register {
            background: #fbbf24;
            color: #1e3a8a;
        }

        .btn-register:hover {
            background: #f59e0b;
            transform: translateY(-2px);
        }

        /* Hero Section */
        .hero {
            background: linear-gradient(135deg, rgba(44, 90, 160, 0.9), rgba(30, 58, 138, 0.9)), url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1200 600"><rect fill="%23e5e7eb" width="1200" height="600"/><g fill="%23374151" opacity="0.1"><circle cx="300" cy="150" r="50"/><circle cx="900" cy="450" r="40"/><rect x="100" y="400" width="80" height="60" rx="10"/><rect x="1000" y="100" width="100" height="80" rx="15"/></g></svg>');
            background-size: cover;
            background-position: center;
            height: 100vh;
            display: flex;
            align-items: center;
            text-align: center;
            color: white;
            margin-top: 80px;
        }

        .hero-content {
            max-width: 800px;
            margin: 0 auto;
            padding: 0 2rem;
        }

        .hero h1 {
            font-size: 3.5rem;
            margin-bottom: 1rem;
            animation: fadeInUp 1s ease;
        }

        .hero p {
            font-size: 1.3rem;
            margin-bottom: 2rem;
            opacity: 0.9;
            animation: fadeInUp 1s ease 0.2s both;
        }

        .hero-buttons {
            display: flex;
            gap: 1rem;
            justify-content: center;
            flex-wrap: wrap;
            animation: fadeInUp 1s ease 0.4s both;
        }

        .btn-primary {
            background: #fbbf24;
            color: #1e3a8a;
            padding: 1rem 2rem;
            font-size: 1.1rem;
            border-radius: 30px;
        }

        .btn-secondary {
            background: transparent;
            color: white;
            border: 2px solid white;
            padding: 1rem 2rem;
            font-size: 1.1rem;
            border-radius: 30px;
        }

        .btn-secondary:hover {
            background: white;
            color: #2c5aa0;
        }

        /* Features Section */
        .features {
            padding: 5rem 0;
            background: #f8fafc;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 2rem;
        }

        .section-title {
            text-align: center;
            font-size: 2.5rem;
            margin-bottom: 3rem;
            color: #1e3a8a;
        }

        .features-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 2rem;
        }

        .feature-card {
            background: white;
            padding: 2rem;
            border-radius: 15px;
            text-align: center;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .feature-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 50px rgba(0,0,0,0.15);
        }

        .feature-icon {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, #2c5aa0, #1e3a8a);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 1rem;
            color: white;
            font-size: 2rem;
        }

        .feature-card h3 {
            font-size: 1.5rem;
            margin-bottom: 1rem;
            color: #1e3a8a;
        }

        /* How It Works Section */
        .how-it-works {
            padding: 5rem 0;
            background: white;
        }

        .steps-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 2rem;
            margin-top: 3rem;
        }

        .step {
            text-align: center;
            position: relative;
        }

        .step-number {
            width: 60px;
            height: 60px;
            background: #fbbf24;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 1rem;
            font-size: 1.5rem;
            font-weight: bold;
            color: #1e3a8a;
        }

        .step h3 {
            font-size: 1.3rem;
            margin-bottom: 1rem;
            color: #1e3a8a;
        }

        /* Impact Section */
        .impact {
            padding: 5rem 0;
            background: linear-gradient(135deg, #1e3a8a, #2c5aa0);
            color: white;
            text-align: center;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 2rem;
            margin-top: 3rem;
        }

        .stat-item {
            text-align: center;
        }

        .stat-number {
            font-size: 3rem;
            font-weight: bold;
            color: #fbbf24;
            display: block;
        }

        .stat-label {
            font-size: 1.1rem;
            opacity: 0.9;
        }

        /* NGO Showcase */
        .ngo-showcase {
            padding: 5rem 0;
            background: #f8fafc;
        }

        .ngo-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 2rem;
            margin-top: 3rem;
        }

        .ngo-card {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            transition: transform 0.3s ease;
        }

        .ngo-card:hover {
            transform: translateY(-5px);
        }

        .ngo-image {
            height: 200px;
            background: linear-gradient(45deg, #e5e7eb, #d1d5db);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 3rem;
            color: #6b7280;
        }

        .ngo-content {
            padding: 1.5rem;
        }

        .ngo-card h3 {
            font-size: 1.3rem;
            margin-bottom: 0.5rem;
            color: #1e3a8a;
        }

        .ngo-category {
            background: #fbbf24;
            color: #1e3a8a;
            padding: 0.25rem 0.75rem;
            border-radius: 15px;
            font-size: 0.8rem;
            font-weight: 500;
            display: inline-block;
            margin-top: 1rem;
        }

        /* CTA Section */
        .cta {
            padding: 5rem 0;
            background: #fbbf24;
            text-align: center;
        }

        .cta h2 {
            font-size: 2.5rem;
            margin-bottom: 1rem;
            color: #1e3a8a;
        }

        .cta p {
            font-size: 1.2rem;
            margin-bottom: 2rem;
            color: #1e3a8a;
            opacity: 0.8;
        }

        .btn-cta {
            background: #1e3a8a;
            color: white;
            padding: 1rem 2rem;
            font-size: 1.1rem;
            border-radius: 30px;
        }

        .btn-cta:hover {
            background: #2c5aa0;
            transform: translateY(-2px);
        }

        /* Footer */
        .footer {
            background: #1e3a8a;
            color: white;
            padding: 3rem 0 1rem;
        }

        .footer-content {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 2rem;
            margin-bottom: 2rem;
        }

        .footer-section h3 {
            margin-bottom: 1rem;
            color: #fbbf24;
        }

        .footer-section a {
            color: white;
            text-decoration: none;
            display: block;
            margin-bottom: 0.5rem;
            transition: color 0.3s ease;
        }

        .footer-section a:hover {
            color: #fbbf24;
        }

        .footer-bottom {
            text-align: center;
            padding-top: 2rem;
            border-top: 1px solid #374151;
            opacity: 0.8;
        }

        .social-links {
            display: flex;
            gap: 1rem;
            justify-content: center;
            margin-bottom: 1rem;
        }

        .social-links a {
            width: 40px;
            height: 40px;
            background: #374151;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 1.2rem;
            transition: background 0.3s ease;
        }

        .social-links a:hover {
            background: #fbbf24;
            color: #1e3a8a;
        }

        /* Animations */
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .nav-menu {
                display: none;
            }

            .hero h1 {
                font-size: 2.5rem;
            }

            .hero-buttons {
                flex-direction: column;
                align-items: center;
            }

            .section-title {
                font-size: 2rem;
            }

            .stats-grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width: 480px) {
            .hero h1 {
                font-size: 2rem;
            }

            .hero p {
                font-size: 1.1rem;
            }

            .stats-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <!-- Header -->
    <header class="header">
        <nav class="nav-container">
            <a href="#" class="logo">
                <i class="fas fa-hands-helping"></i>
                NGO Connect
            </a>
            <ul class="nav-menu">
                <li><a href="#home">Home</a></li>
                <li><a href="#about">About</a></li>
                <li><a href="#ngos">NGOs</a></li>
                <li><a href="#volunteers">Volunteers</a></li>
                <li><a href="#contact">Contact</a></li>
            </ul>
            <div class="auth-buttons">
                <a href="login.jsp" class="btn btn-login">Login</a>
                <a href="register.jsp" class="btn btn-register">Register</a>
            </div>
        </nav>
    </header>

    <!-- Hero Section -->
    <section class="hero" id="home">
        <div class="hero-content">
            <h1>Connect. Volunteer. Transform.</h1>
            <p>Bridge the gap between passionate volunteers and meaningful NGO opportunities. Together, we can create lasting change in our communities.</p>
            <div class="hero-buttons">
                <a href="register.jsp" class="btn btn-primary">Become a Volunteer</a>
                <a href="ngo-registration.jsp" class="btn btn-secondary">Register Your NGO</a>
            </div>
        </div>
    </section>

    <!-- Features Section -->
    <section class="features" id="about">
        <div class="container">
            <h2 class="section-title">Why Choose NGO Connect?</h2>
            <div class="features-grid">
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-search"></i>
                    </div>
                    <h3>Easy Discovery</h3>
                    <p>Find NGOs and volunteer opportunities that match your interests, skills, and location with our advanced search and filtering system.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-handshake"></i>
                    </div>
                    <h3>Seamless Matching</h3>
                    <p>Our intelligent matching algorithm connects volunteers with NGOs based on skills, availability, and cause preferences.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-chart-line"></i>
                    </div>
                    <h3>Impact Tracking</h3>
                    <p>Monitor your volunteer hours, track your contributions, and see the real impact you're making in your community.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-users"></i>
                    </div>
                    <h3>Community Building</h3>
                    <p>Join a vibrant community of like-minded volunteers and NGOs working together for positive social change.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-mobile-alt"></i>
                    </div>
                    <h3>Mobile Friendly</h3>
                    <p>Access opportunities, communicate with NGOs, and manage your volunteer schedule anytime, anywhere on any device.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-shield-alt"></i>
                    </div>
                    <h3>Verified Organizations</h3>
                    <p>All NGOs undergo thorough verification to ensure legitimacy and transparency in their operations and impact.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- How It Works Section -->
    <section class="how-it-works">
        <div class="container">
            <h2 class="section-title">How It Works</h2>
            <div class="steps-container">
                <div class="step">
                    <div class="step-number">1</div>
                    <h3>Sign Up</h3>
                    <p>Create your profile as a volunteer or register your NGO with detailed information about your cause and needs.</p>
                </div>
                <div class="step">
                    <div class="step-number">2</div>
                    <h3>Browse & Match</h3>
                    <p>Explore opportunities or volunteers that align with your goals using our smart matching system.</p>
                </div>
                <div class="step">
                    <div class="step-number">3</div>
                    <h3>Connect</h3>
                    <p>Reach out to potential matches through our secure messaging system and plan your collaboration.</p>
                </div>
                <div class="step">
                    <div class="step-number">4</div>
                    <h3>Make Impact</h3>
                    <p>Start volunteering, track your progress, and see the positive changes you're creating in the community.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Impact Section -->
    <section class="impact">
        <div class="container">
            <h2 class="section-title">Our Impact</h2>
            <div class="stats-grid">
                <div class="stat-item">
                    <span class="stat-number">50,000+</span>
                    <span class="stat-label">Active Volunteers</span>
                </div>
                <div class="stat-item">
                    <span class="stat-number">2,500+</span>
                    <span class="stat-label">Registered NGOs</span>
                </div>
                <div class="stat-item">
                    <span class="stat-number">1M+</span>
                    <span class="stat-label">Volunteer Hours</span>
                </div>
                <div class="stat-item">
                    <span class="stat-number">500+</span>
                    <span class="stat-label">Cities Covered</span>
                </div>
            </div>
        </div>
    </section>

    <!-- NGO Showcase Section -->
    <section class="ngo-showcase" id="ngos">
        <div class="container">
            <h2 class="section-title">Featured NGOs</h2>
            <div class="ngo-grid">
                <div class="ngo-card">
                    <div class="ngo-image">
                        <i class="fas fa-graduation-cap"></i>
                    </div>
                    <div class="ngo-content">
                        <h3>Education For All</h3>
                        <p>Providing quality education to underprivileged children in rural areas through dedicated teachers and resources.</p>
                        <span class="ngo-category">Education</span>
                    </div>
                </div>
                <div class="ngo-card">
                    <div class="ngo-image">
                        <i class="fas fa-leaf"></i>
                    </div>
                    <div class="ngo-content">
                        <h3>Green Earth Initiative</h3>
                        <p>Environmental conservation through tree plantation, waste management, and sustainable living awareness campaigns.</p>
                        <span class="ngo-category">Environment</span>
                    </div>
                </div>
                <div class="ngo-card">
                    <div class="ngo-image">
                        <i class="fas fa-heartbeat"></i>
                    </div>
                    <div class="ngo-content">
                        <h3>Health Care Foundation</h3>
                        <p>Delivering essential healthcare services and medical aid to communities lacking proper medical facilities.</p>
                        <span class="ngo-category">Healthcare</span>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Call to Action Section -->
    <section class="cta">
        <div class="container">
            <h2>Ready to Make a Difference?</h2>
            <p>Join thousands of volunteers and NGOs already creating positive change in communities worldwide.</p>
            <a href="register.jsp" class="btn btn-cta">Get Started Today</a>
        </div>
    </section>

    <!-- Footer -->
    <footer class="footer" id="contact">
        <div class="container">
            <div class="footer-content">
                <div class="footer-section">
                    <h3>NGO Connect</h3>
                    <p>Empowering communities through meaningful volunteer connections. Together, we create lasting positive change.</p>
                    <div class="social-links">
                        <a href="#"><i class="fab fa-facebook-f"></i></a>
                        <a href="#"><i class="fab fa-twitter"></i></a>
                        <a href="#"><i class="fab fa-linkedin-in"></i></a>
                        <a href="#"><i class="fab fa-instagram"></i></a>
                    </div>
                </div>
                <div class="footer-section">
                    <h3>For Volunteers</h3>
                    <a href="volunteer-registration.jsp">Register as Volunteer</a>
                    <a href="browse-opportunities.jsp">Browse Opportunities</a>
                    <a href="volunteer-dashboard.jsp">Volunteer Dashboard</a>
                    <a href="impact-tracker.jsp">Track Your Impact</a>
                </div>
                <div class="footer-section">
                    <h3>For NGOs</h3>
                    <a href="ngo-registration.jsp">Register Your NGO</a>
                    <a href="post-opportunities.jsp">Post Opportunities</a>
                    <a href="ngo-dashboard.jsp">NGO Dashboard</a>
                    <a href="volunteer-management.jsp">Manage Volunteers</a>
                </div>
                <div class="footer-section">
                    <h3>Support</h3>
                    <a href="help-center.jsp">Help Center</a>
                    <a href="contact.jsp">Contact Us</a>
                    <a href="privacy-policy.jsp">Privacy Policy</a>
                    <a href="terms-of-service.jsp">Terms of Service</a>
                </div>
            </div>
            <div class="footer-bottom">
                <p>&copy; <%= new java.util.Date().getYear() + 1900 %> NGO Connect. All rights reserved. Made with ❤️ for a better world.</p>
            </div>
        </div>
    </footer>

    <script>
        // Smooth scrolling for navigation links
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function (e) {
                e.preventDefault();
                const target = document.querySelector(this.getAttribute('href'));
                if (target) {
                    target.scrollIntoView({
                        behavior: 'smooth',
                        block: 'start'
                    });
                }
            });
        });

        // Counter animation for stats
        function animateCounters() {
            const counters = document.querySelectorAll('.stat-number');
            const speed = 200;

            counters.forEach(counter => {
                const target = parseInt(counter.textContent.replace(/[^0-9]/g, ''));
                const increment = target / speed;
                let count = 0;

                const updateCounter = () => {
                    if (count < target) {
                        count += increment;
                        counter.textContent = Math.ceil(count).toLocaleString() + (counter.textContent.includes('+') ? '+' : '');
                        setTimeout(updateCounter, 1);
                    } else {
                        counter.textContent = target.toLocaleString() + (counter.textContent.includes('+') ? '+' : '');
                    }
                };

                updateCounter();
            });
        }

        // Trigger counter animation when the impact section is visible
        const impactSection = document.querySelector('.impact');
        const observer = new IntersectionObserver((entries) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    animateCounters();
                    observer.unobserve(entry.target);
                }
            });
        });

        observer.observe(impactSection);

        // Add scroll effect to header
        window.addEventListener('scroll', () => {
            const header = document.querySelector('.header');
            if (window.scrollY > 100) {
                header.style.background = 'linear-gradient(135deg, rgba(44, 90, 160, 0.95) 0%, rgba(30, 58, 138, 0.95) 100%)';
                header.style.backdropFilter = 'blur(10px)';
            } else {
                header.style.background = 'linear-gradient(135deg, #2c5aa0 0%, #1e3a8a 100%)';
                header.style.backdropFilter = 'none';
            }
        });
    </script>
</body>
</html>