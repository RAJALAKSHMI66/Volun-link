package Register.controller;

import java.sql.*;

public class DBUtil {
    public static Connection getConnection() {
        Connection con = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/helping_hands", "root", "raji");
        } catch (Exception e) {
            e.printStackTrace();
        }
        return con;
    }
}