package com.ngoconnect.servlet;

import com.ngoconnect.model.NGO;
import com.ngoconnect.util.DatabaseConnection;
import com.ngoconnect.util.PasswordUtils;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/NGOLoginServlet")
public class NGOLoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L; // Fix: Required for Serializable class

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try (Connection conn = DatabaseConnection.getConnection()) {
            String query = "SELECT * FROM ngos WHERE email = ? AND verification_status = 'approved'";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                String storedHash = rs.getString("password_hash");

                if (PasswordUtils.verifyPassword(password, storedHash)) {
                    NGO ngo = new NGO();
                    ngo.setNgoId(rs.getInt("ngo_id"));
                    ngo.setOrganizationName(rs.getString("organization_name"));
                    ngo.setEmail(rs.getString("email"));
                    ngo.setPhone(rs.getString("phone"));
                    ngo.setCity(rs.getString("city"));
                    ngo.setState(rs.getString("state"));
                    ngo.setDescription(rs.getString("description"));
                    ngo.setProfileImage(rs.getString("profile_image")); // must match your NGO.java
                    ngo.setEmailVerified(rs.getBoolean("email_verified")); // must match your NGO.java
                    ngo.setCreatedAt(rs.getTimestamp("created_at"));
                    ngo.setUpdatedAt(rs.getTimestamp("updated_at"));

                    HttpSession session = request.getSession();
                    session.setAttribute("ngo", ngo);

                    response.sendRedirect("ngo-dashboard.jsp");
                } else {
                    request.setAttribute("errorMessage", "Invalid email or password.");
                    request.getRequestDispatcher("ngo-login.jsp").forward(request, response);
                }
            } else {
                request.setAttribute("errorMessage", "Account not found or not yet approved.");
                request.getRequestDispatcher("ngo-login.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Server error: " + e.getMessage());
            request.getRequestDispatcher("ngo-login.jsp").forward(request, response);
        }
    }
}
