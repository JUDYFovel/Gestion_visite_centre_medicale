package com.centremedical.controller;

import com.centremedical.dto.MedecinDTO;
import com.centremedical.dto.PatientDTO;
import com.centremedical.dto.VisiteDTO;
import com.centremedical.service.MedecinService;
import com.centremedical.service.PatientService;
import com.centremedical.service.VisiteService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.List;

@Controller
public class WebController {

    private final MedecinService medecinService;
    private final PatientService patientService;
    private final VisiteService visiteService;

    public WebController(MedecinService medecinService, PatientService patientService, VisiteService visiteService) {
        this.medecinService = medecinService;
        this.patientService = patientService;
        this.visiteService = visiteService;
    }

    @GetMapping("/")
    public String index() {
        return "redirect:/dashboard";
    }

    @GetMapping("/dashboard")
    public String dashboard(Model model) {
        List<MedecinDTO> medecins = medecinService.findAll();
        List<PatientDTO> patients = patientService.findAll();
        List<VisiteDTO> visites = visiteService.findAll();

        model.addAttribute("medecinsCount", medecins.size());
        model.addAttribute("patientsCount", patients.size());
        model.addAttribute("visitesCount", visites.size());
        model.addAttribute("medecins", medecins);
        model.addAttribute("patients", patients);
        model.addAttribute("visites", visites);
        return "dashboard";
    }

    @GetMapping("/patients")
    public String patients(Model model) {
        model.addAttribute("patients", patientService.findAll());
        return "patients";
    }

    @GetMapping("/medecins")
    public String medecins(Model model) {
        model.addAttribute("medecins", medecinService.findAll());
        return "medecins";
    }

    @GetMapping("/visites")
    public String visites(Model model) {
        model.addAttribute("visites", visiteService.findAll());
        model.addAttribute("medecins", medecinService.findAll());
        model.addAttribute("patients", patientService.findAll());
        return "visites";
    }
}
