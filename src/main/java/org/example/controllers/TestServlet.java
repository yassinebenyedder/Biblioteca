package org.example.controllers;

import org.example.utils.DBConnection;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;

@WebServlet(name = "TestServlet", urlPatterns = {"/test"})
public class TestServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        out.println("<!DOCTYPE html>");
        out.println("<html>");
        out.println("<head>");
        out.println("<title>Database Connection Test</title>");
        out.println("<style>");
        out.println("body { font-family: Arial, sans-serif; padding: 40px; background: #f5f5f5; }");
        out.println(".box { background: white; padding: 30px; border-radius: 10px; max-width: 600px; margin: 0 auto; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }");
        out.println(".success { color: #28a745; font-size: 24px; }");
        out.println(".error { color: #dc3545; font-size: 24px; }");
        out.println(".info { margin-top: 20px; padding: 15px; background: #f8f9fa; border-radius: 5px; }");
        out.println("a { display: inline-block; margin-top: 20px; padding: 10px 20px; background: #667eea; color: white; text-decoration: none; border-radius: 5px; }");
        out.println("</style>");
        out.println("</head>");
        out.println("<body>");
        out.println("<div class='box'>");
        out.println("<h1>🔍 Database Connection Test</h1>");

        try {
            Connection conn = DBConnection.getConnection();
            if (conn != null && !conn.isClosed()) {
                out.println("<p class='success'>✅ SUCCESS! Database connection established!</p>");
                out.println("<div class='info'>");
                out.println("<strong>Connection Details:</strong><br>");
                out.println("Database: biblio<br>");
                out.println("Host: localhost:3306<br>");
                out.println("Driver: MySQL Connector/J<br>");
                out.println("Status: Connected ✓");
                out.println("</div>");
                DBConnection.closeConnection(conn);
            } else {
                out.println("<p class='error'>❌ ERROR: Connection is null or closed</p>");
            }
        } catch (Exception e) {
            out.println("<p class='error'>❌ ERROR: Failed to connect to database!</p>");
            out.println("<div class='info'>");
            out.println("<strong>Error Message:</strong><br>");
            out.println(e.getMessage());
            out.println("</div>");
            out.println("<div class='info'>");
            out.println("<strong>Troubleshooting:</strong><br>");
            out.println("1. Make sure MySQL/XAMPP is running<br>");
            out.println("2. Check if 'biblio' database exists<br>");
            out.println("3. Verify MySQL is running on port 3306<br>");
            out.println("4. Check username/password (default: root/empty)");
            out.println("</div>");
        }

        out.println("<a href='" + request.getContextPath() + "'>← Back to Home</a>");
        out.println("<a href='" + request.getContextPath() + "/books' style='margin-left: 10px;'>View Books</a>");
        out.println("</div>");
        out.println("</body>");
        out.println("</html>");
    }
}
