package com.ngoconnect.servlet;

import com.ngoconnect.util.DatabaseConnection;
import com.ngoconnect.util.EmailService;
import com.ngoconnect.util.PasswordUtils;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import java.time.LocalDateTime;
import java.util.Random;
import java.util.UUID;
import com.google.gson.JsonObject;

@WebServlet("/ForgotPasswordServlet")
public class ForgotPasswordServlet extends HttpServlet {
    
    private static final int CODE_EXPIRY_MINUTES = 15;
    private static final int MAX_ATTEMPTS = 5;
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        
        String action = request.getParameter("action");
        JsonObject jsonResponse = new JsonObject();
        
        try {
            switch (action) {
                case "sendCode":
                    handleSendCode(request, jsonResponse);
                    break;
                case "verifyCode":
                    handleVerifyCode(request, jsonResponse);
                    break;
                case "resetPassword":
                    handleResetPassword(request, jsonResponse);
                    break;
                default:
                    jsonResponse.addProperty("success", false);
                    jsonResponse.addProperty("message", "Invalid action");
            }
        } catch (Exception e) {
            e.printStackTrace();
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Server error: " + e.getMessage());
        }
        
        PrintWriter out = response.getWriter();
        out.print(jsonResponse.toString());
        out.flush();
    }
    
    private void handleSendCode(HttpServletRequest request, JsonObject jsonResponse) throws SQLException {
        String email = request.getParameter("email");
        
        if (email == null || email.trim().isEmpty()) {
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Email is required");
            return;
        }
        
        email = email.trim().toLowerCase();
        
        try (Connection conn = DatabaseConnection.getConnection()) {
            // Check if email exists in volunteers or ngos table
            String userType = findUserByEmail(conn, email);
            if (userType == null) {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "Email address not found");
                return;
            }
            
            // Check rate limiting
            if (isRateLimited(conn, email)) {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "Too many attempts. Please try again later.");
                return;
            }
            
            // Generate 6-digit code
            String resetCode = generateResetCode();
            String resetToken = UUID.randomUUID().toString();
            
            // Save reset request to database
            saveResetRequest(conn, email, resetCode, resetToken, userType);
            
            // Send email
            boolean emailSent = sendResetEmail(email, resetCode);
            
            if (emailSent) {
                jsonResponse.addProperty("success", true);
                jsonResponse.addProperty("message", "Reset code sent to your email");
            } else {
                jsonResponse.addProperty("success", false);
                jsonResponse.addProperty("message", "Failed to send email. Please try again.");
            }
        }
    }
    
    private void handleVerifyCode(HttpServletRequest request, JsonObject jsonResponse) throws SQLException {
        String email = request.getParameter("email");
        String code = request.getParameter("code");
        
        if (email == null || code == null || email.trim().isEmpty() || code.trim().isEmpty()) {
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Email and code are required");
            return;
        }
        
        email = email.trim().toLowerCase();
        code = code.trim();
        
        try (Connection conn = DatabaseConnection.getConnection()) {
            String query = "SELECT reset_token, attempts, created_at FROM password_reset_requests " +
                          "WHERE email = ? AND reset_code = ? AND is_used = false AND " +
                          "created_at > (NOW() - INTERVAL ? MINUTE) ORDER BY created_at DESC LIMIT 1";
            
            try (PreparedStatement stmt = conn.prepareStatement(query)) {
                stmt.setString(1, email);
                stmt.setString(2, code);
                stmt.setInt(3, CODE_EXPIRY_MINUTES);
                
                ResultSet rs = stmt.executeQuery();
                
                if (rs.next()) {
                    String resetToken = rs.getString("reset_token");
                    int attempts = rs.getInt("attempts");
                    
                    if (attempts >= MAX_ATTEMPTS) {
                        jsonResponse.addProperty("success", false);
                        jsonResponse.addProperty("message", "Code has been blocked due to too many failed attempts");
                        return;
                    }
                    
                    // Code is valid
                    jsonResponse.addProperty("success", true);
                    jsonResponse.addProperty("message", "Code verified successfully");
                    jsonResponse.addProperty("resetToken", resetToken);
                    
                } else {
                    // Invalid or expired code - increment attempts
                    incrementFailedAttempts(conn, email);
                    jsonResponse.addProperty("success", false);
                    jsonResponse.addProperty("message", "Invalid or expired reset code");
                }
            }
        }
    }
    
    private void handleResetPassword(HttpServletRequest request, JsonObject jsonResponse) throws SQLException {
        String resetToken = request.getParameter("resetToken");
        String newPassword = request.getParameter("newPassword");
        
        if (resetToken == null || newPassword == null || 
            resetToken.trim().isEmpty() || newPassword.trim().isEmpty()) {
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Reset token and new password are required");
            return;
        }
        
        if (newPassword.length() < 8) {
            jsonResponse.addProperty("success", false);
            jsonResponse.addProperty("message", "Password must be at least 8 characters long");
            return;
        }
        
        try (Connection conn = DatabaseConnection.getConnection()) {
            conn.setAutoCommit(false);
            
            try {
                // Get reset request details
                String getRequestQuery = "SELECT email, user_type FROM password_reset_requests " +
                                       "WHERE reset_token = ? AND is_used = false AND " +
                                       "created_at > (NOW() - INTERVAL ? MINUTE)";
                
                String email = null;
                String userType = null;
                
                try (PreparedStatement stmt = conn.prepareStatement(getRequestQuery)) {
                    stmt.setString(1, resetToken);
                    stmt.setInt(2, CODE_EXPIRY_MINUTES);
                    
                    ResultSet rs = stmt.executeQuery();
                    if (rs.next()) {
                        email = rs.getString("email");
                        userType = rs.getString("user_type");
                    } else {
                        jsonResponse.addProperty("success", false);
                        jsonResponse.addProperty("message", "Invalid or expired reset token");
                        return;
                    }
                }
                
                // Hash the new password
                String hashedPassword = PasswordUtils.hashPassword(newPassword);
                
                // Update password in appropriate table
                String updatePasswordQuery;
                if ("volunteer".equals(userType)) {
                    updatePasswordQuery = "UPDATE volunteers SET password = ? WHERE email = ?";
                } else {
                    updatePasswordQuery = "UPDATE ngos SET password = ? WHERE email = ?";
                }
                
                try (PreparedStatement stmt = conn.prepareStatement(updatePasswordQuery)) {
                    stmt.setString(1, hashedPassword);
                    stmt.setString(2, email);
                    
                    int updated = stmt.executeUpdate();
                    if (updated == 0) {
                        jsonResponse.addProperty("success", false);
                        jsonResponse.addProperty("message", "Failed to update password");
                        return;
                    }
                }
                
                // Mark reset request as used
                String markUsedQuery = "UPDATE password_reset_requests SET is_used = true " +
                                     "WHERE reset_token = ?";
                
                try (PreparedStatement stmt = conn.prepareStatement(markUsedQuery)) {
                    stmt.setString(1, resetToken);
                    stmt.executeUpdate();
                }
                
                conn.commit();
                
                jsonResponse.addProperty("success", true);
                jsonResponse.addProperty("message", "Password reset successfully");
                
            } catch (Exception e) {
                conn.rollback();
                throw e;
            } finally {
                conn.setAutoCommit(true);
            }
        }
    }
    
    private String findUserByEmail(Connection conn, String email) throws SQLException {
        // Check volunteers table
        String query = "SELECT email FROM volunteers WHERE email = ?";
        try (PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setString(1, email);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return "volunteer";
            }
        }
        
        // Check ngos table
        query = "SELECT email FROM ngos WHERE email = ?";
        try (PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setString(1, email);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return "ngo";
            }
        }
        
        return null;
    }
    
    private boolean isRateLimited(Connection conn, String email) throws SQLException {
        String query = "SELECT COUNT(*) FROM password_reset_requests " +
                      "WHERE email = ? AND created_at > (NOW() - INTERVAL 1 HOUR)";
        
        try (PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setString(1, email);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt(1) >= 3; // Max 3 requests per hour
            }
        }
        
        return false;
    }
    
    private String generateResetCode() {
        Random random = new Random();
        return String.format("%06d", random.nextInt(1000000));
    }
    
    private void saveResetRequest(Connection conn, String email, String resetCode, 
                                String resetToken, String userType) throws SQLException {
        
        // First, invalidate any existing requests for this email
        String invalidateQuery = "UPDATE password_reset_requests SET is_used = true " +
                               "WHERE email = ? AND is_used = false";
        
        try (PreparedStatement stmt = conn.prepareStatement(invalidateQuery)) {
            stmt.setString(1, email);
            stmt.executeUpdate();
        }
        
        // Insert new reset request
        String insertQuery = "INSERT INTO password_reset_requests " +
                           "(email, reset_code, reset_token, user_type, created_at, is_used, attempts) " +
                           "VALUES (?, ?, ?, ?, NOW(), false, 0)";
        
        try (PreparedStatement stmt = conn.prepareStatement(insertQuery)) {
            stmt.setString(1, email);
            stmt.setString(2, resetCode);
            stmt.setString(3, resetToken);
            stmt.setString(4, userType);
            stmt.executeUpdate();
        }
    }
    
    private boolean sendResetEmail(String email, String resetCode) {
        try {
            String subject = "Password Reset Code - NGO Connect";
            String body = "Dear User,\n\n" +
                         "You have requested a password reset for your NGO Connect account.\n\n" +
                         "Your reset code is: " + resetCode + "\n\n" +
                         "This code will expire in " + CODE_EXPIRY_MINUTES + " minutes.\n\n" +
                         "If you did not request this reset, please ignore this email.\n\n" +
                         "Best regards,\n" +
                         "NGO Connect Team";
            
            return EmailService.sendEmail(email, subject, body);
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    private void incrementFailedAttempts(Connection conn, String email) throws SQLException {
        String query = "UPDATE password_reset_requests SET attempts = attempts + 1 " +
                      "WHERE email = ? AND is_used = false AND " +
                      "created_at > (NOW() - INTERVAL ? MINUTE)";
        
        try (PreparedStatement stmt = conn.prepareStatement(query)) {
            stmt.setString(1, email);
            stmt.setInt(2, CODE_EXPIRY_MINUTES);
            stmt.executeUpdate();
        }
    }
}