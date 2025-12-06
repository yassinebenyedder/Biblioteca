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
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.List;

@WebServlet(name = "UserManagementServlet", urlPatterns = {"/app/users", "/app/users/add", "/app/users/edit", "/app/users/delete"})
public class UserManagementServlet extends HttpServlet {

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

        if (!isAdmin(user)) {
            response.sendRedirect(request.getContextPath() + "/dashboard.jsp");
            return;
        }

        String path = request.getServletPath();

        switch (path) {
            case "/app/users":
                listUsers(request, response);
                break;
            case "/app/users/add":
                showAddForm(request, response);
                break;
            case "/app/users/edit":
                showEditForm(request, response);
                break;
            case "/app/users/delete":
                deleteUser(request, response);
                break;
            default:
                listUsers(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        Personne user = (Personne) session.getAttribute("user");

        if (!isAdmin(user)) {
            response.sendRedirect(request.getContextPath() + "/dashboard.jsp");
            return;
        }

        String path = request.getServletPath();

        if ("/app/users/add".equals(path)) {
            addUser(request, response);
        } else if ("/app/users/edit".equals(path)) {
            updateUser(request, response);
        }
    }

    private void listUsers(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Personne> users = personneDAO.findAll();
        request.setAttribute("users", users);
        request.getRequestDispatcher("/views/listUsers.jsp").forward(request, response);
    }

    private void showAddForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("/views/addUser.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int userId = Integer.parseInt(request.getParameter("id"));
        Personne personne = personneDAO.findById(userId);

        if (personne == null) {
            request.setAttribute("errorMessage", "User not found");
            listUsers(request, response);
            return;
        }

        request.setAttribute("user", personne);
        request.getRequestDispatcher("/views/editUser.jsp").forward(request, response);
    }

    private void addUser(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String userType = request.getParameter("userType");
            String nom = request.getParameter("nom");
            String prenom = request.getParameter("prenom");
            String email = request.getParameter("email");
            String adresse = request.getParameter("adresse");
            long telephone = Long.parseLong(request.getParameter("telephone"));
            String login = request.getParameter("login");
            String pass = request.getParameter("pass");

            Personne existing = personneDAO.findByLoginOnly(login);
            if (existing != null) {
                request.setAttribute("errorMessage", "Login already exists!");
                request.getRequestDispatcher("/views/addUser.jsp").forward(request, response);
                return;
            }

            int newId = getNextUserId();

            Personne personne;
            String typeValue;

            if ("etudiant".equalsIgnoreCase(userType)) {
                String classe = request.getParameter("classe");
                personne = new Etudiant(newId, nom, prenom, email, adresse, telephone, login, pass, classe);
                typeValue = "ETUDIANT";
            } else if ("enseignant".equalsIgnoreCase(userType)) {
                String grade = request.getParameter("grade");
                String departement = request.getParameter("departement");
                personne = new Enseignant(newId, nom, prenom, email, adresse, telephone, login, pass, grade, departement);
                typeValue = "ENSEIGNANT";
            } else if ("bibliocataire".equalsIgnoreCase(userType)) {
                personne = new Personne(newId, nom, prenom, email, adresse, telephone, login, pass);
                typeValue = "BIBLIOCATAIRE";
            } else {
                personne = new Personne(newId, nom, prenom, email, adresse, telephone, login, pass);
                typeValue = "ADMIN";
            }

            personne.setType(typeValue);
            boolean success = personneDAO.save(personne);

            if (success && personne instanceof Etudiant) {
                insertStudent(newId, ((Etudiant) personne).getClasse());
            } else if (success && personne instanceof Enseignant) {
                insertTeacher(newId, ((Enseignant) personne).getGrade(), ((Enseignant) personne).getDepartement());
            }

            if (success) {
                request.setAttribute("successMessage", "User added successfully!");
            } else {
                request.setAttribute("errorMessage", "Failed to add user");
            }

        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
        }

        listUsers(request, response);
    }

    private void updateUser(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int id = Integer.parseInt(request.getParameter("id"));
            String nom = request.getParameter("nom");
            String prenom = request.getParameter("prenom");
            String email = request.getParameter("email");
            String adresse = request.getParameter("adresse");
            long telephone = Long.parseLong(request.getParameter("telephone"));
            String login = request.getParameter("login");
            String pass = request.getParameter("pass");
            String userType = request.getParameter("userType");

            Personne personne = personneDAO.findById(id);

            if (personne != null) {
                personne.setNom(nom);
                personne.setPrenom(prenom);
                personne.setEmail(email);
                personne.setAdresse(adresse);
                personne.setTelephone(telephone);
                personne.setLogin(login);

                if (pass != null && !pass.trim().isEmpty()) {
                    personne.setPass(pass);
                }

                if (userType != null && !userType.isEmpty()) {
                    if ("etudiant".equalsIgnoreCase(userType)) {
                        personne.setType("ETUDIANT");
                    } else if ("enseignant".equalsIgnoreCase(userType)) {
                        personne.setType("ENSEIGNANT");
                    } else if ("bibliocataire".equalsIgnoreCase(userType)) {
                        personne.setType("BIBLIOCATAIRE");
                    } else if ("admin".equalsIgnoreCase(userType)) {
                        personne.setType("ADMIN");
                    }
                }

                boolean success = personneDAO.update(personne);

                if (success) {
                    request.setAttribute("successMessage", "User updated successfully!");
                } else {
                    request.setAttribute("errorMessage", "Failed to update user");
                }
            } else {
                request.setAttribute("errorMessage", "User not found");
            }

        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
        }

        listUsers(request, response);
    }

    private void deleteUser(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int id = Integer.parseInt(request.getParameter("id"));
            boolean success = personneDAO.delete(id);

            if (success) {
                request.setAttribute("successMessage", "User deleted successfully!");
            } else {
                request.setAttribute("errorMessage", "Failed to delete user");
            }

        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
        }

        listUsers(request, response);
    }

    private boolean isAdmin(Personne user) {
        return user != null && "ADMIN".equals(user.getType());
    }

    private int getNextUserId() {
        List<Personne> users = personneDAO.findAll();
        int maxId = 0;
        for (Personne p : users) {
            if (p.getIdPers() > maxId) {
                maxId = p.getIdPers();
            }
        }
        return maxId + 1;
    }

    private void insertStudent(int idEtud, String classe) {
        Connection connection = null;
        PreparedStatement statement = null;

        try {
            connection = org.example.utils.DBConnection.getConnection();
            String query = "INSERT INTO ETUDIANT (IDETUD, CLASSE) VALUES (?, ?)";
            statement = connection.prepareStatement(query);
            statement.setInt(1, idEtud);
            statement.setString(2, classe);
            statement.executeUpdate();
        } catch (SQLException e) {
            System.err.println("Error inserting student: " + e.getMessage());
        } finally {
            closeResources(connection, statement);
        }
    }

    private void insertTeacher(int idEns, String grade, String departement) {
        Connection connection = null;
        PreparedStatement statement = null;

        try {
            connection = org.example.utils.DBConnection.getConnection();
            String query = "INSERT INTO ENSEIGNANT (IDENS, GRADE, DEPARTEMENT) VALUES (?, ?, ?)";
            statement = connection.prepareStatement(query);
            statement.setInt(1, idEns);
            statement.setString(2, grade);
            statement.setString(3, departement);
            statement.executeUpdate();
        } catch (SQLException e) {
            System.err.println("Error inserting teacher: " + e.getMessage());
        } finally {
            closeResources(connection, statement);
        }
    }

    private void closeResources(Connection connection, PreparedStatement statement) {
        try {
            if (statement != null) statement.close();
            if (connection != null) org.example.utils.DBConnection.closeConnection(connection);
        } catch (SQLException e) {
            System.err.println("Error closing resources: " + e.getMessage());
        }
    }
}

