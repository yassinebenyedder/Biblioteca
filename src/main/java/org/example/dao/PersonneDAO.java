package org.example.dao;

import org.example.models.Personne;
import java.util.List;

public interface PersonneDAO {

    boolean save(Personne personne);

    boolean update(Personne personne);

    boolean delete(int idPers);

    Personne findById(int idPers);

    List<Personne> findAll();

    Personne findByLogin(String login, String password);

    Personne findByLoginOnly(String login);
}

