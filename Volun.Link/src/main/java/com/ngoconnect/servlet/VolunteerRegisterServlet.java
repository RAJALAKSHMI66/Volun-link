package com.ngoconnect.servlet;

import com.ngoconnect.model.Volunteer;
import com.ngoconnect.util.DatabaseConnection;
import com.ngoconnect.util.PasswordUtils;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/VolunteerRegisterServlet")
public class VolunteerRegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");
        String ageStr = request.getParameter("age");
        String city = request.getParameter("city");
        String state = request.getParameter("state");
        String interests = request.getParameter("interests");
        String skills = request.getParameter("skills");
        String availability = request.getParameter("availability");

        int age = 0;
        if (ageStr != null && !ageStr.isEmpty()) {
            try {
                age = Integer.parseInt(ageStr);
            } catch (NumberFormatException e) {
                age = 0;
            }
        }

        String hashedPassword = PasswordUtils.hashPassword(password);

        Volunteer volunteer = new Volunteer();
        volunteer.setFirstName(firstName);
        volunteer.setLastName(lastName);
        volunteer.setEmail(email);
        volunteer.setPasswordHash(hashedPassword);
        volunteer.setPhone(phone);
        volunteer.setAge(age);
        volunteer.setCity(city);
        volunteer.setState(state);
        volunteer.setInterests(interests);
        volunteer.setSkills(skills);
        volunteer.setAvailability(availability);

        try (Connection conn = DatabaseConnection.getConnection()) {
            String sql = "INSERT INTO volunteers " +
                         "(first_name, last_name, email, password_hash, phone, age, city, state, interests, skills, availability, created_at, updated_at) " +
                         "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, NOW(), NOW())";

            try (PreparedStatement stmt = conn.prepareStatement(sql)) {
                stmt.setString(1, volunteer.getFirstName());
                stmt.setString(2, volunteer.getLastName());
                stmt.setString(3, volunteer.getEmail());
                stmt.setString(4, volunteer.getPasswordHash());
                stmt.setString(5, volunteer.getPhone());
                stmt.setInt(6, volunteer.getAge());
                stmt.setString(7, volunteer.getCity());
                stmt.setString(8, volunteer.getState());
                stmt.setString(9, volunteer.getInterests());
                stmt.setString(10, volunteer.getSkills());
                stmt.setString(11, volunteer.getAvailability());

                int rows = stmt.executeUpdate();
                if (rows > 0) {
                    HttpSession session = request.getSession();
                    session.setAttribute("volunteer", volunteer);
                    response.sendRedirect("volunteer-dashboard.jsp");
                } else {
                    response.sendRedirect("register.jsp?error=failed");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("register.jsp?error=exception");
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect("register.jsp");
    }
}
