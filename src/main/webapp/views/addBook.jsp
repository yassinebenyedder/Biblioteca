<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="/header.jsp" />

<div class="container" style="padding: 3rem 2rem;">
    <!-- Page Header -->
    <div class="welcome-section" style="background: #ffffff; border: 1px solid #e0e0e0; padding: 2rem; margin-bottom: 2rem;">
        <h1 style="font-size: 2rem; font-weight: 700; color: #000000; margin-bottom: 0.5rem;">Add New Book</h1>
        <p style="color: #666666; font-size: 1rem;">Add a new book to the library collection</p>
    </div>

    <!-- Error Message -->
    <c:if test="${not empty errorMessage}">
        <div style="background: #ff0000; color: #ffffff; padding: 1rem; margin-bottom: 1.5rem; text-align: center;">
            ${errorMessage}
        </div>
    </c:if>

    <!-- Add Book Form -->
    <div style="background: #ffffff; border: 1px solid #e0e0e0; padding: 3rem; max-width: 800px; margin: 0 auto;">
        <form action="${pageContext.request.contextPath}/app/books/add" method="post">

            <!-- ISBN -->
            <div style="margin-bottom: 1.5rem;">
                <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                    ISBN *
                </label>
                <input type="text" name="isbn" required pattern="[0-9\-]+"
                       style="width: 100%; padding: 0.9rem; border: 1px solid #e0e0e0; background: #ffffff; font-size: 1rem; color: #000000; font-family: monospace;"
                       placeholder="e.g., 978-0134685991">
                <small style="display: block; margin-top: 0.3rem; color: #666666; font-size: 0.85rem;">
                    International Standard Book Number (ISBN-10 or ISBN-13)
                </small>
            </div>

            <!-- Title -->
            <div style="margin-bottom: 1.5rem;">
                <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                    Book Title *
                </label>
                <input type="text" name="titre" required
                       style="width: 100%; padding: 0.9rem; border: 1px solid #e0e0e0; background: #ffffff; font-size: 1rem; color: #000000; font-family: inherit;"
                       placeholder="Enter book title">
            </div>

            <!-- Authors -->
            <div style="margin-bottom: 1.5rem;">
                <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; font-size: 0.9rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
                    Author(s) *
                </label>
                <input type="text" name="auteurs" required
                       style="width: 100%; padding: 0.9rem; border: 1px solid #e0e0e0; background: #ffffff; font-size: 1rem; color: #000000; font-family: inherit;"
                       placeholder="e.g., John Doe, Jane Smith">
                <small style="display: block; margin-top: 0.3rem; color: #666666; font-size: 0.85rem;">
                    Separate multiple authors with commas
                </small>
            </div>

            <!-- Info Box -->
            <div style="background: #f5f5f5; border: 1px solid #e0e0e0; padding: 1.5rem; margin-bottom: 2rem;">
                <p style="font-size: 0.9rem; color: #666666; margin: 0;">
                    <strong style="color: #000000;">Note:</strong> Make sure the ISBN is unique. If a book with this ISBN already exists, the operation will fail.
                </p>
            </div>

            <!-- Form Actions -->
            <div style="display: flex; gap: 1rem; margin-top: 2rem;">
                <button type="submit"
                        style="flex: 1; background: #000000; color: #ffffff; padding: 1rem; border: none; font-size: 0.95rem; font-weight: 600; cursor: pointer; text-transform: uppercase; letter-spacing: 0.5px; font-family: inherit;">
                    Add Book
                </button>
                <a href="${pageContext.request.contextPath}/app/books"
                   style="flex: 1; background: #ffffff; color: #000000; padding: 1rem; border: 1px solid #e0e0e0; font-size: 0.95rem; font-weight: 600; text-transform: uppercase; letter-spacing: 0.5px; text-align: center; text-decoration: none; display: block;">
                    Cancel
                </a>
            </div>
        </form>
    </div>

    <!-- Help Section -->
    <div style="max-width: 800px; margin: 2rem auto; padding: 1.5rem; background: #f5f5f5; border: 1px solid #e0e0e0;">
        <h3 style="font-size: 1rem; font-weight: 700; margin-bottom: 1rem; color: #000000; text-transform: uppercase; letter-spacing: 0.5px;">
            ISBN Format Examples
        </h3>
        <ul style="color: #666666; font-size: 0.9rem; line-height: 1.8;">
            <li><strong>ISBN-13:</strong> 978-0134685991 (13 digits with hyphens)</li>
            <li><strong>ISBN-10:</strong> 0134685997 (10 digits with hyphens)</li>
            <li><strong>Without hyphens:</strong> 9780134685991 or 0134685997</li>
        </ul>
    </div>
</div>

<jsp:include page="/footer.jsp" />

