package com.bloodbank.controller;

import com.bloodbank.model.Appointment;
import com.bloodbank.model.Donor;
import com.bloodbank.service.AppointmentService;
import com.bloodbank.service.DonorService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.time.LocalDate;

@Controller
@RequestMapping("/appointment")
public class AppointmentController {

    @Autowired
    private AppointmentService appointmentService;
    
    @Autowired
    private DonorService donorService;

    @GetMapping
    public String listAppointments(Model model) {
        model.addAttribute("appointments", appointmentService.getAllAppointments());
        model.addAttribute("donors", donorService.getAllDonors());
        return "appointment";
    }

    @PostMapping("/add")
    public String addAppointment(@RequestParam("donorId") Long donorId,
                                 @RequestParam("date") @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate date,
                                 RedirectAttributes redirectAttrs) {
        try {
            Donor d = donorService.getById(donorId);
            if(d != null) {
                Appointment appt = new Appointment();
                appt.setDonor(d);
                appt.setDate(date);
                appt.setStatus("PENDING");
                appointmentService.saveOrUpdate(appt);
                redirectAttrs.addFlashAttribute("message", "Appointment scheduled successfully.");
            } else {
                redirectAttrs.addFlashAttribute("error", "Donor not found.");
            }
        } catch (Exception e) {
            redirectAttrs.addFlashAttribute("error", "Failed to schedule appointment: " + e.getMessage());
        }
        return "redirect:/appointment";
    }

    @GetMapping("/process/{id}")
    public String processAppointment(@PathVariable("id") Long id, @RequestParam("status") String status, RedirectAttributes redirectAttrs) {
        String message = appointmentService.processAppointment(id, status);
        if (message.startsWith("Error")) {
            redirectAttrs.addFlashAttribute("error", message);
        } else {
            redirectAttrs.addFlashAttribute("message", message);
        }
        return "redirect:/appointment";
    }
}
