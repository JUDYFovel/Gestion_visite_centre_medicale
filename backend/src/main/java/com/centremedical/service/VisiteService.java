package com.centremedical.service;

import com.centremedical.dto.VisiteDTO;
import com.centremedical.entity.Medecin;
import com.centremedical.entity.Patient;
import com.centremedical.entity.Visiter;
import com.centremedical.entity.VisiterId;
import com.centremedical.exception.ResourceNotFoundException;
import com.centremedical.mapper.VisiteMapper;
import com.centremedical.repository.MedecinRepository;
import com.centremedical.repository.PatientRepository;
import com.centremedical.repository.VisiterRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.util.List;
import java.util.stream.Collectors;

@Service
@Transactional
public class VisiteService {

    private final VisiterRepository visiterRepository;
    private final VisiteMapper visiteMapper;
    private final MedecinRepository medecinRepository;
    private final PatientRepository patientRepository;

    public VisiteService(VisiterRepository visiterRepository, VisiteMapper visiteMapper, MedecinRepository medecinRepository, PatientRepository patientRepository) {
        this.visiterRepository = visiterRepository;
        this.visiteMapper = visiteMapper;
        this.medecinRepository = medecinRepository;
        this.patientRepository = patientRepository;
    }

    @Transactional(readOnly = true)
    public List<VisiteDTO> findAll() {
        return visiterRepository.findAll()
                .stream()
                .map(visiteMapper::toDTO)
                .collect(Collectors.toList());
    }

    @Transactional(readOnly = true)
    public VisiteDTO findById(String codemed, String codepat, LocalDate date) {
        VisiterId id = new VisiterId(codemed, codepat, date);
        Visiter visiter = visiterRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException(
                        "Visite introuvable : médecin=" + codemed + ", patient=" + codepat + ", date=" + date));
        return visiteMapper.toDTO(visiter);
    }

    @Transactional(readOnly = true)
    public List<VisiteDTO> findByMedecin(String codemed) {
        return visiterRepository.findByMedecin_Code(codemed)
                .stream()
                .map(visiteMapper::toDTO)
                .collect(Collectors.toList());
    }

    @Transactional(readOnly = true)
    public List<VisiteDTO> findByPatient(String codepat) {
        return visiterRepository.findByPatient_Code(codepat)
                .stream()
                .map(visiteMapper::toDTO)
                .collect(Collectors.toList());
    }

    @Transactional(readOnly = true)
    public List<VisiteDTO> findByDate(LocalDate date) {
        return visiterRepository.findById_Date(date)
                .stream()
                .map(visiteMapper::toDTO)
                .collect(Collectors.toList());
    }

    public VisiteDTO create(VisiteDTO dto) {
        VisiterId id = new VisiterId(dto.getCodemed(), dto.getCodepat(), dto.getDate());
        if (visiterRepository.existsById(id)) {
            throw new IllegalArgumentException("Cette visite existe déjà");
        }
        Medecin medecin = medecinRepository.findById(dto.getCodemed())
                .orElseThrow(() -> new ResourceNotFoundException("Médecin introuvable avec le code : " + dto.getCodemed()));
        Patient patient = patientRepository.findById(dto.getCodepat())
                .orElseThrow(() -> new ResourceNotFoundException("Patient introuvable avec le code : " + dto.getCodepat()));
        Visiter visiter = new Visiter();
        visiter.setId(id);
        visiter.setMedecin(medecin);
        visiter.setPatient(patient);
        Visiter saved = visiterRepository.save(visiter);
        return visiteMapper.toDTO(saved);
    }

    public VisiteDTO update(String codemed, String codepat, LocalDate date, VisiteDTO dto) {
        VisiterId id = new VisiterId(codemed, codepat, date);
        Visiter existing = visiterRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException(
                        "Visite introuvable : médecin=" + codemed + ", patient=" + codepat + ", date=" + date));

        Medecin medecin = medecinRepository.findById(dto.getCodemed())
                .orElseThrow(() -> new ResourceNotFoundException("Médecin introuvable avec le code : " + dto.getCodemed()));
        Patient patient = patientRepository.findById(dto.getCodepat())
                .orElseThrow(() -> new ResourceNotFoundException("Patient introuvable avec le code : " + dto.getCodepat()));

        existing.setMedecin(medecin);
        existing.setPatient(patient);

        if (dto.getDate() != null) {
            existing.getId().setDate(dto.getDate());
        }

        Visiter updated = visiterRepository.save(existing);
        return visiteMapper.toDTO(updated);
    }

    public void delete(String codemed, String codepat, LocalDate date) {
        VisiterId id = new VisiterId(codemed, codepat, date);
        if (!visiterRepository.existsById(id)) {
            throw new ResourceNotFoundException(
                    "Visite introuvable : médecin=" + codemed + ", patient=" + codepat + ", date=" + date);
        }
        visiterRepository.deleteById(id);
    }
}
