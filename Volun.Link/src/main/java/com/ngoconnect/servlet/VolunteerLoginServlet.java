package com.ngoconnect.servlet;

import com.ngoconnect.util.DatabaseConnection;
import com.ngoconnect.util.PasswordUtils;
import com.ngoconnect.model.Volunteer;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/VolunteerLoginServlet")
public class VolunteerLoginServlet extends HttpServlet {
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String rememberMe = request.getParameter("rememberMe");
        
        // Basic validation
        if (email == null || email.trim().isEmpty() || password == null || password.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Email and password are required.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }
        
        try (Connection conn = DatabaseConnection.getConnection()) {
            String query = "SELECT * FROM volunteers WHERE email = ? AND is_active = true";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setString(1, email.trim().toLowerCase());
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                String storedHash = rs.getString("password_hash");
                
                // Verify password
                if (PasswordUtils.verifyPassword(password, storedHash)) {
                    // Create Volunteer object
                    Volunteer volunteer = new Volunteer();
                    volunteer.setVolunteerId(rs.getInt("volunteer_id"));
                    volunteer.setFirstName(rs.getString("first_name"));
                    volunteer.setLastName(rs.getString("last_name"));
                    volunteer.setEmail(rs.getString("email"));
                    volunteer.setPhone(rs.getString("phone"));
                    volunteer.setCity(rs.getString("city"));
                    volunteer.setState(rs.getString("state"));
                    volunteer.setInterests(rs.getString("interests"));
                    volunteer.setSkills(rs.getString("skills"));
                    volunteer.setAvailability(rs.getString("availability"));
                    volunteer.setProfileImage(rs.getString("profile_image"));
                    volunteer.setActive(rs.getBoolean("is_active"));
                    volunteer.setEmailVerified(rs.getBoolean("email_verified"));
                    volunteer.setCreatedAt(rs.getTimestamp("created_at"));
                    volunteer.setUpdatedAt(rs.getTimestamp("updated_at"));
                    volunteer.setLastLogin(rs.getTimestamp("last_login"));
                    
                    // Update last login time
                    updateLastLogin(conn, volunteer.getVolunteerId());
                    
                    // Create session
                    HttpSession session = request.getSession();
                    session.setAttribute("volunteer", volunteer);
                    session.setAttribute("userType", "volunteer");
                    session.setAttribute("userName", volunteer.getFirstName() + " " + volunteer.getLastName());
                    session.setAttribute("userEmail", volunteer.getEmail());
                    session.setAttribute("userId", volunteer.getVolunteerId());
                    
                    // Set session timeout (30 minutes)
                    session.setMaxInactiveInterval(30 * 60);
                    
                    // Handle remember me functionality
                    if ("on".equals(rememberMe)) {
                        // Create remember me cookie (valid for 30 days)
                        Cookie rememberMeCookie = new Cookie("rememberMe", volunteer.getEmail());
                        rememberMeCookie.setMaxAge(30 * 24 * 60 * 60); // 30 days
                        rememberMeCookie.setPath("/");
                        rememberMeCookie.setHttpOnly(true);
                        response.addCookie(rememberMeCookie);
                    }
                    
                    // Log successful login
                    logLoginActivity(conn, volunteer, request, "success");
                    
                    // Redirect to volunteer dashboard
                    response.sendRedirect("volunteer-dashboard.jsp");
                    
                } else {
                    // Log failed login attempt
                    logFailedLoginAttempt(conn, email, request);
                    
                    request.setAttribute("errorMessage", "Invalid email or password.");
                    request.getRequestDispatcher("login.jsp").forward(request, response);
                }
            } else {
                // Log failed login attempt
                logFailedLoginAttempt(conn, email, request);
                
                request.setAttribute("errorMessage", "Account not found or inactive.");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Database error. Please try again later.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Server error: " + e.getMessage());
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
    
    /**
     * Update the last login timestamp for the volunteer
     */
    private void updateLastLogin(Connection conn, int volunteerId) throws SQLException {
        String updateQuery = "UPDATE volunteers SET last_login = CURRENT_TIMESTAMP WHERE volunteer_id = ?";
        try (PreparedStatement ps = conn.prepareStatement(updateQuery)) {
            ps.setInt(1, volunteerId);
            ps.executeUpdate();
        }
    }
    
    /**
     * Log successful login activity
     */
    private void logLoginActivity(Connection conn, Volunteer volunteer, HttpServletRequest request, String status) {
        try {
            String logQuery = "INSERT INTO user_activity_log (user_type, user_id, user_email, activity_type, " +
                            "ip_address, user_agent, status, created_at) VALUES (?, ?, ?, ?, ?, ?, ?, CURRENT_TIMESTAMP)";
            
            try (PreparedStatement ps = conn.prepareStatement(logQuery)) {
                ps.setString(1, "volunteer");
                ps.setInt(2, volunteer.getVolunteerId());
                ps.setString(3, volunteer.getEmail());
                ps.setString(4, "login");
                ps.setString(5, getClientIpAddress(request));
                ps.setString(6, request.getHeader("User-Agent"));
                ps.setString(7, status);
                ps.executeUpdate();
            }
        } catch (SQLException e) {
            // Don't throw exception for logging failures
            System.err.println("Failed to log login activity: " + e.getMessage());
        }
    }
    
    /**
     * Log failed login attempts for security monitoring
     */
    private void logFailedLoginAttempt(Connection conn, String email, HttpServletRequest request) {
        try {
            String logQuery = "INSERT INTO user_activity_log (user_type, user_email, activity_type, " +
                            "ip_address, user_agent, status, created_at) VALUES (?, ?, ?, ?, ?, ?, CURRENT_TIMESTAMP)";
            
            try (PreparedStatement ps = conn.prepareStatement(logQuery)) {
                ps.setString(1, "volunteer");
                ps.setString(2, email);
                ps.setString(3, "login");
                ps.setString(4, getClientIpAddress(request));
                ps.setString(5, request.getHeader("User-Agent"));
                ps.setString(6, "failed");
                ps.executeUpdate();
            }
        } catch (SQLException e) {
            // Don't throw exception for logging failures
            System.err.println("Failed to log failed login attempt: " + e.getMessage());
        }
    }
    
    /**
     * Get client's real IP address
     */
    private String getClientIpAddress(HttpServletRequest request) {
        String xForwardedFor = request.getHeader("X-Forwarded-For");
        if (xForwardedFor != null && !xForwardedFor.isEmpty()) {
            return xForwardedFor.split(",")[0].trim();
        }
        
        String xRealIP = request.getHeader("X-Real-IP");
        if (xRealIP != null && !xRealIP.isEmpty()) {
            return xRealIP;
        }
        
        return request.getRemoteAddr();
    }
}