<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>SkillLink | Join Us</title>
    <%@ include file="header.jsp" %>
</head>
<body class="d-flex align-items-center justify-content-center vh-100">

    <div class="container" style="margin-top: 80px;"> <div class="row justify-content-center">
            <div class="col-lg-5 col-md-8">
                
                <div class="user-card animate__animated animate__fadeInUp">
                    <div class="text-center mb-5">
                        <h2 class="fw-bolder text-white" style="letter-spacing: -1.5px; font-size: 2rem;">JOIN THE NETWORK</h2>
                        <p style="color: var(--text-dim);">Create your profile to start collaborating.</p>
                    </div>

                    <form action="RegisterServlet" method="post">
                        <div class="row g-3">
                            <div class="col-md-6 mb-3">
                                <label class="form-label small fw-bold text-uppercase" style="color: var(--text-dim); letter-spacing: 1px;">Full Name</label>
                                <input type="text" name="name" class="form-control bg-dark border-secondary text-white py-2 shadow-none" placeholder="Atif Shaikh" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label small fw-bold text-uppercase" style="color: var(--text-dim); letter-spacing: 1px;">City</label>
                                <input type="text" name="location" class="form-control bg-dark border-secondary text-white py-2 shadow-none" placeholder="Mumbai" required>
                            </div>
                        </div>
                        <div class="mb-3">
                            <label class="form-label small fw-bold text-uppercase" style="color: var(--text-dim); letter-spacing: 1px;">Email Address</label>
                            <input type="email" name="email" class="form-control bg-dark border-secondary text-white py-2 shadow-none" placeholder="atif@example.com" required>
                        </div>
                        <div class="mb-4">
                            <label class="form-label small fw-bold text-uppercase" style="color: var(--text-dim); letter-spacing: 1px;">Password</label>
                            <input type="password" name="password" class="form-control bg-dark border-secondary text-white py-2 shadow-none" placeholder="Minimum 8 characters" required>
                        </div>
                        <button type="submit" class="btn btn-primary w-100 py-3 shadow-sm mb-4">
                            CREATE ACCOUNT <i class="bi bi-arrow-right-short fs-5 align-middle"></i>
                        </button>
                    </form>

                    <div class="text-center">
                        <span style="color: var(--text-dim); font-size: 0.9rem;">Already have an account?</span> 
                        <a href="login.jsp" class="text-decoration-none fw-bold ms-1" style="color: var(--accent-blue);">Login Here</a>
                    </div>
                </div>

            </div>
        </div>
    </div>

</body>
</html>