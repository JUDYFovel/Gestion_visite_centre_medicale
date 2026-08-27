package com.centremedical.controller;

import com.centremedical.dto.MedecinDTO;
import com.centremedical.service.MedecinService;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/medecins")
@CrossOrigin(origins = "http://localhost:3000")
public class MedecinController {

    private final MedecinService medecinService;

    public MedecinController(MedecinService medecinService) {
        this.medecinService = medecinService;
    }

    @GetMapping
    public ResponseEntity<List<MedecinDTO>> findAll() {
        return ResponseEntity.ok(medecinService.findAll());
    }

    @GetMapping("/{code}")
    public ResponseEntity<MedecinDTO> findByCode(@PathVariable String code) {
        return ResponseEntity.ok(medecinService.findByCode(code));
    }

    @PostMapping
    public ResponseEntity<MedecinDTO> create(@Valid @RequestBody MedecinDTO dto) {
        MedecinDTO created = medecinService.create(dto);
        return ResponseEntity.status(HttpStatus.CREATED).body(created);
    }

    @PutMapping("/{code}")
    public ResponseEntity<MedecinDTO> update(@PathVariable String code, @Valid @RequestBody MedecinDTO dto) {
        return ResponseEntity.ok(medecinService.update(code, dto));
    }

    @DeleteMapping("/{code}")
    public ResponseEntity<Void> delete(@PathVariable String code) {
        medecinService.delete(code);
        return ResponseEntity.noContent().build();
    }
}
