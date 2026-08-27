package com.centremedical.repository;

import com.centremedical.entity.Visiter;
import com.centremedical.entity.VisiterId;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.time.LocalDate;
import java.util.List;

@Repository
public interface VisiterRepository extends JpaRepository<Visiter, VisiterId> {

    List<Visiter> findByMedecin_Code(String codeMedecin);

    List<Visiter> findByPatient_Code(String codePatient);

    List<Visiter> findById_Date(LocalDate date);
}
