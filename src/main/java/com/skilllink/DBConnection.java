package com.skilllink;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {
    public static Connection getConnection() throws Exception {
        // Railway provides these variables automatically once connected
        String url = System.getenv("MYSQL_URL"); 
        String user = System.getenv("MYSQLUSER");
        String pass = System.getenv("MYSQLPASSWORD");

        // If running locally for testing, use your local credentials
        if (url == null) {
            url = "jdbc:mysql://localhost:3306/skilllinkdb";
            user = "root"; 
            pass = "your_local_password"; 
        }

        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(url, user, pass);
    }
}