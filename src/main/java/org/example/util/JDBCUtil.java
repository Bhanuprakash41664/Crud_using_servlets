package org.example.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class JDBCUtil {


    private static final String URL =
            "jdbc:mysql://localhost:3306/servlet_learning";

    private static final String USER = "root";
    private static final String PASSWORD = "1234";

    public static Connection getConnection()
    {
        Connection connection;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            return DriverManager.getConnection(URL,USER,PASSWORD);

        } catch (ClassNotFoundException e) {
            throw new RuntimeException(e);
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }


}
