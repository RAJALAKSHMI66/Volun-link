package Register.controller;

import Register.Dao.Register_dao;
import package_register.bean.register_bean;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;

@WebServlet("/register_controller")
public class register_controller extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String mobile = request.getParameter("mobile");
        String role = request.getParameter("role");

        register_bean rb = new register_bean();
        rb.setName(name);
        rb.setEmail(email);
        rb.setPassword(password);
        rb.setMobile(mobile);
        rb.setRole(role);

        int status = Register_dao.insert(rb);
        if (status > 0) {
            response.sendRedirect("login.jsp");
        } else {
            response.getWriter().println("Registration Failed!");
        }
    }
}
