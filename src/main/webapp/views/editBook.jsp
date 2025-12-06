<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/header.jsp" />

<div class="container" style="padding: 3rem 2rem;">
    <!-- Page Header -->
    <div class="welcome-section" style="background: #ffffff; border: 1px solid #e0e0e0; padding: 2rem; margin-bottom: 2rem;">
        <h1 style="font-size: 2rem; font-weight: 700; color: #000000; margin-bottom: 0.5rem;">Edit Book</h1>
        <p style="color: #666666; font-size: 1rem;">Update book information</p>
    </div>

    <!-- Error Message -->
    <c:if test="${not empty errorMessage}">
        <div style="background: #ff0000; color: #ffffff; padding: 1rem; margin-bottom: 1.5rem; text-align: center;">
            ${errorMessage}
        </div>
    </c:if>

    <!-- Edit Book Form -->
    <div style="background: #ffffff; border: 1px solid #e0e0e0; padding: 3rem; max-width: 800px; margin: 0 auto;">
        <c:if test="${not empty book}">
            <form action="${pageContext.request.contextPath}/app/books/edit" method="post">

                <!-- ISBN (Read-only) -->
                <div style="margin-bottom: 2rem; padding: 1rem; background: #f5f5f5; border: 1px solid #e0e0e0;">
                    <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                        ISBN (Cannot be changed)
                    </label>
                    <input type="text" name="isbn" value="${book.isbn}" readonly
                           style="width: 100%; padding: 0.9rem; border: 1px solid #e0e0e0; background: #f9f9f9; font-size: 1rem; color: #666666; font-family: monospace; cursor: not-allowed;">
                    <small style="display: block; margin-top: 0.5rem; color: #666666; font-size: 0.85rem;">
                        The ISBN is the unique identifier and cannot be modified
                    </small>
                </div>

                <!-- Title -->
                <div style="margin-bottom: 1.5rem;">
                    <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                        Book Title *
                    </label>
                    <input type="text" name="titre" value="${book.titre}" required
                           style="width: 100%; padding: 0.9rem; border: 1px solid #e0e0e0; background: #ffffff; font-size: 1rem; color: #000000; font-family: inherit;">
                </div>

                <!-- Authors -->
                <div style="margin-bottom: 1.5rem;">
                    <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                        Author(s) *
                    </label>
                    <input type="text" name="auteurs" value="${book.auteurs}" required
                           style="width: 100%; padding: 0.9rem; border: 1px solid #e0e0e0; background: #ffffff; font-size: 1rem; color: #000000; font-family: inherit;">
                    <small style="display: block; margin-top: 0.3rem; color: #666666; font-size: 0.85rem;">
                        Separate multiple authors with commas
                    </small>
                </div>

                <!-- Form Actions -->
                <div style="display: flex; gap: 1rem; margin-top: 2rem;">
                    <button type="submit"
                            style="flex: 1; background: #000000; color: #ffffff; padding: 1rem; border: none; font-size: 0.95rem; font-weight: 600; cursor: pointer; text-transform: uppercase; letter-spacing: 0.5px; font-family: inherit;">
                        Update Book
                    </button>
                    <a href="${pageContext.request.contextPath}/app/books"
                       style="flex: 1; background: #ffffff; color: #000000; padding: 1rem; border: 1px solid #e0e0e0; font-size: 0.95rem; font-weight: 600; text-transform: uppercase; letter-spacing: 0.5px; text-align: center; text-decoration: none; display: block;">
                        Cancel
                    </a>
                </div>
            </form>
        </c:if>

        <c:if test="${empty book}">
            <div style="text-align: center; padding: 3rem; color: #666666;">
                <p style="font-size: 1.2rem; margin-bottom: 1rem;">Book not found</p>
                <a href="${pageContext.request.contextPath}/app/books"
                   style="background: #000000; color: #ffffff; padding: 0.8rem 1.5rem; text-decoration: none; font-weight: 600; text-transform: uppercase; display: inline-block;">
                    Back to Book List
                </a>
            </div>
        </c:if>
    </div>

    <!-- Book Details Card -->
    <c:if test="${not empty book}">
        <div style="margin-top: 2rem; background: #f5f5f5; border: 1px solid #e0e0e0; padding: 2rem; max-width: 800px; margin-left: auto; margin-right: auto;">
            <h3 style="font-size: 1.1rem; font-weight: 700; margin-bottom: 1rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                Current Book Information
            </h3>
            <div style="display: grid; grid-template-columns: 1fr; gap: 1rem;">
                <div>
                    <p style="font-size: 0.85rem; color: #666666; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 0.3rem;">ISBN</p>
                    <p style="font-weight: 600; color: #000000; font-family: monospace;">${book.isbn}</p>
                </div>
                <div>
                    <p style="font-size: 0.85rem; color: #666666; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 0.3rem;">Title</p>
                    <p style="font-weight: 600; color: #000000;">${book.titre}</p>
                </div>
                <div>
                    <p style="font-size: 0.85rem; color: #666666; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 0.3rem;">Author(s)</p>
                    <p style="font-weight: 600; color: #000000;">${book.auteurs}</p>
                </div>
            </div>
        </div>
    </c:if>
</div>

<jsp:include page="/footer.jsp" />

