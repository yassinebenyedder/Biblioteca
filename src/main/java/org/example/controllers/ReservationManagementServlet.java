package org.example.controllers;

import org.example.dao.*;
import org.example.models.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@WebServlet(name = "ReservationManagementServlet", urlPatterns = {
    "/app/reservations",
    "/app/reservations/my",
    "/app/reservations/create",
    "/app/reservations/cancel",
    "/app/reservations/validate"
})
public class ReservationManagementServlet extends HttpServlet {

    private ReservationDAO reservationDAO;
    private LivreDAO livreDAO;
    private EmpruntDAO empruntDAO;

    @Override
    public void init() throws ServletException {
        super.init();
        reservationDAO = new ReservationDAOImpl();
        livreDAO = new LivreDAOImpl();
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

        switch (path) {
            case "/app/reservations":
                if (isAdmin(user)) {
                    listAllReservations(request, response);
                } else {
                    response.sendRedirect(request.getContextPath() + "/app/reservations/my");
                }
                break;
            case "/app/reservations/my":
                listMyReservations(request, response, user);
                break;
            case "/app/reservations/create":
                showCreateForm(request, response, user);
                break;
            case "/app/reservations/cancel":
                cancelReservation(request, response, user);
                break;
            case "/app/reservations/validate":
                if (isAdmin(user)) {
                    validateReservation(request, response);
                } else {
                    response.sendRedirect(request.getContextPath() + "/dashboard.jsp");
                }
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/dashboard.jsp");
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

        if ("/app/reservations/create".equals(path)) {
            createReservation(request, response, user);
        }
    }

    private void listAllReservations(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Reservation> allReservations = reservationDAO.findAll();
        List<Emprunt> allLoans = empruntDAO.listerEmprunts();

        List<Reservation> pendingReservations = new ArrayList<>();
        for (Reservation reservation : allReservations) {
            boolean hasLoan = false;
            for (Emprunt loan : allLoans) {
                if (loan.getReservation() != null &&
                    loan.getReservation().getIdRes() == reservation.getIdRes()) {
                    hasLoan = true;
                    break;
                }
            }
            if (!hasLoan) {
                pendingReservations.add(reservation);
            }
        }

        request.setAttribute("reservations", pendingReservations);
        request.getRequestDispatcher("/views/listReservations.jsp").forward(request, response);
    }

    private void listMyReservations(HttpServletRequest request, HttpServletResponse response, Personne user)
            throws ServletException, IOException {
        List<Reservation> reservations = reservationDAO.findByPersonne(user.getIdPers());

        List<Emprunt> allLoans = empruntDAO.listerEmprunts();
        List<Reservation> activeReservations = new ArrayList<>();

        for (Reservation reservation : reservations) {
            boolean hasLoan = false;
            for (Emprunt loan : allLoans) {
                if (loan.getReservation() != null &&
                    loan.getReservation().getIdRes() == reservation.getIdRes()) {
                    hasLoan = true;
                    break;
                }
            }
            if (!hasLoan) {
                activeReservations.add(reservation);
            }
        }

        request.setAttribute("reservations", activeReservations);
        request.getRequestDispatcher("/views/myReservations.jsp").forward(request, response);
    }

    private void showCreateForm(HttpServletRequest request, HttpServletResponse response, Personne user)
            throws ServletException, IOException {
        String isbn = request.getParameter("isbn");

        if (isbn != null && !isbn.trim().isEmpty()) {
            createReservationFromISBN(request, response, user, isbn);
        } else {
            response.sendRedirect(request.getContextPath() + "/app/books/search");
        }
    }

    private void createReservationFromISBN(HttpServletRequest request, HttpServletResponse response,
                                           Personne user, String isbn)
            throws ServletException, IOException {
        try {
            Livre livre = livreDAO.findByIsbn(isbn);

            if (livre == null) {
                request.setAttribute("errorMessage", "Book not found!");
                listMyReservations(request, response, user);
                return;
            }

            if (!isBookAvailable(livre.getIsbn())) {
                request.setAttribute("errorMessage", "This book is currently borrowed and not yet returned. Please try again later.");
                listMyReservations(request, response, user);
                return;
            }

            int nextResId = getNextReservationId();

            Reservation reservation = new Reservation();
            reservation.setIdRes(nextResId);
            reservation.setDateRes(LocalDateTime.now());
            reservation.setLivre(livre);
            reservation.setPersonne(user);

            boolean success = reservationDAO.reserver(reservation);

            if (success) {
                request.setAttribute("successMessage", "Book reserved successfully! You can view it in 'My Reservations'.");
            } else {
                request.setAttribute("errorMessage", "Failed to reserve book. It may already be reserved.");
            }
        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
        }
        listMyReservations(request, response, user);
    }

    private void createReservation(HttpServletRequest request, HttpServletResponse response, Personne user)
            throws ServletException, IOException {
        try {
            String isbn = request.getParameter("isbn");
            Livre livre = livreDAO.findByIsbn(isbn);

            if (livre == null) {
                request.setAttribute("errorMessage", "Book not found!");
                listMyReservations(request, response, user);
                return;
            }

            if (!isBookAvailable(livre.getIsbn())) {
                request.setAttribute("errorMessage", "This book is currently borrowed and not yet returned. Please try again later.");
                listMyReservations(request, response, user);
                return;
            }

            int nextResId = getNextReservationId();

            Reservation reservation = new Reservation();
            reservation.setIdRes(nextResId);
            reservation.setDateRes(LocalDateTime.now());
            reservation.setLivre(livre);
            reservation.setPersonne(user);

            boolean success = reservationDAO.reserver(reservation);

            if (success) {
                request.setAttribute("successMessage", "Book reserved successfully!");
            } else {
                request.setAttribute("errorMessage", "Failed to reserve book.");
            }
        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
        }
        listMyReservations(request, response, user);
    }

    private void cancelReservation(HttpServletRequest request, HttpServletResponse response, Personne user)
            throws ServletException, IOException {
        try {
            int idRes = Integer.parseInt(request.getParameter("id"));
            boolean success = reservationDAO.annuler(idRes);

            if (success) {
                request.setAttribute("successMessage", "Reservation cancelled!");
            } else {
                request.setAttribute("errorMessage", "Failed to cancel reservation.");
            }
        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
        }

        if (isAdmin(user)) {
            listAllReservations(request, response);
        } else {
            listMyReservations(request, response, user);
        }
    }

    private void validateReservation(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int idRes = Integer.parseInt(request.getParameter("id"));
            List<Reservation> allReservations = reservationDAO.findAll();
            Reservation reservation = allReservations.stream()
                .filter(r -> r.getIdRes() == idRes)
                .findFirst()
                .orElse(null);

            if (reservation == null) {
                request.setAttribute("errorMessage", "Reservation not found!");
                listAllReservations(request, response);
                return;
            }

            int nextLoanId = getNextLoanId();

            Emprunt emprunt = new Emprunt();
            emprunt.setIdEmp(nextLoanId);
            emprunt.setDateEmp(LocalDateTime.now());
            emprunt.setDateRetour(null);
            emprunt.setReservation(reservation);

            boolean loanCreated = empruntDAO.emprunter(emprunt);

            if (loanCreated) {
                request.setAttribute("successMessage", "Reservation validated! Loan created successfully.");
            } else {
                request.setAttribute("errorMessage", "Failed to create loan. Check the console for details.");
            }
        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
            e.printStackTrace();
        }
        listAllReservations(request, response);
    }

    private int getNextLoanId() {
        List<Emprunt> loans = empruntDAO.listerEmprunts();
        int maxId = 0;
        for (Emprunt e : loans) {
            if (e.getIdEmp() > maxId) {
                maxId = e.getIdEmp();
            }
        }
        return maxId + 1;
    }

    private int getNextReservationId() {
        List<Reservation> reservations = reservationDAO.findAll();
        int maxId = 0;
        for (Reservation r : reservations) {
            if (r.getIdRes() > maxId) {
                maxId = r.getIdRes();
            }
        }
        return maxId + 1;
    }

    private boolean isAdmin(Personne user) {
        return user != null &&
               (("ADMIN".equals(user.getType())) || ("BIBLIOCATAIRE".equals(user.getType())));
    }

    private boolean isBookAvailable(String isbn) {
        try {
            List<Reservation> allReservations = reservationDAO.findAll();
            List<Reservation> bookReservations = new ArrayList<>();

            for (Reservation res : allReservations) {
                if (res.getLivre() != null && isbn.equals(res.getLivre().getIsbn())) {
                    bookReservations.add(res);
                }
            }

            List<Emprunt> allLoans = empruntDAO.listerEmprunts();

            for (Reservation reservation : bookReservations) {
                for (Emprunt loan : allLoans) {
                    if (loan.getReservation() != null &&
                        loan.getReservation().getIdRes() == reservation.getIdRes()) {
                        if (loan.getDateRetour() == null) {
                            return false;
                        }
                    }
                }
            }

            return true;

        } catch (Exception e) {
            System.err.println("Error checking book availability: " + e.getMessage());
            return false;
        }
    }
}

