<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    </div> <!-- Close main-container from header -->

    <!-- Footer -->
    <footer class="site-footer">
        <div class="footer-content">
            <div class="footer-section">
                <h3>📚 Biblioteca</h3>
                <p>Library Management System</p>
            </div>
            <div class="footer-section">
                <h4>Quick Links</h4>
                <ul>
                    <li><a href="<%= request.getContextPath() %>/dashboard.jsp">Dashboard</a></li>
                    <li><a href="<%= request.getContextPath() %>/app/books/search">Books</a></li>
                </ul>
            </div>
            <div class="footer-section">
                <h4>Contact</h4>
                <p>Email: support@biblio.com</p>
                <p>Phone: +216 12 345 678</p>
            </div>
        </div>
        <div class="footer-bottom">
            <p>&copy; 2025 Biblioteca Management System | Developed by Yassine Ben Yedder</p>
        </div>
    </footer>
</body>
</html>

