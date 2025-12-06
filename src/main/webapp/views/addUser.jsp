<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/header.jsp" />

<div class="container" style="padding: 3rem 2rem;">
    <!-- Page Header -->
    <div class="welcome-section" style="background: #ffffff; border: 1px solid #e0e0e0; padding: 2rem; margin-bottom: 2rem;">
        <h1 style="font-size: 2rem; font-weight: 700; color: #000000; margin-bottom: 0.5rem;">Add New User</h1>
        <p style="color: #666666; font-size: 1rem;">Create a new user account (Student, Teacher, or Admin)</p>
    </div>

    <!-- Error Message -->
    <c:if test="${not empty errorMessage}">
        <div style="background: #ff0000; color: #ffffff; padding: 1rem; margin-bottom: 1.5rem; text-align: center;">
            ${errorMessage}
        </div>
    </c:if>

    <!-- Add User Form -->
    <div style="background: #ffffff; border: 1px solid #e0e0e0; padding: 3rem; max-width: 800px; margin: 0 auto;">
        <form action="${pageContext.request.contextPath}/app/users/add" method="post">

            <!-- User Type Selection -->
            <div style="margin-bottom: 2rem;">
                <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                    User Type *
                </label>
                <select name="userType" id="userType" required
                        onchange="toggleUserTypeFields()"
                        style="width: 100%; padding: 0.9rem; border: 1px solid #e0e0e0; background: #ffffff; font-size: 1rem; color: #000000; font-family: inherit;">
                    <option value="">Select User Type</option>
                    <option value="admin">Admin</option>
                    <option value="bibliocataire">Librarian (Bibliocataire)</option>
                    <option value="etudiant">Student</option>
                    <option value="enseignant">Teacher</option>
                </select>
            </div>

            <!-- Basic Information -->
            <div style="margin-bottom: 1.5rem;">
                <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                    First Name *
                </label>
                <input type="text" name="prenom" required
                       style="width: 100%; padding: 0.9rem; border: 1px solid #e0e0e0; background: #ffffff; font-size: 1rem; color: #000000; font-family: inherit;"
                       placeholder="Enter first name">
            </div>

            <div style="margin-bottom: 1.5rem;">
                <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                    Last Name *
                </label>
                <input type="text" name="nom" required
                       style="width: 100%; padding: 0.9rem; border: 1px solid #e0e0e0; background: #ffffff; font-size: 1rem; color: #000000; font-family: inherit;"
                       placeholder="Enter last name">
            </div>

            <div style="margin-bottom: 1.5rem;">
                <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                    Email *
                </label>
                <input type="email" name="email" required
                       style="width: 100%; padding: 0.9rem; border: 1px solid #e0e0e0; background: #ffffff; font-size: 1rem; color: #000000; font-family: inherit;"
                       placeholder="user@example.com">
            </div>

            <div style="margin-bottom: 1.5rem;">
                <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                    Address
                </label>
                <input type="text" name="adresse"
                       style="width: 100%; padding: 0.9rem; border: 1px solid #e0e0e0; background: #ffffff; font-size: 1rem; color: #000000; font-family: inherit;"
                       placeholder="Enter address">
            </div>

            <div style="margin-bottom: 1.5rem;">
                <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                    Phone *
                </label>
                <input type="number" name="telephone" required
                       style="width: 100%; padding: 0.9rem; border: 1px solid #e0e0e0; background: #ffffff; font-size: 1rem; color: #000000; font-family: inherit;"
                       placeholder="12345678">
            </div>

            <!-- Login Credentials -->
            <div style="margin-bottom: 1.5rem;">
                <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                    Login (Username) *
                </label>
                <input type="text" name="login" required
                       style="width: 100%; padding: 0.9rem; border: 1px solid #e0e0e0; background: #ffffff; font-size: 1rem; color: #000000; font-family: inherit;"
                       placeholder="Enter unique login">
            </div>

            <div style="margin-bottom: 1.5rem;">
                <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                    Password *
                </label>
                <input type="password" name="pass" required
                       style="width: 100%; padding: 0.9rem; border: 1px solid #e0e0e0; background: #ffffff; font-size: 1rem; color: #000000; font-family: inherit;"
                       placeholder="Enter password">
            </div>

            <!-- Student Specific Fields -->
            <div id="studentFields" style="display: none;">
                <div style="margin-bottom: 1.5rem; padding: 1.5rem; background: #f5f5f5; border: 1px solid #e0e0e0;">
                    <h3 style="font-size: 1.1rem; font-weight: 700; margin-bottom: 1rem; color: #000000;">Student Information</h3>
                    <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                        Class *
                    </label>
                    <input type="text" name="classe" id="classeInput"
                           style="width: 100%; padding: 0.9rem; border: 1px solid #e0e0e0; background: #ffffff; font-size: 1rem; color: #000000; font-family: inherit;"
                           placeholder="e.g., L2-Informatique">
                </div>
            </div>

            <!-- Teacher Specific Fields -->
            <div id="teacherFields" style="display: none;">
                <div style="margin-bottom: 1.5rem; padding: 1.5rem; background: #f5f5f5; border: 1px solid #e0e0e0;">
                    <h3 style="font-size: 1.1rem; font-weight: 700; margin-bottom: 1rem; color: #000000;">Teacher Information</h3>

                    <div style="margin-bottom: 1rem;">
                        <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                            Grade *
                        </label>
                        <input type="text" name="grade" id="gradeInput"
                               style="width: 100%; padding: 0.9rem; border: 1px solid #e0e0e0; background: #ffffff; font-size: 1rem; color: #000000; font-family: inherit;"
                               placeholder="e.g., Professeur, Maître de Conférences">
                    </div>

                    <div>
                        <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                            Department *
                        </label>
                        <input type="text" name="departement" id="departementInput"
                               style="width: 100%; padding: 0.9rem; border: 1px solid #e0e0e0; background: #ffffff; font-size: 1rem; color: #000000; font-family: inherit;"
                               placeholder="e.g., Informatique, Mathématiques">
                    </div>
                </div>
            </div>

            <!-- Form Actions -->
            <div style="display: flex; gap: 1rem; margin-top: 2rem;">
                <button type="submit"
                        style="flex: 1; background: #000000; color: #ffffff; padding: 1rem; border: none; font-size: 0.95rem; font-weight: 600; cursor: pointer; text-transform: uppercase; letter-spacing: 0.5px; font-family: inherit;">
                    Add User
                </button>
                <a href="${pageContext.request.contextPath}/app/users"
                   style="flex: 1; background: #ffffff; color: #000000; padding: 1rem; border: 1px solid #e0e0e0; font-size: 0.95rem; font-weight: 600; text-transform: uppercase; letter-spacing: 0.5px; text-align: center; text-decoration: none; display: block;">
                    Cancel
                </a>
            </div>
        </form>
    </div>
</div>

<script>
function toggleUserTypeFields() {
    var userType = document.getElementById('userType').value;
    var studentFields = document.getElementById('studentFields');
    var teacherFields = document.getElementById('teacherFields');
    var classeInput = document.getElementById('classeInput');
    var gradeInput = document.getElementById('gradeInput');
    var departementInput = document.getElementById('departementInput');

    // Hide all specific fields
    studentFields.style.display = 'none';
    teacherFields.style.display = 'none';

    // Remove required attributes
    classeInput.removeAttribute('required');
    gradeInput.removeAttribute('required');
    departementInput.removeAttribute('required');

    // Show relevant fields based on user type
    if (userType === 'etudiant') {
        studentFields.style.display = 'block';
        classeInput.setAttribute('required', 'required');
    } else if (userType === 'enseignant') {
        teacherFields.style.display = 'block';
        gradeInput.setAttribute('required', 'required');
        departementInput.setAttribute('required', 'required');
    }
}
</script>

<jsp:include page="/footer.jsp" />

