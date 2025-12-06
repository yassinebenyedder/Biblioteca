package org.example.dao;

import org.example.dao.ReservationDAO;
import org.example.dao.ReservationDAOImpl;
import org.example.models.Emprunt;
import org.example.models.Reservation;
import org.example.utils.DBConnection;

import java.sql.*;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

public class EmpruntDAOImpl implements EmpruntDAO {

    private final ReservationDAO reservationDAO = new ReservationDAOImpl();

    @Override
    public boolean emprunter(Emprunt emprunt) {
        Connection connection = null;
        PreparedStatement statement = null;

        try {
            connection = DBConnection.getConnection();
            String query = "INSERT INTO EMPRUNT (IDEMP, DATEEMP, DATERETOUR, IDRES) VALUES (?, ?, ?, ?)";

            statement = connection.prepareStatement(query);
            statement.setInt(1, emprunt.getIdEmp());
            statement.setTimestamp(2, Timestamp.valueOf(emprunt.getDateEmp()));

            if (emprunt.getDateRetour() != null) {
                statement.setTimestamp(3, Timestamp.valueOf(emprunt.getDateRetour()));
            } else {
                statement.setNull(3, Types.TIMESTAMP);
            }

            statement.setInt(4, emprunt.getReservation().getIdRes());

            int result = statement.executeUpdate();
            return result > 0;

        } catch (SQLException e) {
            System.err.println("Error creating loan: " + e.getMessage());
            e.printStackTrace();
            return false;
        } finally {
            closeResources(connection, statement, null);
        }
    }

    @Override
    public boolean retourner(int idEmp) {
        Connection connection = null;
        PreparedStatement statement = null;

        try {
            connection = DBConnection.getConnection();
            String query = "UPDATE EMPRUNT SET DATERETOUR=? WHERE IDEMP=?";

            statement = connection.prepareStatement(query);
            statement.setTimestamp(1, Timestamp.valueOf(LocalDateTime.now()));
            statement.setInt(2, idEmp);

            int result = statement.executeUpdate();
            return result > 0;

        } catch (SQLException e) {
            System.err.println("Error recording book return: " + e.getMessage());
            e.printStackTrace();
            return false;
        } finally {
            closeResources(connection, statement, null);
        }
    }

    @Override
    public Emprunt findById(int idEmp) {
        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;

        try {
            connection = DBConnection.getConnection();
            String query = "SELECT * FROM EMPRUNT WHERE IDEMP=?";

            statement = connection.prepareStatement(query);
            statement.setInt(1, idEmp);

            resultSet = statement.executeQuery();

            if (resultSet.next()) {
                return extractEmpruntFromResultSet(resultSet);
            }

        } catch (SQLException e) {
            System.err.println("Error finding loan by ID: " + e.getMessage());
            e.printStackTrace();
        } finally {
            closeResources(connection, statement, resultSet);
        }

        return null;
    }

    @Override
    public List<Emprunt> listerEmprunts() {
        List<Emprunt> emprunts = new ArrayList<>();
        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;

        try {
            connection = DBConnection.getConnection();
            String query = "SELECT * FROM EMPRUNT ORDER BY DATEEMP DESC";

            statement = connection.prepareStatement(query);
            resultSet = statement.executeQuery();

            while (resultSet.next()) {
                emprunts.add(extractEmpruntFromResultSet(resultSet));
            }

        } catch (SQLException e) {
            System.err.println("Error listing all loans: " + e.getMessage());
            e.printStackTrace();
        } finally {
            closeResources(connection, statement, resultSet);
        }

        return emprunts;
    }

    @Override
    public List<Emprunt> findActiveEmprunts() {
        List<Emprunt> emprunts = new ArrayList<>();
        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;

        try {
            connection = DBConnection.getConnection();
            String query = "SELECT * FROM EMPRUNT WHERE DATERETOUR IS NULL ORDER BY DATEEMP DESC";

            statement = connection.prepareStatement(query);
            resultSet = statement.executeQuery();

            while (resultSet.next()) {
                emprunts.add(extractEmpruntFromResultSet(resultSet));
            }

        } catch (SQLException e) {
            System.err.println("Error finding active loans: " + e.getMessage());
            e.printStackTrace();
        } finally {
            closeResources(connection, statement, resultSet);
        }

        return emprunts;
    }

    @Override
    public List<Emprunt> findCompletedEmprunts() {
        List<Emprunt> emprunts = new ArrayList<>();
        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;

        try {
            connection = DBConnection.getConnection();
            String query = "SELECT * FROM EMPRUNT WHERE DATERETOUR IS NOT NULL ORDER BY DATERETOUR DESC";

            statement = connection.prepareStatement(query);
            resultSet = statement.executeQuery();

            while (resultSet.next()) {
                emprunts.add(extractEmpruntFromResultSet(resultSet));
            }

        } catch (SQLException e) {
            System.err.println("Error finding completed loans: " + e.getMessage());
            e.printStackTrace();
        } finally {
            closeResources(connection, statement, resultSet);
        }

        return emprunts;
    }

    @Override
    public List<Emprunt> findByReservation(int idRes) {
        List<Emprunt> emprunts = new ArrayList<>();
        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;

        try {
            connection = DBConnection.getConnection();
            String query = "SELECT * FROM EMPRUNT WHERE IDRES=? ORDER BY DATEEMP DESC";

            statement = connection.prepareStatement(query);
            statement.setInt(1, idRes);

            resultSet = statement.executeQuery();

            while (resultSet.next()) {
                emprunts.add(extractEmpruntFromResultSet(resultSet));
            }

        } catch (SQLException e) {
            System.err.println("Error finding loans by reservation: " + e.getMessage());
            e.printStackTrace();
        } finally {
            closeResources(connection, statement, resultSet);
        }

        return emprunts;
    }

    @Override
    public boolean update(Emprunt emprunt) {
        Connection connection = null;
        PreparedStatement statement = null;

        try {
            connection = DBConnection.getConnection();
            String query = "UPDATE EMPRUNT SET DATEEMP=?, DATERETOUR=?, IDRES=? WHERE IDEMP=?";

            statement = connection.prepareStatement(query);
            statement.setTimestamp(1, Timestamp.valueOf(emprunt.getDateEmp()));

            if (emprunt.getDateRetour() != null) {
                statement.setTimestamp(2, Timestamp.valueOf(emprunt.getDateRetour()));
            } else {
                statement.setNull(2, Types.TIMESTAMP);
            }

            statement.setInt(3, emprunt.getReservation().getIdRes());
            statement.setInt(4, emprunt.getIdEmp());

            int result = statement.executeUpdate();
            return result > 0;

        } catch (SQLException e) {
            System.err.println("Error updating loan: " + e.getMessage());
            e.printStackTrace();
            return false;
        } finally {
            closeResources(connection, statement, null);
        }
    }

    private Emprunt extractEmpruntFromResultSet(ResultSet resultSet) throws SQLException {
        Emprunt emprunt = new Emprunt();
        emprunt.setIdEmp(resultSet.getInt("IDEMP"));

        Timestamp dateEmp = resultSet.getTimestamp("DATEEMP");
        if (dateEmp != null) {
            emprunt.setDateEmp(dateEmp.toLocalDateTime());
        }

        Timestamp dateRetour = resultSet.getTimestamp("DATERETOUR");
        if (dateRetour != null) {
            emprunt.setDateRetour(dateRetour.toLocalDateTime());
        }

        int idRes = resultSet.getInt("IDRES");
        Reservation reservation = reservationDAO.findById(idRes);
        emprunt.setReservation(reservation);

        return emprunt;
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
