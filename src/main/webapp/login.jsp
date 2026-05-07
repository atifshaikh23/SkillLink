<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>SkillLink | Login</title>
    <%@ include file="header.jsp" %>
</head>
<body class="d-flex align-items-center justify-content-center vh-100" style="background-color: var(--bg-dark);">

    <div class="user-card shadow-lg" style="max-width: 420px; width: 100%; border: 1px solid #334155;">
        
        <% if (request.getParameter("registered") != null) { %>
            <div class="alert alert-success border-0 bg-success text-white py-2 small mb-4 rounded-3 d-flex align-items-center animate__animated animate__fadeIn">
                <i class="bi bi-check-circle-fill me-2"></i> 
                <span>Registration successful! Welcome to the network.</span>
            </div>
        <% } %>

        <% if (request.getParameter("error") != null) { %>
            <div class="alert alert-danger border-0 bg-danger text-white py-2 small mb-4 rounded-3 d-flex align-items-center">
                <i class="bi bi-exclamation-triangle-fill me-2"></i> 
                <span>Invalid email or password. Please try again.</span>
            </div>
        <% } %>

        <div class="text-center mb-4">
            <div class="d-inline-block p-3 rounded-circle mb-3" style="background: rgba(56, 189, 248, 0.1);">
                <i class="bi bi-shield-lock-fill fs-2" style="color: var(--accent-blue);"></i>
            </div>
            <h2 class="fw-bolder text-white mb-1" style="letter-spacing: -1px;">WELCOME BACK</h2>
            <p class="small" style="color: var(--text-dim);">Enter your credentials to access your dashboard.</p>
        </div>

        <form action="LoginServlet" method="post">
            <div class="mb-3">
                <label class="form-label small fw-bold text-uppercase" style="color: var(--text-dim); letter-spacing: 1px;">Email Address</label>
                <input type="email" name="email" class="form-control bg-dark border-secondary text-white py-2 shadow-none" 
                       placeholder="name@example.com" style="border-color: #334155 !important;" required>
            </div>
            
            <div class="mb-4">
                <div class="d-flex justify-content-between">
                    <label class="form-label small fw-bold text-uppercase" style="color: var(--text-dim); letter-spacing: 1px;">Password</label>
                    <a href="#" class="text-decoration-none small" style="color: var(--accent-blue);">Forgot?</a>
                </div>
                <input type="password" name="password" class="form-control bg-dark border-secondary text-white py-2 shadow-none" 
                       placeholder="••••••••" style="border-color: #334155 !important;" required>
            </div>

            <button type="submit" class="btn btn-primary w-100 py-3 shadow-sm mb-3">
                SIGN IN <i class="bi bi-arrow-right ms-2"></i>
            </button>
        </form>

        <div class="text-center mt-2">
            <span style="color: var(--text-dim); font-size: 0.9rem;">New to SkillLink?</span> 
            <a href="register.jsp" class="text-decoration-none fw-bold ms-1" style="color: var(--accent-blue);">Create Account</a>
        </div>
    </div>

</body>
</html>