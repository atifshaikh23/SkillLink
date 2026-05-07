<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.skilllink.DBConnection" %>
<%
    if (session.getAttribute("user_id") == null) { response.sendRedirect("login.jsp"); return; }
    int userId = (int) session.getAttribute("user_id");
    String userName = (String) session.getAttribute("user_name");
%>
<!DOCTYPE html>
<html>
<head>
    <title>SkillLink | Dashboard</title>
    <%@ include file="header.jsp" %>
    <style>
        /* Dashboard-specific tweaks */
        .table { color: var(--text-main); border-color: #334155; }
        .table-light-header { background: rgba(255, 255, 255, 0.03); color: var(--text-dim); text-transform: uppercase; font-size: 0.75rem; letter-spacing: 1px; }
        
        .form-select, .form-control { 
            background-color: rgba(15, 23, 42, 0.5) !important; 
            border: 1px solid #334155 !important; 
            color: var(--text-main) !important; 
        }
        .form-select:focus, .form-control:focus {
            border-color: var(--accent-blue) !important;
            box-shadow: 0 0 0 2px rgba(56, 189, 248, 0.2);
        }
        
        .stat-box { border-right: 1px solid #334155; }
        .stat-box:last-child { border-right: none; }
    </style>
</head>
<body style="padding-top: 100px;"> <div class="container pb-5">
    <div class="row g-4">
        
        <div class="col-lg-4">
            <div class="user-card text-center shadow-lg">
                <div class="d-inline-block p-1 rounded-circle mb-3" style="border: 2px solid var(--accent-blue);">
                    <div class="bg-dark rounded-circle d-flex align-items-center justify-content-center" style="width: 80px; height: 80px;">
                        <i class="bi bi-person-fill fs-1" style="color: var(--accent-blue);"></i>
                    </div>
                </div>
                <h3 class="fw-bolder text-white text-uppercase mb-1"><%= userName %></h3>
                <p class="small mb-4" style="color: var(--text-dim);">B.Tech Student | Developer</p>
                
                <div class="d-flex justify-content-center py-3 border-top border-bottom" style="border-color: #334155 !important;">
                    <div class="px-4 stat-box text-center">
                        <span class="d-block fw-bold text-white">Active</span>
                        <small style="color: var(--text-dim);">Status</small>
                    </div>
                    <div class="px-4 stat-box text-center">
                        <span class="d-block fw-bold text-white">Mumbai</span>
                        <small style="color: var(--text-dim);">Location</small>
                    </div>
                </div>
                
                <button class="btn btn-outline-info btn-sm w-100 mt-4 rounded-pill border-secondary text-dim">
                    <i class="bi bi-pencil-square me-2"></i> Edit Profile
                </button>
            </div>
        </div>

        <div class="col-lg-8">
            
            <div class="user-card mb-4" style="border-left: 4px solid #22c55e;">
                <div class="d-flex align-items-center mb-3">
                    <i class="bi bi-person-plus-fill me-2 text-success"></i>
                    <h6 class="fw-bold text-uppercase m-0" style="color: var(--text-dim); letter-spacing: 1px;">Pending Requests</h6>
                </div>
                <%
                    try (Connection con = DBConnection.getConnection()) {
                        String reqSql = "SELECT c.connection_id, u.name FROM connections c JOIN users u ON c.sender_id = u.id WHERE c.receiver_id = ? AND c.status = 'PENDING'";
                        PreparedStatement psReq = con.prepareStatement(reqSql);
                        psReq.setInt(1, userId);
                        ResultSet rsReq = psReq.executeQuery();
                        boolean foundReq = false;
                        while(rsReq.next()) {
                            foundReq = true;
                %>
                    <div class="d-flex justify-content-between align-items-center bg-dark bg-opacity-25 rounded-3 p-3 mb-2 border border-secondary border-opacity-25">
                        <span class="fw-bold text-white"><%= rsReq.getString("name") %></span>
                        <div class="d-flex">
                            <form action="HandleRequestServlet" method="post" class="me-2">
                                <input type="hidden" name="conn_id" value="<%= rsReq.getInt("connection_id") %>">
                                <input type="hidden" name="action" value="ACCEPTED">
                                <button type="submit" class="btn btn-success btn-sm px-3 rounded-pill">Accept</button>
                            </form>
                            <form action="HandleRequestServlet" method="post">
                                <input type="hidden" name="conn_id" value="<%= rsReq.getInt("connection_id") %>">
                                <input type="hidden" name="action" value="REJECTED">
                                <button type="submit" class="btn btn-outline-danger btn-sm px-3 rounded-pill">Decline</button>
                            </form>
                        </div>
                    </div>
                <% } if(!foundReq) out.println("<p class='text-muted small m-0'>No pending requests.</p>"); } catch(Exception e) { e.printStackTrace(); } %>
            </div>

            <div class="user-card mb-4" style="border-left: 4px solid #eab308;">
                <div class="d-flex align-items-center mb-3">
                    <i class="bi bi-people-fill me-2 text-warning"></i>
                    <h6 class="fw-bold text-uppercase m-0" style="color: var(--text-dim); letter-spacing: 1px;">My Collaborators</h6>
                </div>
                <div class="row g-3">
                    <%
                        try (Connection con = DBConnection.getConnection()) {
                            String activeSql = "SELECT u.name, u.location FROM connections c JOIN users u ON (c.sender_id = u.id OR c.receiver_id = u.id) " +
                                               "WHERE (c.sender_id = ? OR c.receiver_id = ?) AND c.status = 'ACCEPTED' AND u.id != ?";
                            PreparedStatement psActive = con.prepareStatement(activeSql);
                            psActive.setInt(1, userId); psActive.setInt(2, userId); psActive.setInt(3, userId);
                            ResultSet rsActive = psActive.executeQuery();
                            boolean hasConn = false;
                            while(rsActive.next()) {
                                hasConn = true;
                    %>
                                <div class="col-md-6">
                                    <div class="p-3 rounded-3 bg-dark bg-opacity-25 border border-secondary border-opacity-25 d-flex justify-content-between align-items-center">
                                        <div>
                                            <h6 class="fw-bold mb-0 text-white"><%= rsActive.getString("name") %></h6>
                                            <small style="color: var(--text-dim);"><%= rsActive.getString("location") %></small>
                                        </div>
                                        <div class="bg-primary bg-opacity-10 p-2 rounded-circle">
                                            <i class="bi bi-chat-dots-fill text-primary"></i>
                                        </div>
                                    </div>
                                </div>
                    <% } if(!hasConn) out.println("<div class='col-12'><p class='text-muted small m-0'>No active collaborators.</p></div>"); } catch(Exception e) { e.printStackTrace(); } %>
                </div>
            </div>

            <div class="user-card mb-4" style="border-left: 4px solid var(--accent-blue);">
                <div class="d-flex align-items-center mb-3">
                    <i class="bi bi-lightning-charge-fill me-2 text-info"></i>
                    <h6 class="fw-bold text-uppercase m-0" style="color: var(--text-dim); letter-spacing: 1px;">My Skills</h6>
                </div>
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0 border-secondary border-opacity-25">
                        <thead class="table-light-header">
                            <tr><th>Skill</th><th>Type</th><th>Level</th></tr>
                        </thead>
                        <tbody class="border-top-0">
                            <%
                                try (Connection con = DBConnection.getConnection()) {
                                    String sql = "SELECT s.skill_name, us.skill_type, us.proficiency FROM user_skills us JOIN skills s ON us.skill_id = s.skill_id WHERE us.user_id = ?";
                                    PreparedStatement ps = con.prepareStatement(sql);
                                    ps.setInt(1, userId);
                                    ResultSet rs = ps.executeQuery();
                                    while(rs.next()) {
                            %>
                                <tr>
                                    <td><span class="skill-badge"><%= rs.getString("skill_name") %></span></td>
                                    <td class="small text-uppercase" style="color: var(--text-dim);"><%= rs.getString("skill_type") %></td>
                                    <td><span class="badge rounded-pill bg-secondary bg-opacity-25 text-white fw-light px-3"><%= rs.getString("proficiency") %></span></td>
                                </tr>
                            <% } } catch(Exception e) { e.printStackTrace(); } %>
                        </tbody>
                    </table>
                </div>
            </div>

            <div class="user-card border-0" style="background: rgba(30, 41, 59, 0.5);">
                <h6 class="fw-bold text-uppercase mb-3" style="color: var(--text-dim); font-size: 0.75rem; letter-spacing: 1px;">Expand Your Profile</h6>
                <form action="AddSkillServlet" method="post" class="row g-2">
                    <div class="col-md-2">
                        <select name="skill_id" class="form-select shadow-none">
                            <option value="0">-- Skill --</option>
                            <%
                                try (Connection con = DBConnection.getConnection()) {
                                    Statement st = con.createStatement();
                                    ResultSet rsSkills = st.executeQuery("SELECT * FROM skills ORDER BY skill_name");
                                    while(rsSkills.next()) {
                            %>
                                        <option value="<%= rsSkills.getInt("skill_id") %>"><%= rsSkills.getString("skill_name") %></option>
                            <% } } catch(Exception e) {} %>
                        </select>
                    </div>

                    <div class="col-md-3">
                        <input type="text" name="custom_skill" class="form-control shadow-none" placeholder="Or type new skill...">
                    </div>

                    <div class="col-md-2">
                        <select name="skill_type" class="form-select shadow-none">
                            <option value="OFFERING">I can teach</option>
                            <option value="WANTING">I want to learn</option>
                        </select>
                    </div>

                    <div class="col-md-3">
                        <select name="proficiency" class="form-select shadow-none">
                            <option value="BEGINNER">Beginner (Getting Started)</option>
                            <option value="INTERMEDIATE">Intermediate (Competent)</option>
                            <option value="EXPERT">Expert (Pro Level)</option>
                        </select>
                    </div>

                    <div class="col-md-2">
                        <button type="submit" class="btn btn-primary w-100 py-2">
                            ADD SKILL
                        </button>
                    </div>
                </form>
            </div>

        </div>
    </div>
</div>

</body>
</html>