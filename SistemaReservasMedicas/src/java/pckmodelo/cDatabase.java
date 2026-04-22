package pckmodelo;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class cDatabase {
    private static final String URL = "jdbc:mysql://localhost:3306/sistema_reservas?useSSL=false&serverTimezone=UTC&useUnicode=true&characterEncoding=UTF-8";
    private static final String USER = "root"; 
    private static final String PASSWORD = "Admin$1234"; 

    public Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}
