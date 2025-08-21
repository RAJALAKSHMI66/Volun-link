package Register.Dao;

import java.sql.*;
import package_register.bean.register_bean;
import Register.controller.DBUtil;

public class Register_dao {

    public static int insert(register_bean r) {
        int status = 0;
        try {
            Connection con = DBUtil.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO volunteers(name, email, password, mobile, role) VALUES (?, ?, ?, ?, ?)");
            ps.setString(1, r.getName());
            ps.setString(2, r.getEmail());
            ps.setString(3, r.getPassword());
            ps.setString(4, r.getMobile());
            ps.setString(5, r.getRole());
            status = ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }

    public static boolean validate(String email, String password, String role) {
        boolean status = false;
        try {
            Connection con = DBUtil.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM volunteers WHERE email=? AND password=? AND role=?");
            ps.setString(1, email);
            ps.setString(2, password);
            ps.setString(3, role);
            ResultSet rs = ps.executeQuery();
            status = rs.next();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }
}