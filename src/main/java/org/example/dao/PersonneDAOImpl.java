package org.example.dao;

import org.example.models.Personne;
import org.example.models.Etudiant;
import org.example.models.Enseignant;
import org.example.utils.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PersonneDAOImpl implements PersonneDAO {

    @Override
    public boolean save(Personne personne) {
        Connection connection = null;
        PreparedStatement statement = null;

        try {
            connection = DBConnection.getConnection();
            String query = "INSERT INTO Personne (IDPERS, NOM, PRENOM, EMAIL, ADRESSE, TELEPHONE, LOGIN, PASS, TYPE) " +
                          "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

            statement = connection.prepareStatement(query);
            statement.setInt(1, personne.getIdPers());
            statement.setString(2, personne.getNom());
            statement.setString(3, personne.getPrenom());
            statement.setString(4, personne.getEmail());
            statement.setString(5, personne.getAdresse());
            statement.setLong(6, personne.getTelephone());
            statement.setString(7, personne.getLogin());
            statement.setString(8, personne.getPass());
            statement.setString(9, personne.getType() != null ? personne.getType() : "ETUDIANT");

            int result = statement.executeUpdate();
            return result > 0;

        } catch (SQLException e) {
            System.err.println("Error saving person: " + e.getMessage());
            e.printStackTrace();
            return false;
        } finally {
            closeResources(connection, statement, null);
        }
    }

    @Override
    public boolean update(Personne personne) {
        Connection connection = null;
        PreparedStatement statement = null;

        try {
            connection = DBConnection.getConnection();
            String query = "UPDATE Personne SET NOM=?, PRENOM=?, EMAIL=?, ADRESSE=?, TELEPHONE=?, LOGIN=?, PASS=?, TYPE=? " +
                          "WHERE IDPERS=?";

            statement = connection.prepareStatement(query);
            statement.setString(1, personne.getNom());
            statement.setString(2, personne.getPrenom());
            statement.setString(3, personne.getEmail());
            statement.setString(4, personne.getAdresse());
            statement.setLong(5, personne.getTelephone());
            statement.setString(6, personne.getLogin());
            statement.setString(7, personne.getPass());
            statement.setString(8, personne.getType() != null ? personne.getType() : "ETUDIANT");
            statement.setInt(9, personne.getIdPers());

            int result = statement.executeUpdate();
            return result > 0;

        } catch (SQLException e) {
            System.err.println("Error updating person: " + e.getMessage());
            e.printStackTrace();
            return false;
        } finally {
            closeResources(connection, statement, null);
        }
    }

    @Override
    public boolean delete(int idPers) {
        Connection connection = null;
        PreparedStatement statement = null;

        try {
            connection = DBConnection.getConnection();
            String query = "DELETE FROM Personne WHERE IDPERS=?";

            statement = connection.prepareStatement(query);
            statement.setInt(1, idPers);

            int result = statement.executeUpdate();
            return result > 0;

        } catch (SQLException e) {
            System.err.println("Error deleting person: " + e.getMessage());
            e.printStackTrace();
            return false;
        } finally {
            closeResources(connection, statement, null);
        }
    }

    @Override
    public Personne findById(int idPers) {
        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;

        try {
            connection = DBConnection.getConnection();
            String query = "SELECT * FROM Personne WHERE IDPERS=?";

            statement = connection.prepareStatement(query);
            statement.setInt(1, idPers);

            resultSet = statement.executeQuery();

            if (resultSet.next()) {
                return extractPersonneFromResultSet(resultSet);
            }

        } catch (SQLException e) {
            System.err.println("Error finding person by ID: " + e.getMessage());
            e.printStackTrace();
        } finally {
            closeResources(connection, statement, resultSet);
        }

        return null;
    }

    @Override
    public List<Personne> findAll() {
        List<Personne> personnes = new ArrayList<>();
        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;

        try {
            connection = DBConnection.getConnection();
            String query = "SELECT * FROM Personne";

            statement = connection.prepareStatement(query);
            resultSet = statement.executeQuery();

            while (resultSet.next()) {
                int idPers = resultSet.getInt("IDPERS");

                Etudiant etudiant = checkIfEtudiant(connection, idPers);
                if (etudiant != null) {
                    populatePersonneFields(etudiant, resultSet);
                    personnes.add(etudiant);
                    continue;
                }

                Enseignant enseignant = checkIfEnseignant(connection, idPers);
                if (enseignant != null) {
                    populatePersonneFields(enseignant, resultSet);
                    personnes.add(enseignant);
                    continue;
                }

                personnes.add(extractPersonneFromResultSet(resultSet));
            }

        } catch (SQLException e) {
            System.err.println("Error retrieving all persons: " + e.getMessage());
            e.printStackTrace();
        } finally {
            closeResources(connection, statement, resultSet);
        }

        return personnes;
    }

    @Override
    public Personne findByLogin(String login, String password) {
        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;

        try {
            connection = DBConnection.getConnection();
            String query = "SELECT * FROM Personne WHERE LOGIN=? AND PASS=?";

            statement = connection.prepareStatement(query);
            statement.setString(1, login);
            statement.setString(2, password);

            resultSet = statement.executeQuery();

            if (resultSet.next()) {
                int idPers = resultSet.getInt("IDPERS");

                Etudiant etudiant = checkIfEtudiant(connection, idPers);
                if (etudiant != null) {
                    populatePersonneFields(etudiant, resultSet);
                    return etudiant;
                }

                Enseignant enseignant = checkIfEnseignant(connection, idPers);
                if (enseignant != null) {
                    populatePersonneFields(enseignant, resultSet);
                    return enseignant;
                }

                return extractPersonneFromResultSet(resultSet);
            }

        } catch (SQLException e) {
            System.err.println("Error finding person by login: " + e.getMessage());
            e.printStackTrace();
        } finally {
            closeResources(null, statement, resultSet);
            if (connection != null) {
                DBConnection.closeConnection(connection);
            }
        }

        return null;
    }

    private Etudiant checkIfEtudiant(Connection connection, int idPers) throws SQLException {
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            String query = "SELECT CLASSE FROM ETUDIANT WHERE IDETUD=?";
            stmt = connection.prepareStatement(query);
            stmt.setInt(1, idPers);
            rs = stmt.executeQuery();

            if (rs.next()) {
                Etudiant etudiant = new Etudiant();
                etudiant.setClasse(rs.getString("CLASSE"));
                return etudiant;
            }
        } finally {
            if (rs != null) rs.close();
            if (stmt != null) stmt.close();
        }

        return null;
    }

    private Enseignant checkIfEnseignant(Connection connection, int idPers) throws SQLException {
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            String query = "SELECT GRADE, DEPARTEMENT FROM ENSEIGNANT WHERE IDENS=?";
            stmt = connection.prepareStatement(query);
            stmt.setInt(1, idPers);
            rs = stmt.executeQuery();

            if (rs.next()) {
                Enseignant enseignant = new Enseignant();
                enseignant.setGrade(rs.getString("GRADE"));
                enseignant.setDepartement(rs.getString("DEPARTEMENT"));
                return enseignant;
            }
        } finally {
            if (rs != null) rs.close();
            if (stmt != null) stmt.close();
        }

        return null;
    }

    private void populatePersonneFields(Personne personne, ResultSet resultSet) throws SQLException {
        personne.setIdPers(resultSet.getInt("IDPERS"));
        personne.setNom(resultSet.getString("NOM"));
        personne.setPrenom(resultSet.getString("PRENOM"));
        personne.setEmail(resultSet.getString("EMAIL"));
        personne.setAdresse(resultSet.getString("ADRESSE"));
        personne.setTelephone(resultSet.getLong("TELEPHONE"));
        personne.setLogin(resultSet.getString("LOGIN"));
        personne.setPass(resultSet.getString("PASS"));

        try {
            personne.setType(resultSet.getString("TYPE"));
        } catch (SQLException e) {
            personne.setType("ETUDIANT"); // Default if column doesn't exist
        }
    }

    @Override
    public Personne findByLoginOnly(String login) {
        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;

        try {
            connection = DBConnection.getConnection();
            String query = "SELECT * FROM Personne WHERE LOGIN=?";

            statement = connection.prepareStatement(query);
            statement.setString(1, login);

            resultSet = statement.executeQuery();

            if (resultSet.next()) {
                return extractPersonneFromResultSet(resultSet);
            }

        } catch (SQLException e) {
            System.err.println("Error finding person by login: " + e.getMessage());
            e.printStackTrace();
        } finally {
            closeResources(connection, statement, resultSet);
        }

        return null;
    }

    private Personne extractPersonneFromResultSet(ResultSet resultSet) throws SQLException {
        Personne personne = new Personne();
        personne.setIdPers(resultSet.getInt("IDPERS"));
        personne.setNom(resultSet.getString("NOM"));
        personne.setPrenom(resultSet.getString("PRENOM"));
        personne.setEmail(resultSet.getString("EMAIL"));
        personne.setAdresse(resultSet.getString("ADRESSE"));
        personne.setTelephone(resultSet.getLong("TELEPHONE"));
        personne.setLogin(resultSet.getString("LOGIN"));
        personne.setPass(resultSet.getString("PASS"));

        try {
            personne.setType(resultSet.getString("TYPE"));
        } catch (SQLException e) {
            personne.setType("ETUDIANT");
        }

        return personne;
    }

    private void closeResources(Connection connection, PreparedStatement statement, ResultSet resultSet) {
        try {
            if (resultSet != null) resultSet.close();
            if (statement != null) statement.close();
            if (connection != null) DBConnection.closeConnection(connection);
        } catch (SQLException e) {
            System.err.println("Error closing resources: " + e.getMessage());
        }
    }
}

