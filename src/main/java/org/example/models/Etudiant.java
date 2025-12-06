package org.example.models;

public class Etudiant extends Personne {

    private String classe;

    public Etudiant() {
        super();
    }

    public Etudiant(String classe) {
        super();
        this.classe = classe;
    }

    public Etudiant(int idPers, String nom, String prenom, String email,
                    String adresse, long telephone, String login, String pass, String classe) {
        super(idPers, nom, prenom, email, adresse, telephone, login, pass);
        this.classe = classe;
    }


    public String getClasse() {
        return classe;
    }

    public void setClasse(String classe) {
        this.classe = classe;
    }

    @Override
    public String toString() {
        return "Etudiant{" +
                "idPers=" + this.getIdPers() +
                ", nom='" + this.getNom() + '\'' +
                ", prenom='" + this.getPrenom() + '\'' +
                ", email='" + this.getEmail() + '\'' +
                ", adresse='" + this.getAdresse() + '\'' +
                ", telephone=" + this.getTelephone() +
                ", login='" + this.getLogin() + '\'' +
                ", pass='" + this.getPass() + '\'' +
                ", classe='" + classe + '\'' +
                '}';
    }
}

