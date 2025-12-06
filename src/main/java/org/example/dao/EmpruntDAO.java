package org.example.dao;

import org.example.models.Emprunt;
import java.util.List;

public interface EmpruntDAO {

    boolean emprunter(Emprunt emprunt);

    boolean retourner(int idEmp);

    Emprunt findById(int idEmp);

    List<Emprunt> listerEmprunts();

    List<Emprunt> findActiveEmprunts();

    List<Emprunt> findCompletedEmprunts();

    List<Emprunt> findByReservation(int idRes);

    boolean update(Emprunt emprunt);
}
