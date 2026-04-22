package com.bloodbank.service;

import com.bloodbank.model.Request;
import com.bloodbank.repository.RequestRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional
public class RequestService {

    @Autowired
    private RequestRepository requestRepository;
    
    @Autowired
    private BloodStockService stockService;

    public void saveOrUpdate(Request request) {
        requestRepository.saveOrUpdate(request);
    }

    public Request getById(Long id) {
        return requestRepository.findById(id);
    }

    public List<Request> getAllRequests() {
        return requestRepository.findAll();
    }

    public List<Request> getPendingRequests() {
        return requestRepository.findByStatus("PENDING");
    }
    
    public String processRequest(Long id, String action) {
        try {
            Request request = getById(id);
            if (request == null) {
                return "Error: Request not found.";
            }
            
            if ("APPROVE".equals(action)) {
                if (request.getBloodGroup() == null) {
                    return "Error: Blood group not specified for this request.";
                }
                boolean deducted = stockService.deductStock(request.getBloodGroup(), 1);
                if (deducted) {
                    request.setStatus("FULFILLED");
                    saveOrUpdate(request);
                    return "Request fulfilled successfully.";
                } else {
                    return "Not enough blood stock (" + request.getBloodGroup() + ") to fulfill request.";
                }
            } else if ("REJECT".equals(action)) {
                request.setStatus("REJECTED");
                saveOrUpdate(request);
                return "Request rejected.";
            }
            return "Invalid action.";
        } catch (Exception e) {
            return "Error processing request: " + e.getMessage();
        }
    }
}
