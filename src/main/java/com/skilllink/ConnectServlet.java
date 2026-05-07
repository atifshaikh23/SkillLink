package com.skilllink;

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/ConnectServlet")
public class ConnectServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        int senderId = (int) session.getAttribute("user_id");
        int receiverId = Integer.parseInt(request.getParameter("receiver_id"));

        try {
            Connection con = DBConnection.getConnection();
            String sql = "INSERT INTO connections (sender_id, receiver_id) VALUES (?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, senderId);
            ps.setInt(2, receiverId);
            ps.executeUpdate();
            con.close();
            response.sendRedirect("discover.jsp?msg=sent");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("discover.jsp?error=exists"); // Happens if they click twice
        }
    }
}