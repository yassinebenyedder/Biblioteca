package org.example.dao;

import org.example.models.Reservation;
import java.util.List;

public interface ReservationDAO {

    boolean reserver(Reservation reservation);

    boolean annuler(int idRes);

    Reservation findById(int idRes);

    List<Reservation> findByPersonne(int idPers);

    List<Reservation> findByLivre(String isbn);

    List<Reservation> findAll();

    boolean update(Reservation reservation);
}

