package com.skilllink;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {
    // These are the "coordinates" for your database
    private static final String URL = "jdbc:mysql://localhost:3306/SkillLinkDB";
    private static final String USER = "root";
    private static final String PASS = "elyx@1201"; // CHANGE THIS

    public static Connection getConnection() {
        Connection con = null;
        try {
            // 1. Load the Driver (The JAR you added)
            Class.forName("com.mysql.cj.jdbc.Driver");
            
            // 2. Establish the Connection
            con = DriverManager.getConnection(URL, USER, PASS);
            System.out.println("Database Connected Successfully!");
        } catch (Exception e) {
            System.out.println("Connection Failed! Check password or JAR file.");
            e.printStackTrace();
        }
        return con;
    }
}