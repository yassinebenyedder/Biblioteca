package org.example.controllers;

import org.example.dao.EmpruntDAO;
import org.example.dao.EmpruntDAOImpl;
import org.example.models.Emprunt;
import org.example.models.Etudiant;
import org.example.models.Enseignant;
import org.example.models.Personne;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "LoanManagementServlet", urlPatterns = {
    "/app/loans",
    "/app/loans/return"
})
public class LoanManagementServlet extends HttpServlet {

    private EmpruntDAO empruntDAO;

    @Override
    public void init() throws ServletException {
        super.init();
        empruntDAO = new EmpruntDAOImpl();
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

        if ("/app/loans".equals(path)) {
            if (isAdmin(user)) {
                listAllLoans(request, response);
            } else {
                listMyLoans(request, response, user);
            }
        } else if ("/app/loans/return".equals(path)) {
            if (isAdmin(user)) {
                processReturn(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/dashboard.jsp");
            }
        }
    }

    private void listAllLoans(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Emprunt> loans = empruntDAO.listerEmprunts();

        int totalLoans = loans.size();
        int activeLoans = 0;
        int returnedLoans = 0;

        for (Emprunt loan : loans) {
            if (loan.getDateRetour() == null) {
                activeLoans++;
            } else {
                returnedLoans++;
            }
        }

        request.setAttribute("loans", loans);
        request.setAttribute("totalLoans", totalLoans);
        request.setAttribute("activeLoans", activeLoans);
        request.setAttribute("returnedLoans", returnedLoans);
        request.getRequestDispatcher("/views/listLoans.jsp").forward(request, response);
    }

    private void listMyLoans(HttpServletRequest request, HttpServletResponse response, Personne user)
            throws ServletException, IOException {

        List<Emprunt> allLoans = empruntDAO.listerEmprunts();
        List<Emprunt> myLoans = new java.util.ArrayList<>();

        for (Emprunt loan : allLoans) {
            if (loan.getReservation() != null &&
                loan.getReservation().getPersonne() != null &&
                loan.getReservation().getPersonne().getIdPers() == user.getIdPers()) {
                myLoans.add(loan);
            }
        }

        int totalLoans = myLoans.size();
        int activeLoans = 0;
        int returnedLoans = 0;

        for (Emprunt loan : myLoans) {
            if (loan.getDateRetour() == null) {
                activeLoans++;
            } else {
                returnedLoans++;
            }
        }

        request.setAttribute("loans", myLoans);
        request.setAttribute("totalLoans", totalLoans);
        request.setAttribute("activeLoans", activeLoans);
        request.setAttribute("returnedLoans", returnedLoans);
        request.setAttribute("isMyLoans", true);
        request.getRequestDispatcher("/views/listLoans.jsp").forward(request, response);
    }

    private void processReturn(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int idEmp = Integer.parseInt(request.getParameter("id"));

            boolean success = empruntDAO.retourner(idEmp);

            if (success) {
                request.setAttribute("successMessage", "Book returned successfully!");
            } else {
                request.setAttribute("errorMessage", "Failed to process return.");
            }

        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
        }

        listAllLoans(request, response);
    }

    private boolean isAdmin(Personne user) {
        return user != null &&
               (("ADMIN".equals(user.getType())) || ("BIBLIOCATAIRE".equals(user.getType())));
    }
}

