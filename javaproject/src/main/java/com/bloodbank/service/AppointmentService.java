package com.bloodbank.service;

import com.bloodbank.model.Appointment;
import com.bloodbank.repository.AppointmentRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.util.List;

@Service
@Transactional
public class AppointmentService {

    @Autowired
    private AppointmentRepository appointmentRepository;
    
    @Autowired
    private BloodStockService stockService;

    public void saveOrUpdate(Appointment appointment) {
        appointmentRepository.saveOrUpdate(appointment);
    }

    public Appointment getById(Long id) {
        return appointmentRepository.findById(id);
    }

    public List<Appointment> getAllAppointments() {
        return appointmentRepository.findAll();
    }
    
    public String processAppointment(Long id, String status) {
        try {
            Appointment appointment = getById(id);
            if (appointment == null) {
                return "Error: Appointment not found.";
            }
            
            appointment.setStatus(status);
            saveOrUpdate(appointment);
            
            // If completed, add 1 unit to stock for that donor's blood group
            if ("COMPLETED".equals(status)) {
                if (appointment.getDonor() != null) {
                    stockService.addStock(appointment.getDonor().getBloodGroup(), 1);
                    return "Appointment completed and stock updated.";
                } else {
                    return "Appointment completed, but donor info missing for stock update.";
                }
            }
            return "Appointment status updated to " + status;
        } catch (Exception e) {
            return "Error processing appointment: " + e.getMessage();
        }
    }
}
