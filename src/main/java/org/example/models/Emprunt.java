package org.example.models;

import java.time.LocalDateTime;

public class Emprunt {

    private int idEmp;
    private LocalDateTime dateEmp;
    private LocalDateTime dateRetour;
    private Reservation reservation;

    public Emprunt() {
    }

    public Emprunt(int idEmp, LocalDateTime dateEmp, LocalDateTime dateRetour) {
        this.idEmp = idEmp;
        this.dateEmp = dateEmp;
        this.dateRetour = dateRetour;
    }

    public Emprunt(int idEmp, LocalDateTime dateEmp, LocalDateTime dateRetour, Reservation reservation) {
        this.idEmp = idEmp;
        this.dateEmp = dateEmp;
        this.dateRetour = dateRetour;
        this.reservation = reservation;
    }


    public int getIdEmp() {
        return idEmp;
    }

    public void setIdEmp(int idEmp) {
        this.idEmp = idEmp;
    }

    public LocalDateTime getDateEmp() {
        return dateEmp;
    }

    public void setDateEmp(LocalDateTime dateEmp) {
        this.dateEmp = dateEmp;
    }

    public LocalDateTime getDateRetour() {
        return dateRetour;
    }

    public void setDateRetour(LocalDateTime dateRetour) {
        this.dateRetour = dateRetour;
    }

    public Reservation getReservation() {
        return reservation;
    }

    public void setReservation(Reservation reservation) {
        this.reservation = reservation;
    }

    @Override
    public String toString() {
        return "Emprunt{" +
                "idEmp=" + idEmp +
                ", dateEmp=" + dateEmp +
                ", dateRetour=" + dateRetour +
                ", reservation=" + reservation +
                '}';
    }
}

