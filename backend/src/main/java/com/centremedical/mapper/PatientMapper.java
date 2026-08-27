package com.centremedical.mapper;

import com.centremedical.dto.PatientDTO;
import com.centremedical.entity.Patient;
import org.mapstruct.Mapper;
import org.mapstruct.factory.Mappers;

@Mapper(componentModel = "default")
public interface PatientMapper {

    PatientMapper INSTANCE = Mappers.getMapper(PatientMapper.class);

    PatientDTO toDTO(Patient patient);

    Patient toEntity(PatientDTO dto);
}
