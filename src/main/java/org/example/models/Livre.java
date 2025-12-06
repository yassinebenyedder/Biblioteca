package org.example.models;

public class Livre {

    private String isbn;
    private String titre;
    private String auteurs;

    public Livre() {
    }

    public Livre(String isbn, String titre, String auteurs) {
        this.isbn = isbn;
        this.titre = titre;
        this.auteurs = auteurs;
    }


    public String getIsbn() {
        return isbn;
    }

    public void setIsbn(String isbn) {
        this.isbn = isbn;
    }

    public String getTitre() {
        return titre;
    }

    public void setTitre(String titre) {
        this.titre = titre;
    }

    public String getAuteurs() {
        return auteurs;
    }

    public void setAuteurs(String auteurs) {
        this.auteurs = auteurs;
    }

    @Override
    public String toString() {
        return "Livre{" +
                "isbn='" + isbn + '\'' +
                ", titre='" + titre + '\'' +
                ", auteurs='" + auteurs + '\'' +
                '}';
    }
}

