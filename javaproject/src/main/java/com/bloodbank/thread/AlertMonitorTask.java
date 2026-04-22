package com.bloodbank.thread;

import com.bloodbank.model.BloodStock;
import com.bloodbank.model.Request;
import com.bloodbank.service.BloodStockService;
import com.bloodbank.service.RequestService;
import com.bloodbank.ws.AlertWebSocketHandler;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import javax.annotation.PostConstruct;
import javax.annotation.PreDestroy;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

@Component
public class AlertMonitorTask {

    @Autowired
    private BloodStockService stockService;

    @Autowired
    private RequestService requestService;

    @Autowired
    private AlertWebSocketHandler webSocketHandler;

    private ExecutorService executorService;
    private volatile boolean running = true;

    @PostConstruct
    public void init() {
        executorService = Executors.newSingleThreadExecutor();
        executorService.submit(() -> {
            while (running) {
                try {
                    monitorSystem();
                    Thread.sleep(5000); // Wait 5 seconds before next check
                } catch (InterruptedException e) {
                    Thread.currentThread().interrupt();
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        });
    }

    private void monitorSystem() {
        // 1. Check for low blood stock
        List<BloodStock> stocks = stockService.getAllStock();
        for (BloodStock stock : stocks) {
            if (stock.getUnits() < 5) {
                String msg = "Low Stock Alert: Only " + stock.getUnits() + " units available for group " + stock.getBloodGroup();
                webSocketHandler.broadcast(msg);
            }
        }

        // 2. Check for urgent requests
        List<Request> pendingRequests = requestService.getPendingRequests();
        for (Request req : pendingRequests) {
            if ("HIGH".equals(req.getUrgency())) {
                String msg = "Urgent Request Alert: Patient " + req.getPatient().getName() + " needs " + req.getBloodGroup() + " urgently!";
                webSocketHandler.broadcast(msg);
            }
        }
    }

    @PreDestroy
    public void cleanup() {
        running = false;
        if (executorService != null) {
            executorService.shutdown();
        }
    }
}
