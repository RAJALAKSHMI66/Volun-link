
// LoginServlet.java
package com.ngoconnect.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import com.ngoconnect.util.DatabaseConnection;
import com.ngoconnect.util.PasswordUtils;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String userType = request.getParameter("userType");
        boolean rememberMe = "on".equals(request.getParameter("rememberMe"));
        
        // Input validation
        if (email == null || email.trim().isEmpty() || 
            password == null || password.trim().isEmpty() ||
            userType == null || userType.trim().isEmpty()) {
            
            request.setAttribute("errorMessage", "Please fill in all required fields.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }
        
        // Email format validation
        if (!isValidEmail(email)) {
            request.setAttribute("errorMessage", "Please enter a valid email address.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }
        
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        
        try {
            conn = DatabaseConnection.getConnection();
            
            if ("volunteer".equals(userType)) {
                // Volunteer login
                String sql = "SELECT volunteer_id, first_name, last_name, email, password_hash, " +
                           "phone, city, state, is_active, created_at FROM volunteers WHERE email = ?";
                pstmt = conn.prepareStatement(sql);
                pstmt.setString(1, email);
                rs = pstmt.executeQuery();
                
                if (rs.next()) {
                    String storedPasswordHash = rs.getString("password_hash");
                    boolean isActive = rs.getBoolean("is_active");
                    
                    if (!isActive) {
                        request.setAttribute("errorMessage", 
                            "Your account has been deactivated. Please contact support.");
                        request.getRequestDispatcher("login.jsp").forward(request, response);
                        return;
                    }
                    
                    if (PasswordUtils.verifyPassword(password, storedPasswordHash)) {
                        // Login successful
                        HttpSession session = request.getSession();
                        session.setAttribute("userType", "volunteer");
                        session.setAttribute("userId", rs.getInt("volunteer_id"));
                        session.setAttribute("userEmail", rs.getString("email"));
                        session.setAttribute("userName", rs.getString("first_name") + " " + rs.getString("last_name"));
                        session.setAttribute("userPhone", rs.getString("phone"));
                        session.setAttribute("userCity", rs.getString("city"));
                        session.setAttribute("userState", rs.getString("state"));
                        
                        // Set session timeout (30 minutes)
                        session.setMaxInactiveInterval(1800);
                        
                        // Update last login
                        updateLastLogin(conn, "volunteers", "volunteer_id", rs.getInt("volunteer_id"));
                        
                        // Handle remember me
                        if (rememberMe) {
                            // Set cookies for remember me functionality
                            javax.servlet.http.Cookie emailCookie = 
                                new javax.servlet.http.Cookie("rememberedEmail", email);
                            emailCookie.setMaxAge(30 * 24 * 60 * 60); // 30 days
                            response.addCookie(emailCookie);
                        }
                        
                        response.sendRedirect("volunteer-dashboard.jsp");
                        return;
                    } else {
                        request.setAttribute("errorMessage", "Invalid email or password.");
                    }
                } else {
                    request.setAttribute("errorMessage", "Invalid email or password.");
                }
                
            } else if ("ngo".equals(userType)) {
                // NGO login
                String sql = "SELECT ngo_id, organization_name, email, password_hash, " +
                           "contact_person, phone, city, state, is_verified, is_active, " +
                           "created_at FROM ngos WHERE email = ?";
                pstmt = conn.prepareStatement(sql);
                pstmt.setString(1, email);
                rs = pstmt.executeQuery();
                
                if (rs.next()) {
                    String storedPasswordHash = rs.getString("password_hash");
                    boolean isActive = rs.getBoolean("is_active");
                    boolean isVerified = rs.getBoolean("is_verified");
                    
                    if (!isActive) {
                        request.setAttribute("errorMessage", 
                            "Your account has been deactivated. Please contact support.");
                        request.getRequestDispatcher("login.jsp").forward(request, response);
                        return;
                    }
                    
                    if (PasswordUtils.verifyPassword(password, storedPasswordHash)) {
                        // Login successful
                        HttpSession session = request.getSession();
                        session.setAttribute("userType", "ngo");
                        session.setAttribute("userId", rs.getInt("ngo_id"));
                        session.setAttribute("userEmail", rs.getString("email"));
                        session.setAttribute("organizationName", rs.getString("organization_name"));
                        session.setAttribute("contactPerson", rs.getString("contact_person"));
                        session.setAttribute("userPhone", rs.getString("phone"));
                        session.setAttribute("userCity", rs.getString("city"));
                        session.setAttribute("userState", rs.getString("state"));
                        session.setAttribute("isVerified", isVerified);
                        
                        // Set session timeout (30 minutes)
                        session.setMaxInactiveInterval(1800);
                        
                        // Update last login
                        updateLastLogin(conn, "ngos", "ngo_id", rs.getInt("ngo_id"));
                        
                        // Handle remember me
                        if (rememberMe) {
                            javax.servlet.http.Cookie emailCookie = 
                                new javax.servlet.http.Cookie("rememberedEmail", email);
                            emailCookie.setMaxAge(30 * 24 * 60 * 60); // 30 days
                            response.addCookie(emailCookie);
                        }
                        
                        response.sendRedirect("ngo-dashboard.jsp");
                        return;
                    } else {
                        request.setAttribute("errorMessage", "Invalid email or password.");
                    }
                } else {
                    request.setAttribute("errorMessage", "Invalid email or password.");
                }
            } else {
                request.setAttribute("errorMessage", "Invalid user type selected.");
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", 
                "Database error occurred. Please try again later.");
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", 
                "An unexpected error occurred. Please try again later.");
        } finally {
            // Close resources
            try {
                if (rs != null) rs.close();
                if (pstmt != null) pstmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        
        // If we reach here, login failed
        request.getRequestDispatcher("login.jsp").forward(request, response);
    }
    
    private boolean isValidEmail(String email) {
        String emailRegex = "^[a-zA-Z0-9_+&*-]+(?:\\.[a-zA-Z0-9_+&*-]+)*@" +
                           "(?:[a-zA-Z0-9-]+\\.)+[a-zA-Z]{2,7}$";
        return email.matches(emailRegex);
    }
    
    private void updateLastLogin(Connection conn, String tableName, String idColumn, int userId) {
        PreparedStatement updateStmt = null;
        try {
            String updateSql = "UPDATE " + tableName + " SET last_login = CURRENT_TIMESTAMP WHERE " + idColumn + " = ?";
            updateStmt = conn.prepareStatement(updateSql);
            updateStmt.setInt(1, userId);
            updateStmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (updateStmt != null) updateStmt.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}