package com.skilllink;

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/HandleRequestServlet")
public class HandleRequestServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int connectionId = Integer.parseInt(request.getParameter("conn_id"));
        String action = request.getParameter("action"); // Will be 'ACCEPTED' or 'REJECTED'

        try {
            Connection con = DBConnection.getConnection();
            // UPDATE query to change the status
            String sql = "UPDATE connections SET status = ? WHERE connection_id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, action);
            ps.setInt(2, connectionId);
            
            ps.executeUpdate();
            con.close();
            
            // Redirect back to dashboard to see the request disappear from the 'Pending' list
            response.sendRedirect("dashboard.jsp?statusUpdated=" + action);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("dashboard.jsp?error=true");
        }
    }
}