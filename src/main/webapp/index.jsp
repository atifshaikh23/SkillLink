<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.skilllink.DBConnection" %>
<%
    // Ensure user is logged in
    if (session.getAttribute("user_id") == null) { response.sendRedirect("login.jsp"); return; }
    int currentUserId = (int) session.getAttribute("user_id");
%>
<!DOCTYPE html>
<html>
<head>
    <title>SkillLink | Home</title>
    <%@ include file="header.jsp" %>
</head>
<body>
<div class="container py-5">
    <div class="row mb-5">
        <div class="col-lg-8">
            <h1 class="display-4 fw-bold">Welcome back, <span style="color: var(--accent-blue)"><%= session.getAttribute("user_name") %></span></h1>
            <p class="lead text-secondary">Ready to level up? Here are some peers you might want to connect with today.</p>
        </div>
    </div>

    <h4 class="fw-bold mb-4 text-uppercase small tracking-widest" style="color: var(--text-dim)">Featured Peers</h4>
    
    <div class="row g-4">
        <%
            try (Connection con = DBConnection.getConnection()) {
                // Fetch 6 random users who are "Offering" skills (excluding yourself)
                String sql = "SELECT DISTINCT u.id, u.name, u.location, s.skill_name " +
                             "FROM users u " +
                             "JOIN user_skills us ON u.id = us.user_id " +
                             "JOIN skills s ON us.skill_id = s.skill_id " +
                             "WHERE u.id != ? AND us.skill_type = 'OFFERING' " +
                             "LIMIT 6";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setInt(1, currentUserId);
                ResultSet rs = ps.executeQuery();

                while(rs.next()) {
        %>
            <div class="col-md-4">
                <div class="user-card shadow-sm">
                    <div class="d-flex align-items-center mb-3">
                        <div class="rounded-circle bg-primary d-flex align-items-center justify-content-center me-3" style="width: 45px; height: 45px; font-weight: 800;">
                            <%= rs.getString("name").substring(0,1) %>
                        </div>
                        <div>
                            <h5 class="mb-0 fw-bold"><%= rs.getString("name") %></h5>
                            <small class="text-secondary"><i class="bi bi-geo-alt"></i> <%= rs.getString("location") %></small>
                        </div>
                    </div>
                    <p class="mb-3">Expert in <span class="skill-badge"><%= rs.getString("skill_name") %></span></p>
                    <form action="ConnectServlet" method="post">
                        <input type="hidden" name="receiver_id" value="<%= rs.getInt("id") %>">
                        <button type="submit" class="btn btn-primary w-100 py-2">Quick Connect</button>
                    </form>
                </div>
            </div>
        <% } } catch(Exception e) { e.printStackTrace(); } %>
    </div>
</div>
</body>
</html>