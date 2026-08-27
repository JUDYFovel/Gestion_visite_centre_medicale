package com.centremedical.config;

import com.centremedical.mapper.MedecinMapper;
import com.centremedical.mapper.PatientMapper;
import com.centremedical.mapper.VisiteMapper;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class MapperConfig {

    @Bean
    public MedecinMapper medecinMapper() {
        return org.mapstruct.factory.Mappers.getMapper(MedecinMapper.class);
    }

    @Bean
    public PatientMapper patientMapper() {
        return org.mapstruct.factory.Mappers.getMapper(PatientMapper.class);
    }

    @Bean
    public VisiteMapper visiteMapper() {
        return org.mapstruct.factory.Mappers.getMapper(VisiteMapper.class);
    }
}
