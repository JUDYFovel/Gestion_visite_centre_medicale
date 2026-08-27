package com.centremedical.controller;

import com.centremedical.dto.VisiteDTO;
import com.centremedical.service.VisiteService;
import jakarta.validation.Valid;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;
import java.util.List;

@RestController
@RequestMapping("/api/visites")
@CrossOrigin(origins = "http://localhost:3000")
public class VisiteController {

    private final VisiteService visiteService;

    public VisiteController(VisiteService visiteService) {
        this.visiteService = visiteService;
    }

    @GetMapping
    public ResponseEntity<List<VisiteDTO>> findAll() {
        return ResponseEntity.ok(visiteService.findAll());
    }

    @GetMapping("/medecin/{codemed}")
    public ResponseEntity<List<VisiteDTO>> findByMedecin(@PathVariable String codemed) {
        return ResponseEntity.ok(visiteService.findByMedecin(codemed));
    }

    @GetMapping("/patient/{codepat}")
    public ResponseEntity<List<VisiteDTO>> findByPatient(@PathVariable String codepat) {
        return ResponseEntity.ok(visiteService.findByPatient(codepat));
    }

    @GetMapping("/date/{date}")
    public ResponseEntity<List<VisiteDTO>> findByDate(@PathVariable @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate date) {
        return ResponseEntity.ok(visiteService.findByDate(date));
    }

    @GetMapping("/{codemed}/{codepat}/{date}")
    public ResponseEntity<VisiteDTO> findById(
            @PathVariable String codemed,
            @PathVariable String codepat,
            @PathVariable @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate date) {
        return ResponseEntity.ok(visiteService.findById(codemed, codepat, date));
    }

    @PostMapping
    public ResponseEntity<VisiteDTO> create(@Valid @RequestBody VisiteDTO dto) {
        VisiteDTO created = visiteService.create(dto);
        return ResponseEntity.status(HttpStatus.CREATED).body(created);
    }

    @PutMapping("/{codemed}/{codepat}/{date}")
    public ResponseEntity<VisiteDTO> update(
            @PathVariable String codemed,
            @PathVariable String codepat,
            @PathVariable @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate date,
            @Valid @RequestBody VisiteDTO dto) {
        return ResponseEntity.ok(visiteService.update(codemed, codepat, date, dto));
    }

    @DeleteMapping("/{codemed}/{codepat}/{date}")
    public ResponseEntity<Void> delete(
            @PathVariable String codemed,
            @PathVariable String codepat,
            @PathVariable @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate date) {
        visiteService.delete(codemed, codepat, date);
        return ResponseEntity.noContent().build();
    }
}
