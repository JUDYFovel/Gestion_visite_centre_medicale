package com.centremedical.repository;

import com.centremedical.entity.Medecin;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface MedecinRepository extends JpaRepository<Medecin, String> {

    boolean existsByNomAndPrenom(String nom, String prenom);

    boolean existsByNomAndPrenomAndCodeNot(String nom, String prenom, String code);
}
