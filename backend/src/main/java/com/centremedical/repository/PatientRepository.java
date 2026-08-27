package com.centremedical.repository;

import com.centremedical.entity.Patient;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.stereotype.Repository;

@Repository
public interface PatientRepository extends JpaRepository<Patient, String>, JpaSpecificationExecutor<Patient> {

    boolean existsByNomAndPrenom(String nom, String prenom);

    boolean existsByNomAndPrenomAndCodeNot(String nom, String prenom, String code);
}
