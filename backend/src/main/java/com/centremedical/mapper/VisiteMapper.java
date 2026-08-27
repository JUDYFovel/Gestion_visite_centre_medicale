package com.centremedical.mapper;

import com.centremedical.dto.VisiteDTO;
import com.centremedical.entity.Visiter;
import org.mapstruct.Mapper;
import org.mapstruct.factory.Mappers;

@Mapper(componentModel = "default")
public interface VisiteMapper {

    VisiteMapper INSTANCE = Mappers.getMapper(VisiteMapper.class);

    default VisiteDTO toDTO(Visiter visiter) {
        if (visiter == null) {
            return null;
        }
        VisiteDTO dto = new VisiteDTO();
        if (visiter.getId() != null) {
            dto.setCodemed(visiter.getId().getCodemed());
            dto.setCodepat(visiter.getId().getCodepat());
            dto.setDate(visiter.getId().getDate());
        }
        if (visiter.getMedecin() != null) {
            dto.setNomMedecin(visiter.getMedecin().getNom());
            dto.setPrenomMedecin(visiter.getMedecin().getPrenom());
            dto.setGrade(visiter.getMedecin().getGrade());
        }
        if (visiter.getPatient() != null) {
            dto.setNomPatient(visiter.getPatient().getNom());
            dto.setPrenomPatient(visiter.getPatient().getPrenom());
            dto.setSexe(visiter.getPatient().getSexe());
            dto.setAdresse(visiter.getPatient().getAdresse());
        }
        return dto;
    }
}
