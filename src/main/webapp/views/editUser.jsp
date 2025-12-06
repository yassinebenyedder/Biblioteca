<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/header.jsp" />

<div class="container" style="padding: 3rem 2rem;">
    <!-- Page Header -->
    <div class="welcome-section" style="background: #ffffff; border: 1px solid #e0e0e0; padding: 2rem; margin-bottom: 2rem;">
        <h1 style="font-size: 2rem; font-weight: 700; color: #000000; margin-bottom: 0.5rem;">Edit User</h1>
        <p style="color: #666666; font-size: 1rem;">Update user information</p>
    </div>

    <!-- Error Message -->
    <c:if test="${not empty errorMessage}">
        <div style="background: #ff0000; color: #ffffff; padding: 1rem; margin-bottom: 1.5rem; text-align: center;">
            ${errorMessage}
        </div>
    </c:if>

    <!-- Edit User Form -->
    <div style="background: #ffffff; border: 1px solid #e0e0e0; padding: 3rem; max-width: 800px; margin: 0 auto;">
        <c:if test="${not empty user}">
            <form action="${pageContext.request.contextPath}/app/users/edit" method="post">

                <!-- Hidden ID Field -->
                <input type="hidden" name="id" value="${user.idPers}">

                <!-- User Type Selection -->
                <div style="margin-bottom: 2rem;">
                    <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                        User Type *
                    </label>
                    <select name="userType" required
                            style="width: 100%; padding: 0.9rem; border: 1px solid #e0e0e0; background: #ffffff; font-size: 1rem; color: #000000; font-family: inherit;">
                        <option value="admin" <c:if test="${user.type == 'ADMIN'}">selected</c:if>>Admin</option>
                        <option value="bibliocataire" <c:if test="${user.type == 'BIBLIOCATAIRE'}">selected</c:if>>Librarian (Bibliocataire)</option>
                        <option value="etudiant" <c:if test="${user.type == 'ETUDIANT'}">selected</c:if>>Student</option>
                        <option value="enseignant" <c:if test="${user.type == 'ENSEIGNANT'}">selected</c:if>>Teacher</option>
                    </select>
                </div>

                <!-- Basic Information -->
                <div style="margin-bottom: 1.5rem;">
                    <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                        First Name *
                    </label>
                    <input type="text" name="prenom" value="${user.prenom}" required
                           style="width: 100%; padding: 0.9rem; border: 1px solid #e0e0e0; background: #ffffff; font-size: 1rem; color: #000000; font-family: inherit;">
                </div>

                <div style="margin-bottom: 1.5rem;">
                    <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                        Last Name *
                    </label>
                    <input type="text" name="nom" value="${user.nom}" required
                           style="width: 100%; padding: 0.9rem; border: 1px solid #e0e0e0; background: #ffffff; font-size: 1rem; color: #000000; font-family: inherit;">
                </div>

                <div style="margin-bottom: 1.5rem;">
                    <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                        Email *
                    </label>
                    <input type="email" name="email" value="${user.email}" required
                           style="width: 100%; padding: 0.9rem; border: 1px solid #e0e0e0; background: #ffffff; font-size: 1rem; color: #000000; font-family: inherit;">
                </div>

                <div style="margin-bottom: 1.5rem;">
                    <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                        Address
                    </label>
                    <input type="text" name="adresse" value="${user.adresse}"
                           style="width: 100%; padding: 0.9rem; border: 1px solid #e0e0e0; background: #ffffff; font-size: 1rem; color: #000000; font-family: inherit;">
                </div>

                <div style="margin-bottom: 1.5rem;">
                    <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                        Phone *
                    </label>
                    <input type="number" name="telephone" value="${user.telephone}" required
                           style="width: 100%; padding: 0.9rem; border: 1px solid #e0e0e0; background: #ffffff; font-size: 1rem; color: #000000; font-family: inherit;">
                </div>

                <!-- Login Credentials -->
                <div style="margin-bottom: 1.5rem;">
                    <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                        Login (Username) *
                    </label>
                    <input type="text" name="login" value="${user.login}" required
                           style="width: 100%; padding: 0.9rem; border: 1px solid #e0e0e0; background: #ffffff; font-size: 1rem; color: #000000; font-family: inherit;">
                </div>

                <div style="margin-bottom: 1.5rem;">
                    <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                        New Password
                    </label>
                    <input type="password" name="pass"
                           style="width: 100%; padding: 0.9rem; border: 1px solid #e0e0e0; background: #ffffff; font-size: 1rem; color: #000000; font-family: inherit;"
                           placeholder="Leave blank to keep current password">
                    <small style="display: block; margin-top: 0.5rem; color: #666666; font-size: 0.85rem;">
                        Only fill this field if you want to change the password
                    </small>
                </div>

                <!-- Form Actions -->
                <div style="display: flex; gap: 1rem; margin-top: 2rem;">
                    <button type="submit"
                            style="flex: 1; background: #000000; color: #ffffff; padding: 1rem; border: none; font-size: 0.95rem; font-weight: 600; cursor: pointer; text-transform: uppercase; letter-spacing: 0.5px; font-family: inherit;">
                        Update User
                    </button>
                    <a href="${pageContext.request.contextPath}/app/users"
                       style="flex: 1; background: #ffffff; color: #000000; padding: 1rem; border: 1px solid #e0e0e0; font-size: 0.95rem; font-weight: 600; text-transform: uppercase; letter-spacing: 0.5px; text-align: center; text-decoration: none; display: block;">
                        Cancel
                    </a>
                </div>
            </form>
        </c:if>

        <c:if test="${empty user}">
            <div style="text-align: center; padding: 3rem; color: #666666;">
                <p style="font-size: 1.2rem; margin-bottom: 1rem;">User not found</p>
                <a href="${pageContext.request.contextPath}/app/users"
                   style="background: #000000; color: #ffffff; padding: 0.8rem 1.5rem; text-decoration: none; font-weight: 600; text-transform: uppercase; display: inline-block;">
                    Back to User List
                </a>
            </div>
        </c:if>
    </div>

    <!-- User Details Card -->
    <c:if test="${not empty user}">
        <div style="margin-top: 2rem; background: #f5f5f5; border: 1px solid #e0e0e0; padding: 2rem; max-width: 800px; margin-left: auto; margin-right: auto;">
            <h3 style="font-size: 1.1rem; font-weight: 700; margin-bottom: 1rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                User Information
            </h3>
            <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1rem;">
                <div>
                    <p style="font-size: 0.85rem; color: #666666; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 0.3rem;">User ID</p>
                    <p style="font-weight: 600; color: #000000;">${user.idPers}</p>
                </div>
                <div>
                    <p style="font-size: 0.85rem; color: #666666; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 0.3rem;">Full Name</p>
                    <p style="font-weight: 600; color: #000000;">${user.prenom} ${user.nom}</p>
                </div>
                <div>
                    <p style="font-size: 0.85rem; color: #666666; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 0.3rem;">Email</p>
                    <p style="font-weight: 600; color: #000000;">${user.email}</p>
                </div>
                <div>
                    <p style="font-size: 0.85rem; color: #666666; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 0.3rem;">Login</p>
                    <p style="font-weight: 600; color: #000000;">${user.login}</p>
                </div>
            </div>
        </div>
    </c:if>
</div>

<jsp:include page="/footer.jsp" />

