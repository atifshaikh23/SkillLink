<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.skilllink.DBConnection" %>
<%
    if (session.getAttribute("user_id") == null) { response.sendRedirect("login.jsp"); return; }
    int userId = (int) session.getAttribute("user_id");
%>
<!DOCTYPE html>
<html>
<head>
    <title>SkillLink - Discover</title>
    <%@ include file="header.jsp" %>
</head>
<body>
<div class="container py-5">
    <h1 class="fw-bolder mb-4">Discover Skills</h1>
    <div class="bg-white p-4 rounded-3 shadow-sm mb-5">
        <form action="discover.jsp" method="get" class="d-flex">
            <input type="text" name="query" class="form-control me-2 py-2" placeholder="Search skills (e.g., Java)">
            <button type="submit" class="btn btn-primary px-4 fw-bold">Search</button>
        </form>
    </div>

    <div class="row g-4">
        <%
            String query = request.getParameter("query");
            if (query != null && !query.isEmpty()) {
                try (Connection con = DBConnection.getConnection()) {
                    String sql = "SELECT u.id, u.name, u.location, u.email, s.skill_name, us.proficiency FROM users u " +
                                 "JOIN user_skills us ON u.id = us.user_id JOIN skills s ON us.skill_id = s.skill_id " +
                                 "WHERE s.skill_name LIKE ? AND us.skill_type = 'OFFERING'";
                    PreparedStatement ps = con.prepareStatement(sql);
                    ps.setString(1, "%" + query + "%");
                    ResultSet rs = ps.executeQuery();
                    while(rs.next()) {
        %>
            <div class="col-md-4">
                <div class="user-card">
                    <h3 class="fw-bold mb-1 text-uppercase"><%= rs.getString("name") %></h3>
                    <p class="text-muted small mb-3">📍 <%= rs.getString("location") %></p>
                    <p class="mb-2">Skill: <span class="skill-badge"><%= rs.getString("skill_name") %></span></p>
                    <p class="small text-muted mb-4">Level: <%= rs.getString("proficiency") %></p>
                    <% if(rs.getInt("id") != userId) { %>
                        <form action="ConnectServlet" method="post">
                            <input type="hidden" name="receiver_id" value="<%= rs.getInt("id") %>">
                            <button type="submit" class="btn btn-primary w-100 fw-bold">Connect</button>
                        </form>
                    <% } %>
                </div>
            </div>
        <% } } catch(Exception e) { e.printStackTrace(); } } %>
    </div>
</div>
</body>
</html>