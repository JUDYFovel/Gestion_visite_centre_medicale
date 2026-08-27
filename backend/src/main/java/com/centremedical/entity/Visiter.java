package com.centremedical.entity;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotNull;

@Entity
@Table(name = "visiter")
public class Visiter {

    @EmbeddedId
    private VisiterId id;

    @MapsId("codemed")
    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "codemed", nullable = false)
    @NotNull(message = "Le médecin est obligatoire")
    private Medecin medecin;

    @MapsId("codepat")
    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "codepat", nullable = false)
    @NotNull(message = "Le patient est obligatoire")
    private Patient patient;

    public Visiter() {
    }

    public Visiter(VisiterId id, Medecin medecin, Patient patient) {
        this.id = id;
        this.medecin = medecin;
        this.patient = patient;
    }

    public VisiterId getId() {
        return id;
    }

    public void setId(VisiterId id) {
        this.id = id;
    }

    public Medecin getMedecin() {
        return medecin;
    }

    public void setMedecin(Medecin medecin) {
        this.medecin = medecin;
    }

    public Patient getPatient() {
        return patient;
    }

    public void setPatient(Patient patient) {
        this.patient = patient;
    }
}
