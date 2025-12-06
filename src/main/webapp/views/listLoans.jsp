<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<jsp:include page="/header.jsp" />

<div class="container" style="padding: 3rem 2rem;">
    <!-- Page Header -->
    <div class="welcome-section" style="background: #ffffff; border: 1px solid #e0e0e0; padding: 2rem; margin-bottom: 2rem;">
        <c:choose>
            <c:when test="${isMyLoans}">
                <h1 style="font-size: 2rem; font-weight: 700; color: #000000; margin-bottom: 0.5rem;">My Loans</h1>
                <p style="color: #666666; font-size: 1rem;">View your borrowed books</p>
            </c:when>
            <c:otherwise>
                <h1 style="font-size: 2rem; font-weight: 700; color: #000000; margin-bottom: 0.5rem;">All Loans</h1>
                <p style="color: #666666; font-size: 1rem;">View and manage book loans</p>
            </c:otherwise>
        </c:choose>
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

    <!-- Loans Table -->
    <div style="background: #ffffff; border: 1px solid #e0e0e0; overflow-x: auto;">
        <table class="books-table" style="width: 100%; border-collapse: collapse;">
            <thead style="background: #000000; color: #ffffff;">
                <tr>
                    <th style="padding: 1rem; text-align: left; font-weight: 600; font-size: 0.9rem; text-transform: uppercase;">ID</th>
                    <c:if test="${!isMyLoans}">
                        <th style="padding: 1rem; text-align: left; font-weight: 600; font-size: 0.9rem; text-transform: uppercase;">User</th>
                    </c:if>
                    <th style="padding: 1rem; text-align: left; font-weight: 600; font-size: 0.9rem; text-transform: uppercase;">Book Title</th>
                    <th style="padding: 1rem; text-align: left; font-weight: 600; font-size: 0.9rem; text-transform: uppercase;">Author(s)</th>
                    <th style="padding: 1rem; text-align: left; font-weight: 600; font-size: 0.9rem; text-transform: uppercase;">Borrowed On</th>
                    <th style="padding: 1rem; text-align: left; font-weight: 600; font-size: 0.9rem; text-transform: uppercase;">Return Date</th>
                    <th style="padding: 1rem; text-align: left; font-weight: 600; font-size: 0.9rem; text-transform: uppercase;">Status</th>
                    <c:if test="${!isMyLoans}">
                        <th style="padding: 1rem; text-align: left; font-weight: 600; font-size: 0.9rem; text-transform: uppercase;">Actions</th>
                    </c:if>
                </tr>
            </thead>
            <tbody>
                <c:choose>
                    <c:when test="${empty loans}">
                        <tr>
                            <td colspan="${isMyLoans ? '6' : '8'}" style="padding: 2rem; text-align: center; color: #666666;">
                                <c:choose>
                                    <c:when test="${isMyLoans}">
                                        You have no loans. Reserve a book to borrow it!
                                    </c:when>
                                    <c:otherwise>
                                        No loans found in the system.
                                    </c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="loan" items="${loans}">
                            <tr style="border-bottom: 1px solid #e0e0e0;">
                                <td style="padding: 1rem; font-family: monospace;">${loan.idEmp}</td>
                                <c:if test="${!isMyLoans}">
                                    <td style="padding: 1rem;">
                                        <strong>${loan.reservation.personne.prenom} ${loan.reservation.personne.nom}</strong>
                                        <br>
                                        <small style="color: #999999;">${loan.reservation.personne.email}</small>
                                    </td>
                                </c:if>
                                <td style="padding: 1rem; font-weight: 600;">${loan.reservation.livre.titre}</td>
                                <td style="padding: 1rem; color: #666666;">${loan.reservation.livre.auteurs}</td>
                                <td style="padding: 1rem; color: #666666;">
                                    ${loan.dateEmp}
                                </td>
                                <td style="padding: 1rem; color: #666666;">
                                    <c:choose>
                                        <c:when test="${not empty loan.dateRetour}">
                                            ${loan.dateRetour}
                                        </c:when>
                                        <c:otherwise>
                                            <span style="color: #999999;">Not returned</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td style="padding: 1rem;">
                                    <c:choose>
                                        <c:when test="${not empty loan.dateRetour}">
                                            <span style="background: #f0f0f0; color: #000000; padding: 0.3rem 0.6rem; font-size: 0.8rem; font-weight: 600; text-transform: uppercase;">
                                                Returned
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span style="background: #000000; color: #ffffff; padding: 0.3rem 0.6rem; font-size: 0.8rem; font-weight: 600; text-transform: uppercase;">
                                                Active
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <c:if test="${!isMyLoans}">
                                    <td style="padding: 1rem;">
                                        <c:choose>
                                            <c:when test="${empty loan.dateRetour}">
                                                <a href="${pageContext.request.contextPath}/app/loans/return?id=${loan.idEmp}"
                                                   onclick="return confirm('Mark this book as returned?');"
                                                   style="color: #000000; text-decoration: none; font-weight: 600;">
                                                    ✓ Process Return
                                                </a>
                                            </c:when>
                                            <c:otherwise>
                                                <span style="color: #999999; font-size: 0.9rem;">Completed</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                </c:if>
                            </tr>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
            </tbody>
        </table>
    </div>

    <!-- Summary -->
    <div style="margin-top: 2rem; padding: 1rem; background: #f5f5f5; border: 1px solid #e0e0e0; display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 1rem;">
        <div style="text-align: center;">
            <p style="color: #666666; font-size: 0.85rem; margin-bottom: 0.3rem;">Total Loans</p>
            <p style="color: #000000; font-size: 1.5rem; font-weight: 700;">${totalLoans}</p>
        </div>
        <div style="text-align: center;">
            <p style="color: #666666; font-size: 0.85rem; margin-bottom: 0.3rem;">Active Loans</p>
            <p style="color: #000000; font-size: 1.5rem; font-weight: 700;">
                ${activeLoans}
            </p>
        </div>
        <div style="text-align: center;">
            <p style="color: #666666; font-size: 0.85rem; margin-bottom: 0.3rem;">Returned</p>
            <p style="color: #000000; font-size: 1.5rem; font-weight: 700;">
                ${returnedLoans}
            </p>
        </div>
    </div>

    <!-- Info Box -->
    <div style="margin-top: 2rem; background: #000000; color: #ffffff; padding: 1.5rem;">
        <h3 style="font-size: 1rem; font-weight: 700; margin-bottom: 0.5rem; text-transform: uppercase; letter-spacing: 0.5px;">
            📚 Loan Management
        </h3>
        <p style="font-size: 0.9rem; line-height: 1.6; margin-bottom: 0.5rem;">
            • <strong>Active Loans:</strong> Books currently borrowed by users (not yet returned)
        </p>
        <p style="font-size: 0.9rem; line-height: 1.6; margin-bottom: 0.5rem;">
            • <strong>Process Return:</strong> Click to mark a book as returned (sets return date)
        </p>
        <p style="font-size: 0.9rem; line-height: 1.6;">
            • <strong>Returned Loans:</strong> Completed loans showing when the book was returned
        </p>
    </div>
</div>

<jsp:include page="/footer.jsp" />

