package com.centremedical.entity;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;

import java.time.LocalDate;
import java.util.Objects;

@Entity
@Table(name = "medecin")
public class Medecin {

    @Id
    @Column(name = "codemed", length = 20)
    @NotBlank(message = "Le code du médecin est obligatoire")
    @Size(max = 20, message = "Le code ne doit pas dépasser 20 caractères")
    private String code;

    @Column(name = "nom", length = 100, nullable = false)
    @NotBlank(message = "Le nom est obligatoire")
    @Size(max = 100, message = "Le nom ne doit pas dépasser 100 caractères")
    private String nom;

    @Column(name = "prenom", length = 100, nullable = false)
    @NotBlank(message = "Le prénom est obligatoire")
    @Size(max = 100, message = "Le prénom ne doit pas dépasser 100 caractères")
    private String prenom;

    @Column(name = "grade", length = 50, nullable = false)
    @NotBlank(message = "Le grade est obligatoire")
    @Size(max = 50, message = "Le grade ne doit pas dépasser 50 caractères")
    private String grade;

    public Medecin() {
    }

    public Medecin(String code, String nom, String prenom, String grade) {
        this.code = code;
        this.nom = nom;
        this.prenom = prenom;
        this.grade = grade;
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

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof Medecin)) return false;
        Medecin medecin = (Medecin) o;
        return Objects.equals(code, medecin.code);
    }

    @Override
    public int hashCode() {
        return Objects.hash(code);
    }
}
