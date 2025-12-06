package org.example.controllers;

import org.example.dao.LivreDAO;
import org.example.dao.LivreDAOImpl;
import org.example.models.Livre;
import org.example.models.Personne;
import org.example.models.Etudiant;
import org.example.models.Enseignant;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "BookManagementServlet", urlPatterns = {
    "/app/books",
    "/app/books/add",
    "/app/books/edit",
    "/app/books/delete",
    "/app/books/search"
})
public class BookManagementServlet extends HttpServlet {

    private LivreDAO livreDAO;

    @Override
    public void init() throws ServletException {
        super.init();
        livreDAO = new LivreDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        Personne user = (Personne) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String path = request.getServletPath();

        switch (path) {
            case "/app/books":
                listBooks(request, response, user);
                break;
            case "/app/books/add":
                if (isAdmin(user)) {
                    showAddForm(request, response);
                } else {
                    response.sendRedirect(request.getContextPath() + "/app/books");
                }
                break;
            case "/app/books/edit":
                if (isAdmin(user)) {
                    showEditForm(request, response);
                } else {
                    response.sendRedirect(request.getContextPath() + "/app/books");
                }
                break;
            case "/app/books/delete":
                if (isAdmin(user)) {
                    deleteBook(request, response);
                } else {
                    response.sendRedirect(request.getContextPath() + "/app/books");
                }
                break;
            case "/app/books/search":
                showSearchPage(request, response, user);
                break;
            default:
                listBooks(request, response, user);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        Personne user = (Personne) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String path = request.getServletPath();

        if ("/app/books/add".equals(path) && isAdmin(user)) {
            addBook(request, response);
        } else if ("/app/books/edit".equals(path) && isAdmin(user)) {
            updateBook(request, response);
        } else if ("/app/books/search".equals(path)) {
            searchBooks(request, response, user);
        }
    }

    private void listBooks(HttpServletRequest request, HttpServletResponse response, Personne user)
            throws ServletException, IOException {

        List<Livre> books = livreDAO.findAll();
        request.setAttribute("books", books);
        request.setAttribute("isAdmin", isAdmin(user));
        request.getRequestDispatcher("/views/listBooks.jsp").forward(request, response);
    }

    private void showAddForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("/views/addBook.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String isbn = request.getParameter("isbn");
        Livre livre = livreDAO.findByIsbn(isbn);

        if (livre == null) {
            request.setAttribute("errorMessage", "Book not found");
            listBooks(request, response, (Personne) request.getSession().getAttribute("user"));
            return;
        }

        request.setAttribute("book", livre);
        request.getRequestDispatcher("/views/editBook.jsp").forward(request, response);
    }

    private void showSearchPage(HttpServletRequest request, HttpServletResponse response, Personne user)
            throws ServletException, IOException {

        List<Livre> books = livreDAO.findAll();
        request.setAttribute("books", books);
        request.setAttribute("showingAll", true);

        request.setAttribute("isStudent", user instanceof Etudiant);
        request.setAttribute("isTeacher", user instanceof Enseignant);
        request.setAttribute("canReserve", user instanceof Etudiant || user instanceof Enseignant);
        request.getRequestDispatcher("/views/searchBook.jsp").forward(request, response);
    }

    private void addBook(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String isbn = request.getParameter("isbn");
            String titre = request.getParameter("titre");
            String auteurs = request.getParameter("auteurs");

            Livre existing = livreDAO.findByIsbn(isbn);
            if (existing != null) {
                request.setAttribute("errorMessage", "A book with this ISBN already exists!");
                request.getRequestDispatcher("/views/addBook.jsp").forward(request, response);
                return;
            }

            Livre livre = new Livre(isbn, titre, auteurs);
            boolean success = livreDAO.save(livre);

            if (success) {
                request.setAttribute("successMessage", "Book added successfully!");
            } else {
                request.setAttribute("errorMessage", "Failed to add book");
            }

        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
        }

        listBooks(request, response, (Personne) request.getSession().getAttribute("user"));
    }

    private void updateBook(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String isbn = request.getParameter("isbn");
            String titre = request.getParameter("titre");
            String auteurs = request.getParameter("auteurs");

            Livre livre = livreDAO.findByIsbn(isbn);

            if (livre != null) {
                livre.setTitre(titre);
                livre.setAuteurs(auteurs);

                boolean success = livreDAO.update(livre);

                if (success) {
                    request.setAttribute("successMessage", "Book updated successfully!");
                } else {
                    request.setAttribute("errorMessage", "Failed to update book");
                }
            } else {
                request.setAttribute("errorMessage", "Book not found");
            }

        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
        }

        listBooks(request, response, (Personne) request.getSession().getAttribute("user"));
    }

    private void deleteBook(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String isbn = request.getParameter("isbn");
            boolean success = livreDAO.delete(isbn);

            if (success) {
                request.setAttribute("successMessage", "Book deleted successfully!");
            } else {
                request.setAttribute("errorMessage", "Failed to delete book");
            }

        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
        }

        listBooks(request, response, (Personne) request.getSession().getAttribute("user"));
    }

    private void searchBooks(HttpServletRequest request, HttpServletResponse response, Personne user)
            throws ServletException, IOException {

        String searchTitle = request.getParameter("searchTitle");

        if (searchTitle != null && !searchTitle.trim().isEmpty()) {
            List<Livre> books = livreDAO.findByTitre(searchTitle.trim());
            request.setAttribute("books", books);
            request.setAttribute("searchTitle", searchTitle);
            request.setAttribute("searched", true);
        }

        request.setAttribute("isStudent", user instanceof Etudiant);
        request.setAttribute("isTeacher", user instanceof Enseignant);
        request.setAttribute("canReserve", user instanceof Etudiant || user instanceof Enseignant);
        request.getRequestDispatcher("/views/searchBook.jsp").forward(request, response);
    }

    private boolean isAdmin(Personne user) {
        return user != null && !(user instanceof Etudiant) && !(user instanceof Enseignant);
    }
}

