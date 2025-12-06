<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/header.jsp" />

<div class="container" style="padding: 3rem 2rem;">
    <!-- Page Header -->
    <div class="welcome-section" style="background: #ffffff; border: 1px solid #e0e0e0; padding: 2rem; margin-bottom: 2rem;">
        <h1 style="font-size: 2rem; font-weight: 700; color: #000000; margin-bottom: 0.5rem;">All Reservations</h1>
        <p style="color: #666666; font-size: 1rem;">View and validate user reservations</p>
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

    <!-- Reservations Table -->
    <div style="background: #ffffff; border: 1px solid #e0e0e0; overflow-x: auto;">
        <table class="books-table" style="width: 100%; border-collapse: collapse;">
            <thead style="background: #000000; color: #ffffff;">
                <tr>
                    <th style="padding: 1rem; text-align: left; font-weight: 600; font-size: 0.9rem; text-transform: uppercase;">ID</th>
                    <th style="padding: 1rem; text-align: left; font-weight: 600; font-size: 0.9rem; text-transform: uppercase;">User</th>
                    <th style="padding: 1rem; text-align: left; font-weight: 600; font-size: 0.9rem; text-transform: uppercase;">Book Title</th>
                    <th style="padding: 1rem; text-align: left; font-weight: 600; font-size: 0.9rem; text-transform: uppercase;">Author(s)</th>
                    <th style="padding: 1rem; text-align: left; font-weight: 600; font-size: 0.9rem; text-transform: uppercase;">ISBN</th>
                    <th style="padding: 1rem; text-align: left; font-weight: 600; font-size: 0.9rem; text-transform: uppercase;">Reserved On</th>
                    <th style="padding: 1rem; text-align: left; font-weight: 600; font-size: 0.9rem; text-transform: uppercase;">Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:choose>
                    <c:when test="${empty reservations}">
                        <tr>
                            <td colspan="7" style="padding: 2rem; text-align: center; color: #666666;">
                                No active reservations in the system.
                            </td>
                        </tr>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="reservation" items="${reservations}">
                            <tr style="border-bottom: 1px solid #e0e0e0;">
                                <td style="padding: 1rem; font-family: monospace;">${reservation.idRes}</td>
                                <td style="padding: 1rem;">
                                    <strong>${reservation.personne.prenom} ${reservation.personne.nom}</strong>
                                    <br>
                                    <small style="color: #999999;">${reservation.personne.email}</small>
                                </td>
                                <td style="padding: 1rem; font-weight: 600;">${reservation.livre.titre}</td>
                                <td style="padding: 1rem; color: #666666;">${reservation.livre.auteurs}</td>
                                <td style="padding: 1rem; font-family: monospace; color: #666666;">${reservation.livre.isbn}</td>
                                <td style="padding: 1rem; color: #666666;">
                                    ${reservation.dateRes}
                                </td>
                                <td style="padding: 1rem;">
                                    <a href="${pageContext.request.contextPath}/app/reservations/validate?id=${reservation.idRes}"
                                       onclick="return confirm('Validate this reservation and create a loan?');"
                                       style="color: #000000; text-decoration: none; font-weight: 600; margin-right: 1rem;">
                                        ✓ Validate
                                    </a>
                                    <a href="${pageContext.request.contextPath}/app/reservations/cancel?id=${reservation.idRes}"
                                       onclick="return confirm('Are you sure you want to cancel this reservation?');"
                                       style="color: #ff0000; text-decoration: none; font-weight: 600;">
                                        Cancel
                                    </a>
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
            Total Pending Reservations: <strong style="color: #000000;">${fn:length(reservations)}</strong>
        </p>
    </div>

    <!-- Info Box -->
    <div style="margin-top: 2rem; background: #000000; color: #ffffff; padding: 1.5rem;">
        <h3 style="font-size: 1rem; font-weight: 700; margin-bottom: 0.5rem; text-transform: uppercase; letter-spacing: 0.5px;">
            📋 Reservation Management
        </h3>
        <p style="font-size: 0.9rem; line-height: 1.6; margin-bottom: 0.5rem;">
            • <strong>Validate:</strong> Approve the reservation and create a loan for the user
        </p>
        <p style="font-size: 0.9rem; line-height: 1.6; margin-bottom: 0.5rem;">
            • <strong>Cancel:</strong> Remove the reservation (book becomes available again)
        </p>
        <p style="font-size: 0.9rem; line-height: 1.6;">
            • Once validated, the reservation will appear in the Loans section
        </p>
    </div>
</div>

<jsp:include page="/footer.jsp" />

