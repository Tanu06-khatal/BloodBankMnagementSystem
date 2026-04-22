package com.bloodbank.controller;

import com.bloodbank.repository.ReportJdbcRepository;
import com.bloodbank.service.BloodStockService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import javax.servlet.http.HttpSession;
import java.util.List;
import java.util.Map;

@Controller
public class DashboardController {

    @Autowired
    private BloodStockService stockService;

    @Autowired
    private ReportJdbcRepository reportJdbcRepository;

    @GetMapping({"/", "/dashboard"})
    public String dashboard(HttpSession session, Model model) {
        String role = (String) session.getAttribute("userRole");

        if ("DONOR".equals(role)) {
            return "donorDashboard";
        } else if ("PATIENT".equals(role)) {
            return "patientDashboard";
        } else {
            // Admin dashboard (default)
            stockService.initializeDefaults();
            List<Map<String, Object>> summary = reportJdbcRepository.getSummaryReport();
            model.addAttribute("summary", summary);
            return "adminDashboard";
        }
    }
}
