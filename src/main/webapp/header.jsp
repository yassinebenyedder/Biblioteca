<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="org.example.models.Personne" %>
<%@ page import="org.example.models.Etudiant" %>
<%@ page import="org.example.models.Enseignant" %>
<%
    // Get the logged-in user from session
    Personne user = (Personne) session.getAttribute("user");

    // Determine user role based on the TYPE field in database
    String role = "ETUDIANT"; // Default role
    String roleDisplay = "Student";

    if (user != null && user.getType() != null) {
        String userType = user.getType().toUpperCase();

        if ("ADMIN".equals(userType)) {
            role = "ADMIN";
            roleDisplay = "Administrator";
        } else if ("BIBLIOCATAIRE".equals(userType)) {
            role = "BIBLIOCATAIRE";
            roleDisplay = "Librarian";
        } else if ("ENSEIGNANT".equals(userType)) {
            role = "ENSEIGNANT";
            roleDisplay = "Teacher";
        } else if ("ETUDIANT".equals(userType)) {
            role = "ETUDIANT";
            roleDisplay = "Student";
        } else {
            role = "ETUDIANT";
            roleDisplay = "Student";
        }
    }

    String userName = user != null ? user.getPrenom() + " " + user.getNom() : "Guest";
%>
<!DOCTYPE html>
<html lang="en" style="background: #ffffff; margin: 0; padding: 0;">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Biblioteca Management System</title>
    <style>
        /* Critical CSS - Force white background and remove gaps */
        * { margin: 0; padding: 0; box-sizing: border-box; }
        html, body {
            background: #ffffff !important;
            margin: 0 !important;
            padding: 0 !important;
            min-height: 100vh;
        }
        body {
            display: flex;
            flex-direction: column;
            font-family: -apple-system, BlinkMacSystemFont, 'Inter', 'Segoe UI', sans-serif;
        }
    </style>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/Css/dashboard.css?v=2">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/Css/home.css?v=2">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/Css/books.css?v=2">
</head>
<body style="background: #ffffff; margin: 0; padding: 0;">
    <!-- Navigation Bar -->
    <nav class="navbar">
        <div class="navbar-brand">
            <a href="<%= request.getContextPath() %>/dashboard.jsp">📚 Biblioteca</a>
        </div>

        <ul class="nav-links">
            <% if ("ADMIN".equals(role)) { %>
                <li><a href="<%= request.getContextPath() %>/accueil">Dashboard</a></li>
                <li><a href="<%= request.getContextPath() %>/app/books">Manage Books</a></li>
                <li><a href="<%= request.getContextPath() %>/app/users">Manage Users</a></li>
                <li><a href="<%= request.getContextPath() %>/app/reservations">Reservations</a></li>
                <li><a href="<%= request.getContextPath() %>/app/loans">Loans</a></li>
            <% } else if ("BIBLIOCATAIRE".equals(role)) { %>
                <li><a href="<%= request.getContextPath() %>/accueil">Dashboard</a></li>
                <li><a href="<%= request.getContextPath() %>/app/books">Manage Books</a></li>
                <li><a href="<%= request.getContextPath() %>/app/reservations">Validate Reservations</a></li>
                <li><a href="<%= request.getContextPath() %>/app/loans">Process Loans</a></li>
                <li><a href="<%= request.getContextPath() %>/app/profile">Profile</a></li>
            <% } else if ("ENSEIGNANT".equals(role)) { %>
                <li><a href="<%= request.getContextPath() %>/accueil">Dashboard</a></li>
                <li><a href="<%= request.getContextPath() %>/app/books/search">Browse Books</a></li>
                <li><a href="<%= request.getContextPath() %>/app/reservations/my">My Reservations</a></li>
                <li><a href="<%= request.getContextPath() %>/app/loans">My Loans</a></li>
                <li><a href="<%= request.getContextPath() %>/app/profile">Profile</a></li>
            <% } else if ("ETUDIANT".equals(role)) { %>
                <li><a href="<%= request.getContextPath() %>/accueil">Dashboard</a></li>
                <li><a href="<%= request.getContextPath() %>/app/books/search">Browse Books</a></li>
                <li><a href="<%= request.getContextPath() %>/app/reservations/my">My Reservations</a></li>
                <li><a href="<%= request.getContextPath() %>/app/loans">My Loans</a></li>
                <li><a href="<%= request.getContextPath() %>/app/profile">Profile</a></li>
            <% } else { %>
                <li><a href="<%= request.getContextPath() %>/app/books/search">Browse Books</a></li>
            <% } %>
        </ul>

        <div class="navbar-user">
            <div class="user-info">
                <span class="user-name">👤 <%= userName %></span>
                <span class="user-role"><%= roleDisplay %></span>
            </div>
            <a href="<%= request.getContextPath() %>/logout" class="btn-logout">Logout</a>
        </div>
    </nav>

    <!-- Main Content Container -->
    <div class="main-container">

