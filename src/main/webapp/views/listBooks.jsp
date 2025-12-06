<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="org.example.models.Etudiant" %>
<%@ page import="org.example.models.Enseignant" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<jsp:include page="/header.jsp" />

<div class="container" style="padding: 3rem 2rem;">
    <!-- Page Header -->
    <div class="welcome-section" style="background: #ffffff; border: 1px solid #e0e0e0; padding: 2rem; margin-bottom: 2rem;">
        <h1 style="font-size: 2rem; font-weight: 700; color: #000000; margin-bottom: 0.5rem;">Book Management</h1>
        <p style="color: #666666; font-size: 1rem;">Browse and manage the library's book collection</p>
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

    <!-- Action Buttons -->
    <div style="margin-bottom: 2rem; display: flex; gap: 1rem; justify-content: space-between;">
        <a href="${pageContext.request.contextPath}/app/books/search"
           style="background: #ffffff; color: #000000; border: 1px solid #000000; padding: 0.8rem 1.5rem; text-decoration: none; font-weight: 600; text-transform: uppercase; letter-spacing: 0.5px; display: inline-block;">
            🔍 Search Books
        </a>

        <c:if test="${isAdmin}">
            <a href="${pageContext.request.contextPath}/app/books/add"
               style="background: #000000; color: #ffffff; padding: 0.8rem 1.5rem; text-decoration: none; font-weight: 600; text-transform: uppercase; letter-spacing: 0.5px; display: inline-block;">
                + Add New Book
            </a>
        </c:if>
    </div>

    <!-- Books Table -->
    <div style="background: #ffffff; border: 1px solid #e0e0e0; overflow-x: auto;">
        <table class="books-table" style="width: 100%; border-collapse: collapse;">
            <thead style="background: #000000; color: #ffffff;">
                <tr>
                    <th style="padding: 1rem; text-align: left; font-weight: 600; font-size: 0.9rem; text-transform: uppercase;">ISBN</th>
                    <th style="padding: 1rem; text-align: left; font-weight: 600; font-size: 0.9rem; text-transform: uppercase;">Title</th>
                    <th style="padding: 1rem; text-align: left; font-weight: 600; font-size: 0.9rem; text-transform: uppercase;">Author(s)</th>
                    <c:if test="${isAdmin}">
                        <th style="padding: 1rem; text-align: left; font-weight: 600; font-size: 0.9rem; text-transform: uppercase;">Actions</th>
                    </c:if>
                </tr>
            </thead>
            <tbody>
                <c:choose>
                    <c:when test="${empty books}">
                        <tr>
                            <td colspan="${isAdmin ? 4 : 3}" style="padding: 2rem; text-align: center; color: #666666;">
                                No books found in the library.
                            </td>
                        </tr>
                    </c:when>
                    <c:otherwise>
                        <c:forEach var="book" items="${books}">
                            <tr style="border-bottom: 1px solid #e0e0e0;">
                                <td style="padding: 1rem; font-family: monospace; color: #666666;">${book.isbn}</td>
                                <td style="padding: 1rem; font-weight: 600;">${book.titre}</td>
                                <td style="padding: 1rem; color: #666666;">${book.auteurs}</td>
                                <c:if test="${isAdmin}">
                                    <td style="padding: 1rem;">
                                        <a href="${pageContext.request.contextPath}/app/books/edit?isbn=${book.isbn}"
                                           style="color: #000000; text-decoration: none; font-weight: 600; margin-right: 1rem;">
                                            Edit
                                        </a>
                                        <a href="${pageContext.request.contextPath}/app/books/delete?isbn=${book.isbn}"
                                           onclick="return confirm('Are you sure you want to delete this book?');"
                                           style="color: #ff0000; text-decoration: none; font-weight: 600;">
                                            Delete
                                        </a>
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
    <div style="margin-top: 2rem; padding: 1rem; background: #f5f5f5; border: 1px solid #e0e0e0;">
        <p style="color: #666666; font-size: 0.9rem; text-align: center;">
            Total Books: <strong style="color: #000000;">${fn:length(books)}</strong>
        </p>
    </div>
</div>

<jsp:include page="/footer.jsp" />

