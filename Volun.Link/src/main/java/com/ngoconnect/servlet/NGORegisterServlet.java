package com.ngoconnect.servlet;

import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

// ADD THESE IMPORTS:
import com.ngoconnect.util.DatabaseConnection;


@WebServlet("/NGORegisterServlet")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 1, // 1 MB
    maxFileSize = 1024 * 1024 * 5,      // 5 MB
    maxRequestSize = 1024 * 1024 * 25   // 25 MB
)
public class NGORegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    // Upload directory path
    private static final String UPLOAD_DIR = "uploads/ngo_documents";

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        
        try {
            // Validate form data
            if (!validateFormData(request)) {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                response.getWriter().write("{\"success\": false, \"message\": \"Invalid form data\"}");
                return;
            }
            
            // Check if email already exists
            if (emailExists(request.getParameter("email"))) {
                response.setStatus(HttpServletResponse.SC_CONFLICT);
                response.getWriter().write("{\"success\": false, \"message\": \"Email already registered\"}");
                return;
            }
            
            // Handle file uploads
            String uploadPath = getServletContext().getRealPath("") + File.separator + UPLOAD_DIR;
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) {
                uploadDir.mkdirs();
            }
            
            // Process file uploads
            String registrationCertPath = null;
            String taxExemptionPath = null;
            List<String> additionalDocPaths = new ArrayList<>();
            
            for (Part part : request.getParts()) {
                String fileName = getFileName(part);
                if (fileName != null && !fileName.isEmpty()) {
                    String filePath = uploadPath + File.separator + System.currentTimeMillis() + "_" + fileName;
                    part.write(filePath);
                    
                    // Store relative path for database
                    String relativePath = UPLOAD_DIR + "/" + System.currentTimeMillis() + "_" + fileName;
                    
                    if (part.getName().equals("registrationCertificate")) {
                        registrationCertPath = relativePath;
                    } else if (part.getName().equals("taxExemption")) {
                        taxExemptionPath = relativePath;
                    } else if (part.getName().equals("additionalDocs")) {
                        additionalDocPaths.add(relativePath);
                    }
                }
            }
            
            // Insert NGO data into database
            if (insertNGOData(request, registrationCertPath, taxExemptionPath, additionalDocPaths)) {
                response.getWriter().write("{\"success\": true, \"message\": \"Registration successful! Please check your email for verification details.\"}");
            } else {
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                response.getWriter().write("{\"success\": false, \"message\": \"Registration failed. Please try again.\"}");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.getWriter().write("{\"success\": false, \"message\": \"An error occurred during registration.\"}");
        }
    }
    
    private boolean validateFormData(HttpServletRequest request) {
        // Basic validation
        String orgName = request.getParameter("organizationName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String contactPerson = request.getParameter("contactPerson");
        String designation = request.getParameter("designation");
        String password = request.getParameter("password");
        String description = request.getParameter("description");
        String category = request.getParameter("category");
        String address = request.getParameter("address");
        String city = request.getParameter("city");
        String state = request.getParameter("state");
        
        // Check required fields
        if (orgName == null || orgName.trim().isEmpty() ||
            email == null || email.trim().isEmpty() ||
            phone == null || phone.trim().isEmpty() ||
            contactPerson == null || contactPerson.trim().isEmpty() ||
            designation == null || designation.trim().isEmpty() ||
            password == null || password.trim().isEmpty() ||
            description == null || description.trim().isEmpty() ||
            category == null || category.trim().isEmpty() ||
            address == null || address.trim().isEmpty() ||
            city == null || city.trim().isEmpty() ||
            state == null || state.trim().isEmpty()) {
            return false;
        }
        
        // Email validation
        if (!email.matches("^[A-Za-z0-9+_.-]+@([A-Za-z0-9.-]+\\.[A-Za-z]{2,})$")) {
            return false;
        }
        
        // Phone validation
        if (!phone.replaceAll("[^0-9]", "").matches("^[0-9]{10,15}$")) {
            return false;
        }
        
        // Password validation
        if (password.length() < 8) {
            return false;
        }
        
        // Description minimum length
        if (description.length() < 100) {
            return false;
        }
        
        return true;
    }
    
    private boolean emailExists(String email) {
        String sql = "SELECT COUNT(*) FROM ngos WHERE email = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, email);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return false;
    }
    
    private boolean insertNGOData(HttpServletRequest request, String registrationCertPath, 
                                  String taxExemptionPath, List<String> additionalDocPaths) {
        
        String sql = "INSERT INTO ngos (organization_name, email, password_hash, phone, website, " +
                    "contact_person, designation, description, category, additional_areas, " +
                    "address, city, state, registration_number, pan_number, year_established, " +
                    "facebook_url, twitter_url, instagram_url, linkedin_url, " +
                    "registration_cert_path, tax_exemption_path, additional_docs_paths, " +
                    "verification_status) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'pending')";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            // Hash password
            String hashedPassword = hashPassword(request.getParameter("password"));
            
            // Process additional areas
            String[] additionalAreas = request.getParameterValues("additionalAreas");
            String additionalAreasStr = "";
            if (additionalAreas != null) {
                additionalAreasStr = String.join(",", additionalAreas);
            }
            
            // Set parameters
            pstmt.setString(1, request.getParameter("organizationName"));
            pstmt.setString(2, request.getParameter("email"));
            pstmt.setString(3, hashedPassword);
            pstmt.setString(4, request.getParameter("phone"));
            pstmt.setString(5, request.getParameter("website"));
            pstmt.setString(6, request.getParameter("contactPerson"));
            pstmt.setString(7, request.getParameter("designation"));
            pstmt.setString(8, request.getParameter("description"));
            pstmt.setString(9, request.getParameter("category"));
            pstmt.setString(10, additionalAreasStr);
            pstmt.setString(11, request.getParameter("address"));
            pstmt.setString(12, request.getParameter("city"));
            pstmt.setString(13, request.getParameter("state"));
            pstmt.setString(14, request.getParameter("registrationNumber"));
            pstmt.setString(15, request.getParameter("panNumber"));
            
            String yearEstablished = request.getParameter("yearEstablished");
            if (yearEstablished != null && !yearEstablished.trim().isEmpty()) {
                pstmt.setInt(16, Integer.parseInt(yearEstablished));
            } else {
                pstmt.setNull(16, java.sql.Types.INTEGER);
            }
            
            pstmt.setString(17, request.getParameter("facebook"));
            pstmt.setString(18, request.getParameter("twitter"));
            pstmt.setString(19, request.getParameter("instagram"));
            pstmt.setString(20, request.getParameter("linkedin"));
            pstmt.setString(21, registrationCertPath);
            pstmt.setString(22, taxExemptionPath);
            pstmt.setString(23, String.join(",", additionalDocPaths));
            
            int result = pstmt.executeUpdate();
            return result > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    private String hashPassword(String password) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hashedBytes = md.digest(password.getBytes());
            StringBuilder sb = new StringBuilder();
            for (byte b : hashedBytes) {
                sb.append(String.format("%02x", b));
            }
            return sb.toString();
        } catch (NoSuchAlgorithmException e) {
            e.printStackTrace();
            return password; // Fallback (not recommended for production)
        }
    }
    
    private String getFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");
        String[] tokens = contentDisp.split(";");
        for (String token : tokens) {
            if (token.trim().startsWith("filename")) {
                return token.substring(token.indexOf("=") + 2, token.length()-1);
            }
        }
        return "";
    }
}