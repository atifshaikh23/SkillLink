package com.skilllink;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/AddSkillServlet")
public class AddSkillServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        
        // 1. Session Security
        if (session == null || session.getAttribute("user_id") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("user_id");
        int skillId = Integer.parseInt(request.getParameter("skill_id"));
        String customSkill = request.getParameter("custom_skill");
        String skillType = request.getParameter("skill_type");
        String proficiency = request.getParameter("proficiency");

        try (Connection con = DBConnection.getConnection()) {
            
            // 2. LOGIC FOR CUSTOM SKILL (If user typed a name)
            if (skillId == 0 && customSkill != null && !customSkill.trim().isEmpty()) {
                String cleanSkill = customSkill.trim();
                
                // Check if the custom skill already exists in the master 'skills' table
                PreparedStatement checkSkill = con.prepareStatement("SELECT skill_id FROM skills WHERE skill_name = ?");
                checkSkill.setString(1, cleanSkill);
                ResultSet rs = checkSkill.executeQuery();
                
                if (rs.next()) {
                    // Skill exists, just get the ID
                    skillId = rs.getInt("skill_id");
                } else {
                    // Skill is brand new, insert it into master 'skills' table
                    String insertSkillSql = "INSERT INTO skills (skill_name, category) VALUES (?, 'Other')";
                    PreparedStatement insertSkill = con.prepareStatement(insertSkillSql, Statement.RETURN_GENERATED_KEYS);
                    insertSkill.setString(1, cleanSkill);
                    insertSkill.executeUpdate();
                    
                    // Get the newly generated ID
                    ResultSet generatedKeys = insertSkill.getGeneratedKeys();
                    if (generatedKeys.next()) {
                        skillId = generatedKeys.getInt(1);
                    }
                }
            }

            // 3. LOGIC FOR LINKING SKILL TO USER
            if (skillId > 0) {
                // We use "ON DUPLICATE KEY UPDATE" so that if the user already has the skill, 
                // we just update the proficiency instead of crashing with an error.
                String linkSql = "INSERT INTO user_skills (user_id, skill_id, skill_type, proficiency) " +
                                 "VALUES (?, ?, ?, ?) " +
                                 "ON DUPLICATE KEY UPDATE proficiency = ?";
                
                PreparedStatement psLink = con.prepareStatement(linkSql);
                psLink.setInt(1, userId);
                psLink.setInt(2, skillId);
                psLink.setString(3, skillType);
                psLink.setString(4, proficiency);
                psLink.setString(5, proficiency); // This handles the update part

                psLink.executeUpdate();
            }

            // 4. Success Redirect
            response.sendRedirect("dashboard.jsp?msg=Success");

        } catch (Exception e) {
            e.printStackTrace();
            // Redirect with error message for better UX
            response.sendRedirect("dashboard.jsp?error=DatabaseError");
        }
    }
}