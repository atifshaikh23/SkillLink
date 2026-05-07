<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">

<style>
    :root {
        --bg-dark: #0f172a;
        --card-bg: #1e293b;
        --accent-blue: #38bdf8;
        --text-main: #f1f5f9;
        --text-dim: #94a3b8;
    }

    body { 
        background-color: var(--bg-dark); 
        color: var(--text-main); 
        font-family: 'Inter', sans-serif;
    }

    /* Fixed-top ensures the navbar stays at the very top and ignores flex centering */
    .navbar { 
        background: rgba(15, 23, 42, 0.9); 
        backdrop-filter: blur(12px); 
        border-bottom: 1px solid #334155; 
        position: fixed;
        top: 0;
        width: 100%;
        z-index: 1000;
    }

    .navbar-brand { font-weight: 800; color: var(--accent-blue) !important; letter-spacing: -1px; }
    .nav-link { color: var(--text-dim) !important; font-weight: 600; font-size: 0.9rem; }
    .nav-link:hover { color: var(--accent-blue) !important; }

    .user-card { 
        background: var(--card-bg); 
        border: 1px solid #334155; 
        border-radius: 20px; 
        padding: 40px; 
        box-shadow: 0 20px 25px -5px rgb(0 0 0 / 0.1), 0 8px 10px -6px rgb(0 0 0 / 0.1);
    }

    .btn-primary { 
        background-color: var(--accent-blue); 
        border: none; color: #0f172a; 
        font-weight: 700; border-radius: 12px;
        transition: 0.3s;
    }
    .btn-primary:hover { background-color: #7dd3fc; transform: scale(1.02); }
</style>

<nav class="navbar navbar-expand-lg">
    <div class="container">
        <a class="navbar-brand" href="index.jsp">SKILLLINK</a>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto align-items-center">
                <%-- Show these ONLY if user is logged in --%>
                <% if (session.getAttribute("user_id") != null) { %>
                    <li class="nav-item"><a class="nav-link" href="index.jsp">Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="dashboard.jsp">Dashboard</a></li>
                    <li class="nav-item"><a class="nav-link" href="discover.jsp">Discover</a></li>
                    <li class="nav-item ms-lg-3">
                        <a class="btn btn-outline-danger btn-sm px-4" href="LogoutServlet">Logout</a>
                    </li>
                <% } else { %>
                    <li class="nav-item"><a class="nav-link" href="login.jsp">Login</a></li>
                    <li class="nav-item ms-lg-2"><a class="btn btn-primary btn-sm px-4" href="register.jsp">Join</a></li>
                <% } %>
            </ul>
        </div>
    </div>
</nav>