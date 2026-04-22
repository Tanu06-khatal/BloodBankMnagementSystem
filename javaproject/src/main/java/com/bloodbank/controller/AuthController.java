package com.bloodbank.controller;

import com.bloodbank.model.Donor;
import com.bloodbank.model.Patient;
import com.bloodbank.model.User;
import com.bloodbank.service.DonorService;
import com.bloodbank.service.PatientService;
import com.bloodbank.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;

@Controller
public class AuthController {

    @Autowired
    private UserService userService;

    @Autowired
    private DonorService donorService;

    @Autowired
    private PatientService patientService;

    @GetMapping("/login")
    public String showLogin() {
        return "login";
    }

    @PostMapping("/login")
    public String processLogin(@RequestParam("username") String username,
                               @RequestParam("password") String password,
                               HttpSession session) {
        
        if ("admin".equals(username) && "admin123".equals(password)) {
            session.setAttribute("user", "admin");
            session.setAttribute("userRole", "ADMIN");
            return "redirect:/dashboard";
        }
        
        User user = userService.authenticate(username, password);
        if (user != null) {
            session.setAttribute("user", user);
            session.setAttribute("userRole", user.getRole());
            return "redirect:/dashboard";
        }
        return "redirect:/login?error=true";
    }

    @GetMapping("/signup")
    public String showSignup() {
        return "signup";
    }

    @PostMapping("/signup")
    public String processSignup(
            @RequestParam("username") String username,
            @RequestParam("password") String password,
            @RequestParam("role") String role,
            @RequestParam("name") String name,
            @RequestParam(value = "age", required = false) Integer age,
            @RequestParam(value = "gender", required = false) String gender,
            @RequestParam("bloodGroup") String bloodGroup,
            @RequestParam("contact") String contact,
            @RequestParam(value = "address", required = false) String address,
            @RequestParam(value = "disease", required = false) String disease) {

        if (userService.findByUsername(username) != null) {
            return "redirect:/signup?error=exists";
        }

        User user = new User(username, password, role);

        if ("DONOR".equals(role)) {
            Donor donor = new Donor();
            donor.setUser(user);
            donor.setName(name);
            donor.setAge(age);
            donor.setBloodGroup(bloodGroup);
            donor.setContact(contact);
            donor.setDisease(disease);
            boolean isEligible = (age != null && age >= 18 && (disease == null || disease.trim().isEmpty() || "None".equalsIgnoreCase(disease)));
            donor.setEligible(isEligible);
            donorService.registerDonor(donor);
        } else if ("PATIENT".equals(role)) {
            Patient patient = new Patient();
            patient.setUser(user);
            patient.setName(name);
            patient.setGender(gender);
            patient.setBloodGroup(bloodGroup);
            patient.setContact(contact);
            patient.setAddress(address);
            patientService.registerPatient(patient);
        } else {
             return "redirect:/signup?error=invalid_role";
        }

        return "redirect:/login?success=true";
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }
}
