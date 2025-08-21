package com.ngoconnect.servlet;

import com.ngoconnect.util.DatabaseConnection;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.time.LocalDateTime;

@WebServlet("/LogoutServlet")
public class LogoutServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        processLogout(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        processLogout(request, response);
    }
    
    private void processLogout(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        
        if (session != null) {
            try {
                // Update last logout time in database
                updateLastLogoutTime(session);
                
                // Log the logout activity
                logLogoutActivity(session, request);
                
                // Invalidate the session
                session.invalidate();
                
            } catch (Exception e) {
                // Log the error but continue with logout
                System.err.println("Error during logout process: " + e.getMessage());
                e.printStackTrace();
                
                // Still invalidate session even if database update fails
                session.invalidate();
            }
        }
        
        // Clear any cookies if you're using them
        clearAuthenticationCookies(response);
        
        // Redirect to login page with logout success message
        response.sendRedirect("login.jsp?logout=success");
    }
    
    /**
     * Update the last logout time in the database
     */
    private void updateLastLogoutTime(HttpSession session) throws SQLException {
        Object volunteerObj = session.getAttribute("volunteer");
        Object ngoObj = session.getAttribute("ngo");
        
        try (Connection conn = DatabaseConnection.getConnection()) {
            if (volunteerObj != null) {
                // Update volunteer's last logout time
                com.ngoconnect.model.Volunteer volunteer = (com.ngoconnect.model.Volunteer) volunteerObj;
                String updateQuery = "UPDATE volunteers SET last_logout = CURRENT_TIMESTAMP WHERE volunteer_id = ?";
                try (PreparedStatement ps = conn.prepareStatement(updateQuery)) {
                    ps.setInt(1, volunteer.getVolunteerId());
                    ps.executeUpdate();
                }
            } else if (ngoObj != null) {
                // Update NGO's last logout time
                com.ngoconnect.model.NGO ngo = (com.ngoconnect.model.NGO) ngoObj;
                String updateQuery = "UPDATE ngos SET last_logout = CURRENT_TIMESTAMP WHERE ngo_id = ?";
                try (PreparedStatement ps = conn.prepareStatement(updateQuery)) {
                    ps.setInt(1, ngo.getNgoId());
                    ps.executeUpdate();
                }
            }
        }
    }
    
    /**
     * Log logout activity for audit purposes
     */
    private void logLogoutActivity(HttpSession session, HttpServletRequest request) {
        try (Connection conn = DatabaseConnection.getConnection()) {
            Object volunteerObj = session.getAttribute("volunteer");
            Object ngoObj = session.getAttribute("ngo");
            
            String userType = "";
            int userId = 0;
            String userEmail = "";
            
            if (volunteerObj != null) {
                com.ngoconnect.model.Volunteer volunteer = (com.ngoconnect.model.Volunteer) volunteerObj;
                userType = "volunteer";
                userId = volunteer.getVolunteerId();
                userEmail = volunteer.getEmail();
            } else if (ngoObj != null) {
                com.ngoconnect.model.NGO ngo = (com.ngoconnect.model.NGO) ngoObj;
                userType = "ngo";
                userId = ngo.getNgoId();
                userEmail = ngo.getEmail();
            }
            
            if (!userType.isEmpty()) {
                // Insert into activity log table (create this table if it doesn't exist)
                String logQuery = "INSERT INTO user_activity_log (user_type, user_id, user_email, activity_type, " +
                                "ip_address, user_agent, created_at) VALUES (?, ?, ?, ?, ?, ?, CURRENT_TIMESTAMP)";
                
                try (PreparedStatement ps = conn.prepareStatement(logQuery)) {
                    ps.setString(1, userType);
                    ps.setInt(2, userId);
                    ps.setString(3, userEmail);
                    ps.setString(4, "logout");
                    ps.setString(5, getClientIpAddress(request));
                    ps.setString(6, request.getHeader("User-Agent"));
                    ps.executeUpdate();
                } catch (SQLException e) {
                    // Table might not exist, that's okay for now
                    System.out.println("Activity logging skipped: " + e.getMessage());
                }
            }
            
        } catch (Exception e) {
            // Don't throw exception for logging failures
            System.err.println("Failed to log logout activity: " + e.getMessage());
        }
    }
    
    /**
     * Clear authentication cookies if any
     */
    private void clearAuthenticationCookies(HttpServletResponse response) {
        // Clear remember me cookie if it exists
        Cookie rememberMeCookie = new Cookie("rememberMe", "");
        rememberMeCookie.setMaxAge(0);
        rememberMeCookie.setPath("/");
        rememberMeCookie.setHttpOnly(true);
        response.addCookie(rememberMeCookie);
        
        // Clear any other authentication cookies
        Cookie authCookie = new Cookie("authToken", "");
        authCookie.setMaxAge(0);
        authCookie.setPath("/");
        authCookie.setHttpOnly(true);
        response.addCookie(authCookie);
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