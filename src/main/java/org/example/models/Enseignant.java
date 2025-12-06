package org.example.models;

public class Enseignant extends Personne {

    private String grade;
    private String departement;

    public Enseignant() {
        super();
    }

    public Enseignant(String grade, String departement) {
        super();
        this.grade = grade;
        this.departement = departement;
    }

    public Enseignant(int idPers, String nom, String prenom, String email,
                      String adresse, long telephone, String login, String pass,
                      String grade, String departement) {
        super(idPers, nom, prenom, email, adresse, telephone, login, pass);
        this.grade = grade;
        this.departement = departement;
    }


    public String getGrade() {
        return grade;
    }

    public void setGrade(String grade) {
        this.grade = grade;
    }

    public String getDepartement() {
        return departement;
    }

    public void setDepartement(String departement) {
        this.departement = departement;
    }

    @Override
    public String toString() {
        return "Enseignant{" +
                "idPers=" + this.getIdPers() +
                ", nom='" + this.getNom() + '\'' +
                ", prenom='" + this.getPrenom() + '\'' +
                ", email='" + this.getEmail() + '\'' +
                ", adresse='" + this.getAdresse() + '\'' +
                ", telephone=" + this.getTelephone() +
                ", login='" + this.getLogin() + '\'' +
                ", pass='" + this.getPass() + '\'' +
                ", grade='" + grade + '\'' +
                ", departement='" + departement + '\'' +
                '}';
    }
}

