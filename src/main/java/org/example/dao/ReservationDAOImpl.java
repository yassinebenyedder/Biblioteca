package org.example.dao;

import org.example.models.Reservation;
import org.example.models.Livre;
import org.example.models.Personne;
import org.example.utils.DBConnection;

import java.sql.*;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

public class ReservationDAOImpl implements ReservationDAO {

    private LivreDAO livreDAO = new LivreDAOImpl();
    private PersonneDAO personneDAO = new PersonneDAOImpl();

    @Override
    public boolean reserver(Reservation reservation) {
        Connection connection = null;
        PreparedStatement statement = null;

        try {
            connection = DBConnection.getConnection();
            String query = "INSERT INTO RESERVATION (IDRES, DATERES, ISBN, IDPERS) VALUES (?, ?, ?, ?)";

            statement = connection.prepareStatement(query);
            statement.setInt(1, reservation.getIdRes());
            statement.setTimestamp(2, Timestamp.valueOf(reservation.getDateRes()));
            statement.setString(3, reservation.getLivre().getIsbn());
            statement.setInt(4, reservation.getPersonne().getIdPers());

            int result = statement.executeUpdate();
            return result > 0;

        } catch (SQLException e) {
            System.err.println("Error creating reservation: " + e.getMessage());
            e.printStackTrace();
            return false;
        } finally {
            closeResources(connection, statement, null);
        }
    }

    @Override
    public boolean annuler(int idRes) {
        Connection connection = null;
        PreparedStatement statement = null;

        try {
            connection = DBConnection.getConnection();
            String query = "DELETE FROM RESERVATION WHERE IDRES=?";

            statement = connection.prepareStatement(query);
            statement.setInt(1, idRes);

            int result = statement.executeUpdate();
            return result > 0;

        } catch (SQLException e) {
            System.err.println("Error cancelling reservation: " + e.getMessage());
            e.printStackTrace();
            return false;
        } finally {
            closeResources(connection, statement, null);
        }
    }

    @Override
    public Reservation findById(int idRes) {
        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;

        try {
            connection = DBConnection.getConnection();
            String query = "SELECT * FROM RESERVATION WHERE IDRES=?";

            statement = connection.prepareStatement(query);
            statement.setInt(1, idRes);

            resultSet = statement.executeQuery();

            if (resultSet.next()) {
                return extractReservationFromResultSet(resultSet);
            }

        } catch (SQLException e) {
            System.err.println("Error finding reservation by ID: " + e.getMessage());
            e.printStackTrace();
        } finally {
            closeResources(connection, statement, resultSet);
        }

        return null;
    }

    @Override
    public List<Reservation> findByPersonne(int idPers) {
        List<Reservation> reservations = new ArrayList<>();
        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;

        try {
            connection = DBConnection.getConnection();
            String query = "SELECT * FROM RESERVATION WHERE IDPERS=? ORDER BY DATERES DESC";

            statement = connection.prepareStatement(query);
            statement.setInt(1, idPers);

            resultSet = statement.executeQuery();

            while (resultSet.next()) {
                reservations.add(extractReservationFromResultSet(resultSet));
            }

        } catch (SQLException e) {
            System.err.println("Error finding reservations by person: " + e.getMessage());
            e.printStackTrace();
        } finally {
            closeResources(connection, statement, resultSet);
        }

        return reservations;
    }

    @Override
    public List<Reservation> findByLivre(String isbn) {
        List<Reservation> reservations = new ArrayList<>();
        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;

        try {
            connection = DBConnection.getConnection();
            String query = "SELECT * FROM RESERVATION WHERE ISBN=? ORDER BY DATERES DESC";

            statement = connection.prepareStatement(query);
            statement.setString(1, isbn);

            resultSet = statement.executeQuery();

            while (resultSet.next()) {
                reservations.add(extractReservationFromResultSet(resultSet));
            }

        } catch (SQLException e) {
            System.err.println("Error finding reservations by book: " + e.getMessage());
            e.printStackTrace();
        } finally {
            closeResources(connection, statement, resultSet);
        }

        return reservations;
    }

    @Override
    public List<Reservation> findAll() {
        List<Reservation> reservations = new ArrayList<>();
        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;

        try {
            connection = DBConnection.getConnection();
            String query = "SELECT * FROM RESERVATION ORDER BY DATERES DESC";

            statement = connection.prepareStatement(query);
            resultSet = statement.executeQuery();

            while (resultSet.next()) {
                reservations.add(extractReservationFromResultSet(resultSet));
            }

        } catch (SQLException e) {
            System.err.println("Error retrieving all reservations: " + e.getMessage());
            e.printStackTrace();
        } finally {
            closeResources(connection, statement, resultSet);
        }

        return reservations;
    }

    @Override
    public boolean update(Reservation reservation) {
        Connection connection = null;
        PreparedStatement statement = null;

        try {
            connection = DBConnection.getConnection();
            String query = "UPDATE RESERVATION SET DATERES=?, ISBN=?, IDPERS=? WHERE IDRES=?";

            statement = connection.prepareStatement(query);
            statement.setTimestamp(1, Timestamp.valueOf(reservation.getDateRes()));
            statement.setString(2, reservation.getLivre().getIsbn());
            statement.setInt(3, reservation.getPersonne().getIdPers());
            statement.setInt(4, reservation.getIdRes());

            int result = statement.executeUpdate();
            return result > 0;

        } catch (SQLException e) {
            System.err.println("Error updating reservation: " + e.getMessage());
            e.printStackTrace();
            return false;
        } finally {
            closeResources(connection, statement, null);
        }
    }

    private Reservation extractReservationFromResultSet(ResultSet resultSet) throws SQLException {
        Reservation reservation = new Reservation();
        reservation.setIdRes(resultSet.getInt("IDRES"));

        Timestamp timestamp = resultSet.getTimestamp("DATERES");
        if (timestamp != null) {
            reservation.setDateRes(timestamp.toLocalDateTime());
        }

        String isbn = resultSet.getString("ISBN");
        Livre livre = livreDAO.findByIsbn(isbn);
        reservation.setLivre(livre);

        int idPers = resultSet.getInt("IDPERS");
        Personne personne = personneDAO.findById(idPers);
        reservation.setPersonne(personne);

        return reservation;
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

