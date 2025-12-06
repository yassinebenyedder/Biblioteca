<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="org.example.models.Personne" %>
<%@ page import="org.example.models.Etudiant" %>
<%@ page import="org.example.models.Enseignant" %>
<%
    // Check if user is logged in
    Personne user = (Personne) session.getAttribute("user");
    if (user == null) {
        // Redirect to login if not authenticated
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    // Determine user role based on TYPE field
    String role = "ETUDIANT";
    if (user.getType() != null) {
        String userType = user.getType().toUpperCase();
        if ("ADMIN".equals(userType)) {
            role = "ADMIN";
        } else if ("BIBLIOCATAIRE".equals(userType)) {
            role = "BIBLIOCATAIRE";
        } else if ("ENSEIGNANT".equals(userType)) {
            role = "ENSEIGNANT";
        } else if ("ETUDIANT".equals(userType)) {
            role = "ETUDIANT";
        } else {
            role = "ETUDIANT";
        }
    }
%>
<jsp:include page="header.jsp" />

<!-- Main Content -->
<div class="container">
    <!-- Welcome Section -->
    <div class="welcome-section">
        <h1>Welcome, <%= user.getPrenom() %>! 👋</h1>
        <p>Manage your library system efficiently from your dashboard.</p>
    </div>

    <!-- Dashboard Cards - Role-Based -->
    <div class="dashboard-grid">
        <% if ("ADMIN".equals(role)) { %>
            <!-- Admin Dashboard Options -->
            <a href="<%= request.getContextPath() %>/app/books" class="dashboard-card">
                <div class="card-icon">📖</div>
                <h3 class="card-title">Manage Books</h3>
                <p class="card-description">Add, edit, and manage the library's book collection.</p>
            </a>

            <a href="<%= request.getContextPath() %>/app/users" class="dashboard-card">
                <div class="card-icon">👥</div>
                <h3 class="card-title">Manage Users</h3>
                <p class="card-description">Manage students, teachers, and administrators.</p>
            </a>

            <a href="<%= request.getContextPath() %>/app/reservations" class="dashboard-card">
                <div class="card-icon">📋</div>
                <h3 class="card-title">Reservations</h3>
                <p class="card-description">View and manage all book reservations.</p>
            </a>

            <a href="<%= request.getContextPath() %>/app/loans" class="dashboard-card">
                <div class="card-icon">📚</div>
                <h3 class="card-title">Manage Loans</h3>
                <p class="card-description">Track and manage all book borrowing.</p>
            </a>


        <% } else if ("BIBLIOCATAIRE".equals(role)) { %>
            <!-- Librarian Dashboard Options -->
            <a href="<%= request.getContextPath() %>/app/books" class="dashboard-card">
                <div class="card-icon">📖</div>
                <h3 class="card-title">Manage Books</h3>
                <p class="card-description">Add, edit, and manage the library's book collection.</p>
            </a>

            <a href="<%= request.getContextPath() %>/app/reservations" class="dashboard-card">
                <div class="card-icon">📋</div>
                <h3 class="card-title">Validate Reservations</h3>
                <p class="card-description">Review and validate pending book reservations.</p>
            </a>

            <a href="<%= request.getContextPath() %>/app/loans" class="dashboard-card">
                <div class="card-icon">📚</div>
                <h3 class="card-title">Process Loans</h3>
                <p class="card-description">Track and manage all book borrowing and returns.</p>
            </a>

            <a href="<%= request.getContextPath() %>/app/profile" class="dashboard-card">
                <div class="card-icon">👤</div>
                <h3 class="card-title">My Profile</h3>
                <p class="card-description">View and edit your profile information.</p>
            </a>

        <% } else if ("ENSEIGNANT".equals(role)) { %>
            <!-- Teacher Dashboard Options -->
            <a href="<%= request.getContextPath() %>/app/books/search" class="dashboard-card">
                <div class="card-icon">📖</div>
                <h3 class="card-title">Browse Books</h3>
                <p class="card-description">Search and view available books in the library.</p>
            </a>

            <a href="<%= request.getContextPath() %>/app/reservations/my" class="dashboard-card">
                <div class="card-icon">📋</div>
                <h3 class="card-title">My Reservations</h3>
                <p class="card-description">View and manage your book reservations.</p>
            </a>

            <a href="<%= request.getContextPath() %>/app/loans" class="dashboard-card">
                <div class="card-icon">📚</div>
                <h3 class="card-title">My Loans</h3>
                <p class="card-description">Track your borrowed books and return dates.</p>
            </a>

            <a href="<%= request.getContextPath() %>/app/profile" class="dashboard-card">
                <div class="card-icon">👤</div>
                <h3 class="card-title">My Profile</h3>
                <p class="card-description">View and edit your profile information.</p>
            </a>

        <% } else if ("ETUDIANT".equals(role)) { %>
            <!-- Student Dashboard Options -->
            <a href="<%= request.getContextPath() %>/app/books/search" class="dashboard-card">
                <div class="card-icon">📖</div>
                <h3 class="card-title">Browse Books</h3>
                <p class="card-description">Search and view available books in the library.</p>
            </a>

            <a href="<%= request.getContextPath() %>/app/reservations/my" class="dashboard-card">
                <div class="card-icon">📋</div>
                <h3 class="card-title">My Reservations</h3>
                <p class="card-description">View and manage your book reservations.</p>
            </a>

            <a href="<%= request.getContextPath() %>/app/loans" class="dashboard-card">
                <div class="card-icon">📚</div>
                <h3 class="card-title">My Loans</h3>
                <p class="card-description">Track your borrowed books and return dates.</p>
            </a>

            <a href="<%= request.getContextPath() %>/app/profile" class="dashboard-card">
                <div class="card-icon">👤</div>
                <h3 class="card-title">My Profile</h3>
                <p class="card-description">View and edit your profile information.</p>
            </a>

        <% } %>
    </div>
</div>

<jsp:include page="footer.jsp" />
