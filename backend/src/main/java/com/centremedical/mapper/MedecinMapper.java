package com.centremedical.mapper;

import com.centremedical.dto.MedecinDTO;
import com.centremedical.entity.Medecin;
import org.mapstruct.Mapper;
import org.mapstruct.factory.Mappers;

@Mapper(componentModel = "default")
public interface MedecinMapper {

    MedecinMapper INSTANCE = Mappers.getMapper(MedecinMapper.class);

    MedecinDTO toDTO(Medecin medecin);

    Medecin toEntity(MedecinDTO dto);
}
