package com.bloodbank.controller;

import com.bloodbank.model.Patient;
import com.bloodbank.model.Request;
import com.bloodbank.service.PatientService;
import com.bloodbank.service.RequestService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/request")
public class RequestController {

    @Autowired
    private RequestService requestService;
    
    @Autowired
    private PatientService patientService;

    @GetMapping
    public String listRequests(Model model) {
        model.addAttribute("requests", requestService.getAllRequests());
        model.addAttribute("patients", patientService.getAllPatients());
        return "request";
    }

    @PostMapping("/add")
    public String addRequest(@RequestParam("patientId") Long patientId,
                             @RequestParam("bloodGroup") String bloodGroup,
                             @RequestParam("urgency") String urgency,
                             RedirectAttributes redirectAttrs) {
        try {
            Patient p = patientService.getById(patientId);
            if(p != null) {
                Request req = new Request();
                req.setPatient(p);
                req.setBloodGroup(bloodGroup);
                req.setUrgency(urgency);
                req.setStatus("PENDING");
                requestService.saveOrUpdate(req);
                redirectAttrs.addFlashAttribute("message", "Blood request created successfully.");
            } else {
                redirectAttrs.addFlashAttribute("error", "Patient not found.");
            }
        } catch (Exception e) {
            redirectAttrs.addFlashAttribute("error", "Failed to create request: " + e.getMessage());
        }
        return "redirect:/request";
    }

    @GetMapping("/process/{id}")
    public String processRequest(@PathVariable("id") Long id, @RequestParam("action") String action, RedirectAttributes redirectAttrs) {
        String message = requestService.processRequest(id, action);
        if (message.startsWith("Error") || message.contains("Not enough")) {
            redirectAttrs.addFlashAttribute("error", message);
        } else {
            redirectAttrs.addFlashAttribute("message", message);
        }
        return "redirect:/request";
    }
}
