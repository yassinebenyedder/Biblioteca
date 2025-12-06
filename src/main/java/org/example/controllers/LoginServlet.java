package org.example.controllers;

import org.example.dao.PersonneDAO;
import org.example.dao.PersonneDAOImpl;
import org.example.models.Personne;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet(name = "LoginServlet", urlPatterns = {"/login"})
public class LoginServlet extends HttpServlet {

    private PersonneDAO personneDAO;

    @Override
    public void init() throws ServletException {
        super.init();
        personneDAO = new PersonneDAOImpl();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String login = request.getParameter("login");
        String password = request.getParameter("pass");

        if (login == null || login.trim().isEmpty() || password == null || password.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Veuillez entrer à la fois un identifiant et un mot de passe.");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
            return;
        }

        Personne user = personneDAO.findByLogin(login.trim(), password);

        if (user != null) {
            HttpSession session = request.getSession(true);
            session.setAttribute("user", user);
            session.setAttribute("userId", user.getIdPers());
            session.setAttribute("userName", user.getPrenom() + " " + user.getNom());
            session.setAttribute("userLogin", user.getLogin());

            session.setMaxInactiveInterval(30 * 60);

            response.sendRedirect(request.getContextPath() + "/accueil");
        } else {
            request.setAttribute("errorMessage", "Identifiant ou mot de passe invalide. Veuillez réessayer.");
            request.setAttribute("loginValue", login);
            request.getRequestDispatcher("/login.jsp").forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/login.jsp").forward(request, response);
    }
}
