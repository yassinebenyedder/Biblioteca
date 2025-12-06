package org.example.dao;

import org.example.models.Livre;
import org.example.utils.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class LivreDAOImpl implements LivreDAO {

    @Override
    public boolean save(Livre livre) {
        Connection connection = null;
        PreparedStatement statement = null;

        try {
            connection = DBConnection.getConnection();
            String query = "INSERT INTO Livre (ISBN, TITRE, AUTEURS) VALUES (?, ?, ?)";

            statement = connection.prepareStatement(query);
            statement.setString(1, livre.getIsbn());
            statement.setString(2, livre.getTitre());
            statement.setString(3, livre.getAuteurs());

            int result = statement.executeUpdate();
            return result > 0;

        } catch (SQLException e) {
            System.err.println("Error saving book: " + e.getMessage());
            e.printStackTrace();
            return false;
        } finally {
            closeResources(connection, statement, null);
        }
    }

    @Override
    public boolean update(Livre livre) {
        Connection connection = null;
        PreparedStatement statement = null;

        try {
            connection = DBConnection.getConnection();
            String query = "UPDATE Livre SET TITRE=?, AUTEURS=? WHERE ISBN=?";

            statement = connection.prepareStatement(query);
            statement.setString(1, livre.getTitre());
            statement.setString(2, livre.getAuteurs());
            statement.setString(3, livre.getIsbn());

            int result = statement.executeUpdate();
            return result > 0;

        } catch (SQLException e) {
            System.err.println("Error updating book: " + e.getMessage());
            e.printStackTrace();
            return false;
        } finally {
            closeResources(connection, statement, null);
        }
    }

    @Override
    public boolean delete(String isbn) {
        Connection connection = null;
        PreparedStatement statement = null;

        try {
            connection = DBConnection.getConnection();
            String query = "DELETE FROM Livre WHERE ISBN=?";

            statement = connection.prepareStatement(query);
            statement.setString(1, isbn);

            int result = statement.executeUpdate();
            return result > 0;

        } catch (SQLException e) {
            System.err.println("Error deleting book: " + e.getMessage());
            e.printStackTrace();
            return false;
        } finally {
            closeResources(connection, statement, null);
        }
    }

    @Override
    public Livre findByIsbn(String isbn) {
        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;

        try {
            connection = DBConnection.getConnection();
            String query = "SELECT * FROM Livre WHERE ISBN=?";

            statement = connection.prepareStatement(query);
            statement.setString(1, isbn);

            resultSet = statement.executeQuery();

            if (resultSet.next()) {
                return extractLivreFromResultSet(resultSet);
            }

        } catch (SQLException e) {
            System.err.println("Error finding book by ISBN: " + e.getMessage());
            e.printStackTrace();
        } finally {
            closeResources(connection, statement, resultSet);
        }

        return null;
    }

    @Override
    public List<Livre> findAll() {
        List<Livre> livres = new ArrayList<>();
        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;

        try {
            connection = DBConnection.getConnection();
            String query = "SELECT * FROM Livre ORDER BY TITRE";

            statement = connection.prepareStatement(query);
            resultSet = statement.executeQuery();

            while (resultSet.next()) {
                livres.add(extractLivreFromResultSet(resultSet));
            }

        } catch (SQLException e) {
            System.err.println("Error retrieving all books: " + e.getMessage());
            e.printStackTrace();
        } finally {
            closeResources(connection, statement, resultSet);
        }

        return livres;
    }

    @Override
    public List<Livre> findByTitre(String titre) {
        List<Livre> livres = new ArrayList<>();
        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;

        try {
            connection = DBConnection.getConnection();
            String query = "SELECT * FROM Livre WHERE TITRE LIKE ? ORDER BY TITRE";

            statement = connection.prepareStatement(query);
            statement.setString(1, "%" + titre + "%");

            resultSet = statement.executeQuery();

            while (resultSet.next()) {
                livres.add(extractLivreFromResultSet(resultSet));
            }

        } catch (SQLException e) {
            System.err.println("Error finding books by title: " + e.getMessage());
            e.printStackTrace();
        } finally {
            closeResources(connection, statement, resultSet);
        }

        return livres;
    }

    @Override
    public List<Livre> findByAuteur(String auteur) {
        List<Livre> livres = new ArrayList<>();
        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;

        try {
            connection = DBConnection.getConnection();
            String query = "SELECT * FROM Livre WHERE AUTEURS LIKE ? ORDER BY TITRE";

            statement = connection.prepareStatement(query);
            statement.setString(1, "%" + auteur + "%");

            resultSet = statement.executeQuery();

            while (resultSet.next()) {
                livres.add(extractLivreFromResultSet(resultSet));
            }

        } catch (SQLException e) {
            System.err.println("Error finding books by author: " + e.getMessage());
            e.printStackTrace();
        } finally {
            closeResources(connection, statement, resultSet);
        }

        return livres;
    }

    private Livre extractLivreFromResultSet(ResultSet resultSet) throws SQLException {
        Livre livre = new Livre();
        livre.setIsbn(resultSet.getString("ISBN"));
        livre.setTitre(resultSet.getString("TITRE"));
        livre.setAuteurs(resultSet.getString("AUTEURS"));
        return livre;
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

