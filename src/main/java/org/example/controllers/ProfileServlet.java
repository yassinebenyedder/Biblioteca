package org.example.controllers;

import org.example.dao.PersonneDAO;
import org.example.dao.PersonneDAOImpl;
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

@WebServlet(name = "ProfileServlet", urlPatterns = {
    "/app/profile",
    "/app/profile/edit",
    "/app/profile/update-password"
})
public class ProfileServlet extends HttpServlet {

    private PersonneDAO personneDAO;

    @Override
    public void init() throws ServletException {
        super.init();
        personneDAO = new PersonneDAOImpl();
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

        if ("/app/profile".equals(path)) {
            showProfile(request, response, user);
        } else {
            response.sendRedirect(request.getContextPath() + "/app/profile");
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

        if ("/app/profile/edit".equals(path)) {
            updateProfile(request, response, user, session);
        } else if ("/app/profile/update-password".equals(path)) {
            updatePassword(request, response, user, session);
        }
    }

    private void showProfile(HttpServletRequest request, HttpServletResponse response, Personne user)
            throws ServletException, IOException {

        request.setAttribute("user", user);
        request.setAttribute("userType", getUserType(user));
        request.setAttribute("isStudent", user instanceof Etudiant);
        request.setAttribute("isTeacher", user instanceof Enseignant);

        if (user instanceof Etudiant) {
            Etudiant student = (Etudiant) user;
            request.setAttribute("classe", student.getClasse());
        } else if (user instanceof Enseignant) {
            Enseignant teacher = (Enseignant) user;
            request.setAttribute("grade", teacher.getGrade());
            request.setAttribute("departement", teacher.getDepartement());
        }

        request.getRequestDispatcher("/views/profile.jsp").forward(request, response);
    }

    private void updateProfile(HttpServletRequest request, HttpServletResponse response,
                               Personne user, HttpSession session)
            throws ServletException, IOException {

        try {
            String nom = request.getParameter("nom");
            String prenom = request.getParameter("prenom");
            String email = request.getParameter("email");
            String adresse = request.getParameter("adresse");
            String telephone = request.getParameter("telephone");

            if (nom == null || nom.trim().isEmpty() ||
                prenom == null || prenom.trim().isEmpty() ||
                email == null || email.trim().isEmpty()) {
                request.setAttribute("errorMessage", "Please fill in all required fields!");
                showProfile(request, response, user);
                return;
            }

            user.setNom(nom);
            user.setPrenom(prenom);
            user.setEmail(email);
            user.setAdresse(adresse);

            try {
                user.setTelephone(Long.parseLong(telephone));
            } catch (NumberFormatException e) {
                request.setAttribute("errorMessage", "Invalid telephone number format!");
                showProfile(request, response, user);
                return;
            }

            if (user instanceof Etudiant) {
                String classe = request.getParameter("classe");
                if (classe != null && !classe.trim().isEmpty()) {
                    ((Etudiant) user).setClasse(classe);
                }
            }

            if (user instanceof Enseignant) {
                String grade = request.getParameter("grade");
                String departement = request.getParameter("departement");
                if (grade != null && !grade.trim().isEmpty()) {
                    ((Enseignant) user).setGrade(grade);
                }
                if (departement != null && !departement.trim().isEmpty()) {
                    ((Enseignant) user).setDepartement(departement);
                }
            }

            boolean success = personneDAO.update(user);

            if (success) {
                session.setAttribute("user", user);
                request.setAttribute("successMessage", "Profile updated successfully!");
            } else {
                request.setAttribute("errorMessage", "Failed to update profile!");
            }

        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
        }

        showProfile(request, response, user);
    }

    private void updatePassword(HttpServletRequest request, HttpServletResponse response,
                                Personne user, HttpSession session)
            throws ServletException, IOException {

        try {
            String currentPassword = request.getParameter("currentPassword");
            String newPassword = request.getParameter("newPassword");
            String confirmPassword = request.getParameter("confirmPassword");

            if (currentPassword == null || currentPassword.trim().isEmpty() ||
                newPassword == null || newPassword.trim().isEmpty() ||
                confirmPassword == null || confirmPassword.trim().isEmpty()) {
                request.setAttribute("errorMessage", "Please fill in all password fields!");
                showProfile(request, response, user);
                return;
            }

            if (!currentPassword.equals(user.getPass())) {
                request.setAttribute("errorMessage", "Current password is incorrect!");
                showProfile(request, response, user);
                return;
            }

            if (!newPassword.equals(confirmPassword)) {
                request.setAttribute("errorMessage", "New passwords do not match!");
                showProfile(request, response, user);
                return;
            }

            if (newPassword.equals(currentPassword)) {
                request.setAttribute("errorMessage", "New password must be different from current password!");
                showProfile(request, response, user);
                return;
            }

            if (newPassword.length() < 6) {
                request.setAttribute("errorMessage", "Password must be at least 6 characters long!");
                showProfile(request, response, user);
                return;
            }

            user.setPass(newPassword);
            boolean success = personneDAO.update(user);

            if (success) {
                session.setAttribute("user", user);
                request.setAttribute("successMessage", "Password updated successfully!");
            } else {
                request.setAttribute("errorMessage", "Failed to update password!");
            }

        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
        }

        showProfile(request, response, user);
    }

    private String getUserType(Personne user) {
        if (user instanceof Etudiant) {
            return "Student";
        } else if (user instanceof Enseignant) {
            return "Teacher";
        }
        return "User";
    }
}

