package com.skilllink;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        // 1. Get parameters from register.jsp
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String location = request.getParameter("location");
        
        // Using "Try-with-resources" to automatically close the connection
        try (Connection con = DBConnection.getConnection()) {
            
            // 2. Prepare SQL Query
            String sql = "INSERT INTO users (name, email, password, location) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, password);
            ps.setString(4, location);
            
            // 3. Execute Query
            int rowCount = ps.executeUpdate();
            
            if(rowCount > 0) {
                // SUCCESS: Redirect back to login with a 'registered' flag
                response.sendRedirect("login.jsp?registered=true");
            } else {
                // FAILURE: Redirect back to register with an error flag
                response.sendRedirect("register.jsp?error=failed");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            // DATABASE ERROR: Redirect with error details
            response.sendRedirect("register.jsp?error=db");
        }
    }
}