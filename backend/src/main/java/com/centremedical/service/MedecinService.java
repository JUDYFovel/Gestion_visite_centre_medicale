package com.centremedical.service;

import com.centremedical.entity.Medecin;
import com.centremedical.exception.ResourceNotFoundException;
import com.centremedical.mapper.MedecinMapper;
import com.centremedical.dto.MedecinDTO;
import com.centremedical.repository.MedecinRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional
public class MedecinService {

    private final MedecinRepository medecinRepository;
    private final MedecinMapper medecinMapper;

    public MedecinService(MedecinRepository medecinRepository, MedecinMapper medecinMapper) {
        this.medecinRepository = medecinRepository;
        this.medecinMapper = medecinMapper;
    }

    @Transactional(readOnly = true)
    public List<MedecinDTO> findAll() {
        return medecinRepository.findAll()
                .stream()
                .map(medecinMapper::toDTO)
                .toList();
    }

    @Transactional(readOnly = true)
    public MedecinDTO findByCode(String code) {
        Medecin medecin = medecinRepository.findById(code)
                .orElseThrow(() -> new ResourceNotFoundException("Médecin introuvable avec le code : " + code));
        return medecinMapper.toDTO(medecin);
    }

    public MedecinDTO create(MedecinDTO dto) {
        if (medecinRepository.existsById(dto.getCode())) {
            throw new IllegalArgumentException("Un médecin avec le code " + dto.getCode() + " existe déjà");
        }
        if (medecinRepository.existsByNomAndPrenom(dto.getNom(), dto.getPrenom())) {
            throw new IllegalArgumentException("Un médecin avec le nom '" + dto.getNom() + "' et le prénom '" + dto.getPrenom() + "' existe déjà");
        }
        Medecin medecin = medecinMapper.toEntity(dto);
        Medecin saved = medecinRepository.save(medecin);
        return medecinMapper.toDTO(saved);
    }

    public MedecinDTO update(String code, MedecinDTO dto) {
        Medecin existing = medecinRepository.findById(code)
                .orElseThrow(() -> new ResourceNotFoundException("Médecin introuvable avec le code : " + code));
        if (medecinRepository.existsByNomAndPrenomAndCodeNot(dto.getNom(), dto.getPrenom(), code)) {
            throw new IllegalArgumentException("Un médecin avec le nom '" + dto.getNom() + "' et le prénom '" + dto.getPrenom() + "' existe déjà");
        }
        existing.setNom(dto.getNom());
        existing.setPrenom(dto.getPrenom());
        existing.setGrade(dto.getGrade());
        Medecin updated = medecinRepository.save(existing);
        return medecinMapper.toDTO(updated);
    }

    public void delete(String code) {
        if (!medecinRepository.existsById(code)) {
            throw new ResourceNotFoundException("Médecin introuvable avec le code : " + code);
        }
        medecinRepository.deleteById(code);
    }
}
