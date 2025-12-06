<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="org.example.models.Personne" %>
<%@ page import="org.example.models.Etudiant" %>
<%@ page import="org.example.models.Enseignant" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/header.jsp" />

<div class="container" style="padding: 3rem 2rem;">
    <!-- Page Header -->
    <div class="welcome-section" style="background: #ffffff; border: 1px solid #e0e0e0; padding: 2rem; margin-bottom: 2rem;">
        <h1 style="font-size: 2rem; font-weight: 700; color: #000000; margin-bottom: 0.5rem;">My Profile</h1>
        <p style="color: #666666; font-size: 1rem;">View and update your personal information</p>
    </div>

    <!-- Success/Error Messages -->
    <c:if test="${not empty successMessage}">
        <div style="background: #000000; color: #ffffff; padding: 1rem; margin-bottom: 1.5rem; text-align: center;">
            ✓ ${successMessage}
        </div>
    </c:if>

    <c:if test="${not empty errorMessage}">
        <div style="background: #ff0000; color: #ffffff; padding: 1rem; margin-bottom: 1.5rem; text-align: center;">
            ✗ ${errorMessage}
        </div>
    </c:if>

    <!-- Profile Content -->
    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 2rem; margin-bottom: 2rem;">

        <!-- User Info Card -->
        <div style="background: #ffffff; border: 1px solid #e0e0e0; padding: 2rem;">
            <h2 style="font-size: 1.5rem; font-weight: 700; color: #000000; margin-bottom: 1.5rem;">Personal Information</h2>

            <form action="${pageContext.request.contextPath}/app/profile/edit" method="POST">

                <!-- First Name -->
                <div style="margin-bottom: 1.5rem;">
                    <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                        First Name *
                    </label>
                    <input type="text" name="prenom" value="${user.prenom}" required
                           style="width: 100%; padding: 0.8rem; border: 1px solid #e0e0e0; background: #ffffff; font-size: 1rem; color: #000000;">
                </div>

                <!-- Last Name -->
                <div style="margin-bottom: 1.5rem;">
                    <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                        Last Name *
                    </label>
                    <input type="text" name="nom" value="${user.nom}" required
                           style="width: 100%; padding: 0.8rem; border: 1px solid #e0e0e0; background: #ffffff; font-size: 1rem; color: #000000;">
                </div>

                <!-- Email -->
                <div style="margin-bottom: 1.5rem;">
                    <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                        Email *
                    </label>
                    <input type="email" name="email" value="${user.email}" required
                           style="width: 100%; padding: 0.8rem; border: 1px solid #e0e0e0; background: #ffffff; font-size: 1rem; color: #000000;">
                </div>

                <!-- Address -->
                <div style="margin-bottom: 1.5rem;">
                    <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                        Address
                    </label>
                    <input type="text" name="adresse" value="${user.adresse}"
                           style="width: 100%; padding: 0.8rem; border: 1px solid #e0e0e0; background: #ffffff; font-size: 1rem; color: #000000;">
                </div>

                <!-- Phone -->
                <div style="margin-bottom: 1.5rem;">
                    <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                        Telephone
                    </label>
                    <input type="tel" name="telephone" value="${user.telephone}"
                           style="width: 100%; padding: 0.8rem; border: 1px solid #e0e0e0; background: #ffffff; font-size: 1rem; color: #000000;">
                </div>

                <!-- Classe (for Students) -->
                <c:if test="${isStudent}">
                    <div style="margin-bottom: 1.5rem;">
                        <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                            Class
                        </label>
                        <input type="text" name="classe" value="${classe}"
                               style="width: 100%; padding: 0.8rem; border: 1px solid #e0e0e0; background: #ffffff; font-size: 1rem; color: #000000;">
                    </div>
                </c:if>

                <!-- Grade (for Teachers) -->
                <c:if test="${isTeacher}">
                    <div style="margin-bottom: 1.5rem;">
                        <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                            Grade
                        </label>
                        <input type="text" name="grade" value="${grade}"
                               style="width: 100%; padding: 0.8rem; border: 1px solid #e0e0e0; background: #ffffff; font-size: 1rem; color: #000000;">
                    </div>

                    <!-- Department (for Teachers) -->
                    <div style="margin-bottom: 1.5rem;">
                        <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                            Department
                        </label>
                        <input type="text" name="departement" value="${departement}"
                               style="width: 100%; padding: 0.8rem; border: 1px solid #e0e0e0; background: #ffffff; font-size: 1rem; color: #000000;">
                    </div>
                </c:if>

                <!-- Update Button -->
                <button type="submit"
                        style="width: 100%; background: #000000; color: #ffffff; padding: 0.9rem; border: none; font-size: 0.95rem; font-weight: 600; cursor: pointer; text-transform: uppercase; letter-spacing: 0.5px;">
                    Update Profile
                </button>
            </form>
        </div>

        <!-- Change Password Card -->
        <div style="background: #ffffff; border: 1px solid #e0e0e0; padding: 2rem;">
            <h2 style="font-size: 1.5rem; font-weight: 700; color: #000000; margin-bottom: 1.5rem;">Change Password</h2>

            <form action="${pageContext.request.contextPath}/app/profile/update-password" method="POST">

                <!-- Current Password -->
                <div style="margin-bottom: 1.5rem;">
                    <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                        Current Password *
                    </label>
                    <input type="password" name="currentPassword" required
                           style="width: 100%; padding: 0.8rem; border: 1px solid #e0e0e0; background: #ffffff; font-size: 1rem; color: #000000;">
                </div>

                <!-- New Password -->
                <div style="margin-bottom: 1.5rem;">
                    <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                        New Password *
                    </label>
                    <input type="password" name="newPassword" required
                           style="width: 100%; padding: 0.8rem; border: 1px solid #e0e0e0; background: #ffffff; font-size: 1rem; color: #000000;">
                    <small style="display: block; margin-top: 0.3rem; color: #666666; font-size: 0.85rem;">
                        At least 6 characters
                    </small>
                </div>

                <!-- Confirm Password -->
                <div style="margin-bottom: 1.5rem;">
                    <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                        Confirm Password *
                    </label>
                    <input type="password" name="confirmPassword" required
                           style="width: 100%; padding: 0.8rem; border: 1px solid #e0e0e0; background: #ffffff; font-size: 1rem; color: #000000;">
                </div>

                <!-- Info Box -->
                <div style="background: #f5f5f5; border: 1px solid #e0e0e0; padding: 1rem; margin-bottom: 1.5rem;">
                    <p style="font-size: 0.9rem; color: #666666; margin: 0;">
                        <strong>Password Requirements:</strong><br>
                        • At least 6 characters<br>
                        • Must be different from current password<br>
                        • Must be confirmed
                    </p>
                </div>

                <!-- Change Button -->
                <button type="submit"
                        style="width: 100%; background: #000000; color: #ffffff; padding: 0.9rem; border: none; font-size: 0.95rem; font-weight: 600; cursor: pointer; text-transform: uppercase; letter-spacing: 0.5px;">
                    Change Password
                </button>
            </form>
        </div>
    </div>

    <!-- Account Info Box -->
    <div style="background: #000000; color: #ffffff; padding: 2rem; margin-top: 2rem;">
        <h3 style="font-size: 1rem; font-weight: 700; margin-bottom: 1rem; text-transform: uppercase; letter-spacing: 0.5px;">
            Account Information
        </h3>
        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 1rem;">
            <div>
                <p style="font-size: 0.85rem; color: #cccccc; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 0.3rem;">
                    User Type
                </p>
                <p style="font-size: 1rem; font-weight: 600;">${userType}</p>
            </div>
            <div>
                <p style="font-size: 0.85rem; color: #cccccc; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 0.3rem;">
                    Login
                </p>
                <p style="font-size: 1rem; font-weight: 600;">${user.login}</p>
            </div>
            <div>
                <p style="font-size: 0.85rem; color: #cccccc; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 0.3rem;">
                    Member Since
                </p>
                <p style="font-size: 1rem; font-weight: 600;">November 2025</p>
            </div>
        </div>
    </div>
</div>

<jsp:include page="/footer.jsp" />

