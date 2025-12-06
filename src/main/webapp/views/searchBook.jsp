<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<jsp:include page="/header.jsp" />

<div class="container" style="padding: 3rem 2rem;">
    <!-- Page Header -->
    <div class="welcome-section" style="background: #ffffff; border: 1px solid #e0e0e0; padding: 2rem; margin-bottom: 2rem;">
        <h1 style="font-size: 2rem; font-weight: 700; color: #000000; margin-bottom: 0.5rem;">Search Books</h1>
        <p style="color: #666666; font-size: 1rem;">Find books in the library collection</p>
    </div>

    <!-- Search Form -->
    <div style="background: #ffffff; border: 1px solid #e0e0e0; padding: 2rem; margin-bottom: 2rem;">
        <form action="${pageContext.request.contextPath}/app/books/search" method="post">
            <div style="display: flex; gap: 1rem; align-items: flex-end;">
                <div style="flex: 1;">
                    <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                        Search by Title
                    </label>
                    <input type="text" name="searchTitle" value="${searchTitle}" required
                           style="width: 100%; padding: 0.9rem; border: 1px solid #e0e0e0; background: #ffffff; font-size: 1rem; color: #000000; font-family: inherit;"
                           placeholder="Enter book title or keyword">
                </div>
                <button type="submit"
                        style="background: #000000; color: #ffffff; padding: 0.9rem 2rem; border: none; font-size: 0.95rem; font-weight: 600; cursor: pointer; text-transform: uppercase; letter-spacing: 0.5px; font-family: inherit; white-space: nowrap;">
                    🔍 Search
                </button>
            </div>
        </form>
    </div>

    <!-- Search Results or All Books Message -->
    <c:choose>
        <c:when test="${searched}">
            <div style="margin-bottom: 1rem; padding: 1rem; background: #f5f5f5; border: 1px solid #e0e0e0;">
                <c:choose>
                    <c:when test="${not empty books}">
                        <p style="color: #000000; font-weight: 600;">
                            Found ${fn:length(books)} book(s) matching "<strong>${searchTitle}</strong>"
                        </p>
                    </c:when>
                    <c:otherwise>
                        <p style="color: #666666;">
                            No books found matching "<strong>${searchTitle}</strong>". Try a different search term.
                        </p>
                    </c:otherwise>
                </c:choose>
            </div>
        </c:when>
        <c:when test="${showingAll && not empty books}">
            <div style="margin-bottom: 1rem; padding: 1rem; background: #f5f5f5; border: 1px solid #e0e0e0;">
                <p style="color: #000000; font-weight: 600;">
                    Showing all ${fn:length(books)} book(s) in the library
                </p>
            </div>
        </c:when>
    </c:choose>

    <!-- Books Grid -->
    <c:if test="${not empty books}">
        <div style="display: grid; grid-template-columns: repeat(auto-fill, minmax(300px, 1fr)); gap: 1.5rem; margin-bottom: 2rem;">
            <c:forEach var="book" items="${books}">
                <div style="background: #ffffff; border: 1px solid #e0e0e0; padding: 2rem; display: flex; flex-direction: column;">
                    <!-- Book Icon -->
                    <div style="font-size: 3rem; margin-bottom: 1rem; text-align: center;">
                        📖
                    </div>

                    <!-- Book Title -->
                    <h3 style="font-size: 1.2rem; font-weight: 700; color: #000000; margin-bottom: 0.5rem; letter-spacing: -0.5px;">
                        ${book.titre}
                    </h3>

                    <!-- Book Author -->
                    <p style="font-size: 0.95rem; color: #666666; margin-bottom: 1rem;">
                        <strong>By:</strong> ${book.auteurs}
                    </p>

                    <!-- ISBN -->
                    <p style="font-size: 0.85rem; color: #999999; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: auto; font-family: monospace;">
                        ISBN: ${book.isbn}
                    </p>

                    <!-- Reserve Button (for Students and Teachers only) -->
                    <c:if test="${canReserve}">
                        <div style="margin-top: 1.5rem; padding-top: 1.5rem; border-top: 1px solid #e0e0e0;">
                            <a href="${pageContext.request.contextPath}/app/reservations/create?isbn=${book.isbn}"
                               style="display: block; background: #000000; color: #ffffff; padding: 0.8rem; text-align: center; text-decoration: none; font-weight: 600; text-transform: uppercase; letter-spacing: 0.5px; font-size: 0.9rem;">
                                📋 Reserve This Book
                            </a>
                        </div>
                    </c:if>

                    <!-- View Details Button (for Admin) -->
                    <c:if test="${not canReserve}">
                        <div style="margin-top: 1.5rem; padding-top: 1.5rem; border-top: 1px solid #e0e0e0;">
                            <a href="${pageContext.request.contextPath}/app/books"
                               style="display: block; background: #ffffff; color: #000000; padding: 0.8rem; text-align: center; text-decoration: none; font-weight: 600; text-transform: uppercase; letter-spacing: 0.5px; font-size: 0.9rem; border: 1px solid #e0e0e0;">
                                View All Books
                            </a>
                        </div>
                    </c:if>
                </div>
            </c:forEach>
        </div>
    </c:if>

    <!-- No Books Message -->
    <c:if test="${empty books && not searched}">
        <div style="background: #f5f5f5; border: 1px solid #e0e0e0; padding: 2rem; text-align: center;">
            <p style="font-size: 1.1rem; color: #666666; margin-bottom: 1rem;">
                No books available in the library
            </p>
            <p style="font-size: 0.9rem; color: #999999;">
                Please contact the administrator to add books
            </p>
        </div>
    </c:if>

    <!-- Info Box for Students/Teachers -->
    <c:if test="${canReserve && not empty books}">
        <div style="background: #000000; color: #ffffff; padding: 1.5rem; margin-top: 2rem;">
            <h3 style="font-size: 1rem; font-weight: 700; margin-bottom: 0.5rem; text-transform: uppercase; letter-spacing: 0.5px;">
                How to Reserve a Book
            </h3>
            <p style="font-size: 0.9rem; line-height: 1.6;">
                Click the "Reserve This Book" button on any book card to create a reservation.
                Once reserved, you can pick up the book from the library desk.
            </p>
        </div>
    </c:if>

    <!-- Back to Books Button -->
    <div style="margin-top: 2rem; text-align: center;">
        <a href="${pageContext.request.contextPath}/app/books"
           style="background: #ffffff; color: #000000; border: 1px solid #e0e0e0; padding: 0.8rem 1.5rem; text-decoration: none; font-weight: 600; text-transform: uppercase; letter-spacing: 0.5px; display: inline-block;">
            ← Back to All Books
        </a>
    </div>
</div>

<jsp:include page="/footer.jsp" />

