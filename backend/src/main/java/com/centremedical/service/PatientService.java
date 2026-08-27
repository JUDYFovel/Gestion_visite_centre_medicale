package com.centremedical.service;

import com.centremedical.dto.PatientDTO;
import com.centremedical.dto.PatientSearchDTO;
import com.centremedical.entity.Patient;
import com.centremedical.exception.ResourceNotFoundException;
import com.centremedical.mapper.PatientMapper;
import com.centremedical.repository.PatientRepository;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import jakarta.persistence.criteria.Predicate;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

@Service
@Transactional
public class PatientService {

    private final PatientRepository patientRepository;
    private final PatientMapper patientMapper;

    public PatientService(PatientRepository patientRepository, PatientMapper patientMapper) {
        this.patientRepository = patientRepository;
        this.patientMapper = patientMapper;
    }

    @Transactional(readOnly = true)
    public List<PatientDTO> findAll() {
        return patientRepository.findAll()
                .stream()
                .map(patientMapper::toDTO)
                .collect(Collectors.toList());
    }

    @Transactional(readOnly = true)
    public List<PatientDTO> search(PatientSearchDTO searchDTO) {
        String q = searchDTO.getQ();

        if (q != null && !q.isBlank()) {
            String like = "%" + q.toLowerCase() + "%";
            Specification<Patient> spec = (root, query, cb) -> {
                List<Predicate> predicates = new ArrayList<>();
                predicates.add(cb.like(cb.lower(root.get("code")), like));
                predicates.add(cb.like(cb.lower(root.get("nom")), like));
                predicates.add(cb.like(cb.lower(root.get("prenom")), like));
                predicates.add(cb.like(cb.lower(root.get("adresse")), like));
                predicates.add(cb.equal(cb.lower(root.get("sexe")), q.toLowerCase()));
                return cb.or(predicates.toArray(new Predicate[0]));
            };
            return patientRepository.findAll(spec)
                    .stream()
                    .map(patientMapper::toDTO)
                    .collect(Collectors.toList());
        }

        Specification<Patient> spec = (root, query, cb) -> {
            List<Predicate> predicates = new ArrayList<>();

            if (searchDTO.getCode() != null && !searchDTO.getCode().isBlank()) {
                predicates.add(cb.equal(root.get("code"), searchDTO.getCode()));
            }
            if (searchDTO.getNom() != null && !searchDTO.getNom().isBlank()) {
                predicates.add(cb.like(cb.lower(root.get("nom")), "%" + searchDTO.getNom().toLowerCase() + "%"));
            }
            if (searchDTO.getPrenom() != null && !searchDTO.getPrenom().isBlank()) {
                predicates.add(cb.like(cb.lower(root.get("prenom")), "%" + searchDTO.getPrenom().toLowerCase() + "%"));
            }
            if (searchDTO.getSexe() != null && !searchDTO.getSexe().isBlank()) {
                predicates.add(cb.equal(root.get("sexe"), searchDTO.getSexe()));
            }
            if (searchDTO.getAdresse() != null && !searchDTO.getAdresse().isBlank()) {
                predicates.add(cb.like(cb.lower(root.get("adresse")), "%" + searchDTO.getAdresse().toLowerCase() + "%"));
            }

            return cb.and(predicates.toArray(new Predicate[0]));
        };

        return patientRepository.findAll(spec)
                .stream()
                .map(patientMapper::toDTO)
                .collect(Collectors.toList());
    }

    @Transactional(readOnly = true)
    public PatientDTO findByCode(String code) {
        Patient patient = patientRepository.findById(code)
                .orElseThrow(() -> new ResourceNotFoundException("Patient introuvable avec le code : " + code));
        return patientMapper.toDTO(patient);
    }

    public PatientDTO create(PatientDTO dto) {
        if (patientRepository.existsById(dto.getCode())) {
            throw new IllegalArgumentException("Un patient avec le code " + dto.getCode() + " existe déjà");
        }
        if (patientRepository.existsByNomAndPrenom(dto.getNom(), dto.getPrenom())) {
            throw new IllegalArgumentException("Un patient avec le nom '" + dto.getNom() + "' et le prénom '" + dto.getPrenom() + "' existe déjà");
        }
        Patient patient = patientMapper.toEntity(dto);
        Patient saved = patientRepository.save(patient);
        return patientMapper.toDTO(saved);
    }

    public PatientDTO update(String code, PatientDTO dto) {
        Patient existing = patientRepository.findById(code)
                .orElseThrow(() -> new ResourceNotFoundException("Patient introuvable avec le code : " + code));
        if (patientRepository.existsByNomAndPrenomAndCodeNot(dto.getNom(), dto.getPrenom(), code)) {
            throw new IllegalArgumentException("Un patient avec le nom '" + dto.getNom() + "' et le prénom '" + dto.getPrenom() + "' existe déjà");
        }
        existing.setNom(dto.getNom());
        existing.setPrenom(dto.getPrenom());
        existing.setSexe(dto.getSexe());
        existing.setAdresse(dto.getAdresse());
        Patient updated = patientRepository.save(existing);
        return patientMapper.toDTO(updated);
    }

    public void delete(String code) {
        if (!patientRepository.existsById(code)) {
            throw new ResourceNotFoundException("Patient introuvable avec le code : " + code);
        }
        patientRepository.deleteById(code);
    }
}
