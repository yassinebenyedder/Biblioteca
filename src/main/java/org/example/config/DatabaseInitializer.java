package org.example.config;

import org.example.dao.PersonneDAO;
import org.example.dao.PersonneDAOImpl;
import org.example.dao.LivreDAO;
import org.example.dao.LivreDAOImpl;
import org.example.models.Personne;
import org.example.models.Etudiant;
import org.example.models.Enseignant;
import org.example.models.Livre;
import org.example.utils.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class DatabaseInitializer {

    private PersonneDAO personneDAO;
    private LivreDAO livreDAO;

    public DatabaseInitializer() {
        this.personneDAO = new PersonneDAOImpl();
        this.livreDAO = new LivreDAOImpl();
    }

    public void initializeDatabase() {
        System.out.println("🔄 Checking database initialization...");

        try {
            createDefaultAdmin();
            createDefaultStudents();
            createDefaultTeacher();
            createDefaultBooks();

            System.out.println("✅ Database initialization completed successfully");
        } catch (Exception e) {
            System.err.println("❌ Error during database initialization: " + e.getMessage());
            e.printStackTrace();
        }
    }

    private void createDefaultAdmin() {
        try {
            Personne admin = personneDAO.findByLoginOnly("admin");

            if (admin == null) {
                admin = new Personne(1, "Admin", "System", "admin@biblio.com",
                                    "123 Admin Street", 12345678, "admin", "admin123");

                if (personneDAO.save(admin)) {
                    System.out.println("👑 Created default admin user: admin/admin123");
                } else {
                    System.err.println("❌ Failed to create admin user");
                }
            } else {
                System.out.println("✓ Admin user already exists");
            }
        } catch (Exception e) {
            System.err.println("❌ Error creating admin: " + e.getMessage());
        }
    }

    private void createDefaultStudents() {
        try {
            Personne student1 = personneDAO.findByLoginOnly("yassine");

            if (student1 == null) {
                Etudiant yassine = new Etudiant(2, "Ben Yedder", "Yassine", "yassine@student.com",
                                                "456 Student Ave", 87654321, "yassine", "pass1234",
                                                "L2-Informatique");

                if (personneDAO.save(yassine)) {
                    insertStudent(2, "L2-Informatique");
                    System.out.println("👨‍🎓 Created default student: yassine/pass1234 (L2-Informatique)");
                } else {
                    System.err.println("❌ Failed to create student: yassine");
                }
            } else {
                System.out.println("✓ Student 'yassine' already exists");
            }

            Personne student2 = personneDAO.findByLoginOnly("marie");

            if (student2 == null) {
                Etudiant marie = new Etudiant(3, "Dupont", "Marie", "marie@student.com",
                                             "789 College Road", 11223344, "marie", "marie123",
                                             "L2-Informatique");

                if (personneDAO.save(marie)) {
                    insertStudent(3, "L2-Informatique");
                    System.out.println("👩‍🎓 Created default student: marie/marie123 (L2-Informatique)");
                } else {
                    System.err.println("❌ Failed to create student: marie");
                }
            } else {
                System.out.println("✓ Student 'marie' already exists");
            }
        } catch (Exception e) {
            System.err.println("❌ Error creating students: " + e.getMessage());
        }
    }

    private void createDefaultTeacher() {
        try {
            Personne teacher = personneDAO.findByLoginOnly("jmoreau");

            if (teacher == null) {
                Enseignant jean = new Enseignant(4, "Moreau", "Jean", "jean.moreau@teacher.com",
                                                 "321 Faculty Lane", 55667788, "jmoreau", "prof1234",
                                                 "Professeur", "Informatique");

                if (personneDAO.save(jean)) {
                    insertTeacher(4, "Professeur", "Informatique");
                    System.out.println("👨‍🏫 Created default teacher: jmoreau/prof1234 (Professeur - Informatique)");
                } else {
                    System.err.println("❌ Failed to create teacher: jmoreau");
                }
            } else {
                System.out.println("✓ Teacher 'jmoreau' already exists");
            }
        } catch (Exception e) {
            System.err.println("❌ Error creating teacher: " + e.getMessage());
        }
    }

    private void createDefaultBooks() {
        try {
            Livre book1 = livreDAO.findByIsbn("978-0134685991");
            if (book1 == null) {
                book1 = new Livre("978-0134685991", "Effective Java", "Joshua Bloch");
                if (livreDAO.save(book1)) {
                    System.out.println("📖 Created book: Effective Java");
                }
            } else {
                System.out.println("✓ Book 'Effective Java' already exists");
            }

            Livre book2 = livreDAO.findByIsbn("978-0596007126");
            if (book2 == null) {
                book2 = new Livre("978-0596007126", "Head First Design Patterns", "Freeman & Freeman");
                if (livreDAO.save(book2)) {
                    System.out.println("📖 Created book: Head First Design Patterns");
                }
            } else {
                System.out.println("✓ Book 'Head First Design Patterns' already exists");
            }
        } catch (Exception e) {
            System.err.println("❌ Error creating books: " + e.getMessage());
        }
    }

    private void insertStudent(int idEtud, String classe) {
        Connection connection = null;
        PreparedStatement statement = null;

        try {
            connection = DBConnection.getConnection();
            String query = "INSERT INTO ETUDIANT (IDETUD, CLASSE) VALUES (?, ?)";
            statement = connection.prepareStatement(query);
            statement.setInt(1, idEtud);
            statement.setString(2, classe);
            statement.executeUpdate();
        } catch (SQLException e) {
            if (!e.getMessage().contains("Duplicate entry")) {
                System.err.println("Error inserting student record: " + e.getMessage());
            }
        } finally {
            closeResources(connection, statement);
        }
    }

    private void insertTeacher(int idEns, String grade, String departement) {
        Connection connection = null;
        PreparedStatement statement = null;

        try {
            connection = DBConnection.getConnection();
            String query = "INSERT INTO ENSEIGNANT (IDENS, GRADE, DEPARTEMENT) VALUES (?, ?, ?)";
            statement = connection.prepareStatement(query);
            statement.setInt(1, idEns);
            statement.setString(2, grade);
            statement.setString(3, departement);
            statement.executeUpdate();
        } catch (SQLException e) {
            if (!e.getMessage().contains("Duplicate entry")) {
                System.err.println("Error inserting teacher record: " + e.getMessage());
            }
        } finally {
            closeResources(connection, statement);
        }
    }

    private void closeResources(Connection connection, PreparedStatement statement) {
        try {
            if (statement != null) statement.close();
            if (connection != null) DBConnection.closeConnection(connection);
        } catch (SQLException e) {
            System.err.println("Error closing resources: " + e.getMessage());
        }
    }
}

