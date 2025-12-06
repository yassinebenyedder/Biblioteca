<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="org.example.models.Etudiant" %>
<%@ page import="org.example.models.Enseignant" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<jsp:include page="/header.jsp" />

<div class="container" style="padding: 3rem 2rem;">
    <!-- Page Header -->
    <div class="welcome-section" style="background: #ffffff; border: 1px solid #e0e0e0; padding: 2rem; margin-bottom: 2rem;">
        <h1 style="font-size: 2rem; font-weight: 700; color: #000000; margin-bottom: 0.5rem;">User Management</h1>
        <p style="color: #666666; font-size: 1rem;">Manage all users in the system</p>
    </div>

    <!-- Success/Error Messages -->
    <c:if test="${not empty successMessage}">
        <div style="background: #000000; color: #ffffff; padding: 1rem; margin-bottom: 1.5rem; text-align: center;">
            ${successMessage}
        </div>
    </c:if>

    <c:if test="${not empty errorMessage}">
        <div style="background: #ff0000; color: #ffffff; padding: 1rem; margin-bottom: 1.5rem; text-align: center;">
            ${errorMessage}
        </div>
    </c:if>

    <!-- Add User Button -->
    <div style="margin-bottom: 2rem; text-align: right;">
        <a href="${pageContext.request.contextPath}/app/users/add"
           style="background: #000000; color: #ffffff; padding: 0.8rem 1.5rem; text-decoration: none; font-weight: 600; text-transform: uppercase; letter-spacing: 0.5px; display: inline-block;">
            + Add New User
        </a>
    </div>

    <!-- Users Table -->
    <div style="background: #ffffff; border: 1px solid #e0e0e0; overflow-x: auto;">
        <table class="books-table" style="width: 100%; border-collapse: collapse;">
            <thead style="background: #000000; color: #ffffff;">
                <tr>
                    <th style="padding: 1rem; text-align: left; font-weight: 600; font-size: 0.9rem; text-transform: uppercase;">ID</th>
                    <th style="padding: 1rem; text-align: left; font-weight: 600; font-size: 0.9rem; text-transform: uppercase;">Name</th>
                    <th style="padding: 1rem; text-align: left; font-weight: 600; font-size: 0.9rem; text-transform: uppercase;">Email</th>
                    <th style="padding: 1rem; text-align: left; font-weight: 600; font-size: 0.9rem; text-transform: uppercase;">Login</th>
                    <th style="padding: 1rem; text-align: left; font-weight: 600; font-size: 0.9rem; text-transform: uppercase;">Phone</th>
                    <th style="padding: 1rem; text-align: left; font-weight: 600; font-size: 0.9rem; text-transform: uppercase;">Type</th>
                    <th style="padding: 1rem; text-align: left; font-weight: 600; font-size: 0.9rem; text-transform: uppercase;">Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:choose>
                    <c:when test="${empty users}">
                        <tr>
                            <td colspan="7" style="padding: 2rem; text-align: center; color: #666666;">
                                No users found in the system.
                            </td>
                        </tr>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="user" items="${users}">
                            <tr style="border-bottom: 1px solid #e0e0e0;">
                                <td style="padding: 1rem;">${user.idPers}</td>
                                <td style="padding: 1rem; font-weight: 600;">${user.prenom} ${user.nom}</td>
                                <td style="padding: 1rem; color: #666666;">${user.email}</td>
                                <td style="padding: 1rem;">${user.login}</td>
                                <td style="padding: 1rem; color: #666666;">${user.telephone}</td>
                                <td style="padding: 1rem;">
                                    <c:choose>
                                        <c:when test="${user.type eq 'ADMIN' or user.type eq 'admin'}">
                                            <span style="background: #000000; color: #ffffff; padding: 0.3rem 0.6rem; font-size: 0.8rem; font-weight: 600; text-transform: uppercase;">Admin</span>
                                        </c:when>
                                        <c:when test="${user.type eq 'BIBLIOCATAIRE' or user.type eq 'bibliocataire'}">
                                            <span style="background: #333333; color: #ffffff; padding: 0.3rem 0.6rem; font-size: 0.8rem; font-weight: 600; text-transform: uppercase;">Librarian</span>
                                        </c:when>
                                        <c:when test="${user.type eq 'ENSEIGNANT' or user.type eq 'enseignant'}">
                                            <span style="background: #666666; color: #ffffff; padding: 0.3rem 0.6rem; font-size: 0.8rem; font-weight: 600; text-transform: uppercase;">Teacher</span>
                                        </c:when>
                                        <c:when test="${user.type eq 'ETUDIANT' or user.type eq 'etudiant'}">
                                            <span style="background: #999999; color: #ffffff; padding: 0.3rem 0.6rem; font-size: 0.8rem; font-weight: 600; text-transform: uppercase;">Student</span>
                                        </c:when>
                                        <c:when test="${not empty user.type}">
                                            <span style="background: #cccccc; color: #000000; padding: 0.3rem 0.6rem; font-size: 0.8rem; font-weight: 600; text-transform: uppercase;">${user.type}</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span style="background: #ffcccc; color: #cc0000; padding: 0.3rem 0.6rem; font-size: 0.8rem; font-weight: 600; text-transform: uppercase;">No Type</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td style="padding: 1rem;">
                                    <a href="${pageContext.request.contextPath}/app/users/edit?id=${user.idPers}"
                                       style="color: #000000; text-decoration: none; font-weight: 600; margin-right: 1rem;">
                                        Edit
                                    </a>
                                    <c:if test="${user.idPers != 1}">
                                        <a href="${pageContext.request.contextPath}/app/users/delete?id=${user.idPers}"
                                           onclick="return confirm('Are you sure you want to delete this user?');"
                                           style="color: #ff0000; text-decoration: none; font-weight: 600;">
                                            Delete
                                        </a>
                                    </c:if>
                                </td>
                            </tr>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
            </tbody>
        </table>
    </div>

    <!-- Summary -->
    <div style="margin-top: 2rem; padding: 1rem; background: #f5f5f5; border: 1px solid #e0e0e0;">
        <p style="color: #666666; font-size: 0.9rem; text-align: center;">
            Total Users: <strong style="color: #000000;">${fn:length(users)}</strong>
        </p>
    </div>
</div>

<jsp:include page="/footer.jsp" />

