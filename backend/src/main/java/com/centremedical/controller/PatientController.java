package com.centremedical.controller;

import com.centremedical.dto.PatientDTO;
import com.centremedical.dto.PatientSearchDTO;
import com.centremedical.service.PatientService;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/patients")
@CrossOrigin(origins = "http://localhost:3000")
public class PatientController {

    private final PatientService patientService;

    public PatientController(PatientService patientService) {
        this.patientService = patientService;
    }

    @GetMapping
    public ResponseEntity<List<PatientDTO>> findAll() {
        return ResponseEntity.ok(patientService.findAll());
    }

    @PostMapping("/search")
    public ResponseEntity<List<PatientDTO>> search(@RequestBody PatientSearchDTO searchDTO) {
        return ResponseEntity.ok(patientService.search(searchDTO));
    }

    @GetMapping("/{code}")
    public ResponseEntity<PatientDTO> findByCode(@PathVariable String code) {
        return ResponseEntity.ok(patientService.findByCode(code));
    }

    @PostMapping
    public ResponseEntity<PatientDTO> create(@Valid @RequestBody PatientDTO dto) {
        PatientDTO created = patientService.create(dto);
        return ResponseEntity.status(HttpStatus.CREATED).body(created);
    }

    @PutMapping("/{code}")
    public ResponseEntity<PatientDTO> update(@PathVariable String code, @Valid @RequestBody PatientDTO dto) {
        return ResponseEntity.ok(patientService.update(code, dto));
    }

    @DeleteMapping("/{code}")
    public ResponseEntity<Void> delete(@PathVariable String code) {
        patientService.delete(code);
        return ResponseEntity.noContent().build();
    }
}
