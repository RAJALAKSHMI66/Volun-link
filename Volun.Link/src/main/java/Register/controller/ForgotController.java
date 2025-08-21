package Register.controller;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/ForgotController")
public class ForgotController extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/helping_hands", "root", "raji");

            PreparedStatement ps = con.prepareStatement("SELECT password FROM volunteers WHERE email=?");
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                String password = rs.getString("password");
                request.setAttribute("message", "Your password is: " + password);
            } else {
                request.setAttribute("message", "Email not found. Please register.");
            }

            RequestDispatcher rd = request.getRequestDispatcher("forgot.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            request.setAttribute("message", "Error: " + e.getMessage());
            request.getRequestDispatcher("forgot.jsp").forward(request, response);
        }
    }
}
