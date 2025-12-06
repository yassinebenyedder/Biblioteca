package org.example.models;

import java.time.LocalDateTime;

public class Reservation {

    private int idRes;
    private LocalDateTime dateRes;
    private Livre livre;
    private Personne personne;

    public Reservation() {
    }

    public Reservation(int idRes, LocalDateTime dateRes) {
        this.idRes = idRes;
        this.dateRes = dateRes;
    }

    public Reservation(int idRes, LocalDateTime dateRes, Livre livre, Personne personne) {
        this.idRes = idRes;
        this.dateRes = dateRes;
        this.livre = livre;
        this.personne = personne;
    }


    public int getIdRes() {
        return idRes;
    }

    public void setIdRes(int idRes) {
        this.idRes = idRes;
    }

    public LocalDateTime getDateRes() {
        return dateRes;
    }

    public void setDateRes(LocalDateTime dateRes) {
        this.dateRes = dateRes;
    }

    public Livre getLivre() {
        return livre;
    }

    public void setLivre(Livre livre) {
        this.livre = livre;
    }

    public Personne getPersonne() {
        return personne;
    }

    public void setPersonne(Personne personne) {
        this.personne = personne;
    }

    @Override
    public String toString() {
        return "Reservation{" +
                "idRes=" + idRes +
                ", dateRes=" + dateRes +
                ", livre=" + livre +
                ", personne=" + personne +
                '}';
    }
}

