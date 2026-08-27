package com.centremedical.dto;

import com.centremedical.entity.Medecin;

public class MedecinDTO {

    private String code;
    private String nom;
    private String prenom;
    private String grade;

    public MedecinDTO() {
    }

    public MedecinDTO(String code, String nom, String prenom, String grade) {
        this.code = code;
        this.nom = nom;
        this.prenom = prenom;
        this.grade = grade;
    }

    public static MedecinDTO fromEntity(Medecin medecin) {
        if (medecin == null) {
            return null;
        }
        return new MedecinDTO(
                medecin.getCode(),
                medecin.getNom(),
                medecin.getPrenom(),
                medecin.getGrade()
        );
    }

    public String getCode() {
        return code;
    }

    public void setCode(String code) {
        this.code = code;
    }

    public String getNom() {
        return nom;
    }

    public void setNom(String nom) {
        this.nom = nom;
    }

    public String getPrenom() {
        return prenom;
    }

    public void setPrenom(String prenom) {
        this.prenom = prenom;
    }

    public String getGrade() {
        return grade;
    }

    public void setGrade(String grade) {
        this.grade = grade;
    }
}
