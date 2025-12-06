package org.example.dao;

import org.example.models.Livre;
import java.util.List;

public interface LivreDAO {

    boolean save(Livre livre);

    boolean update(Livre livre);

    boolean delete(String isbn);

    Livre findByIsbn(String isbn);

    List<Livre> findAll();

    List<Livre> findByTitre(String titre);

    List<Livre> findByAuteur(String auteur);
}

