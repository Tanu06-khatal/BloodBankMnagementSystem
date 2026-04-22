package com.bloodbank.repository;

import com.bloodbank.model.Patient;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class PatientRepository {

    @Autowired
    private SessionFactory sessionFactory;

    protected Session getSession() {
        return sessionFactory.getCurrentSession();
    }

    public void saveOrUpdate(Patient patient) {
        getSession().saveOrUpdate(patient);
    }

    public void delete(Long id) {
        Patient p = getSession().get(Patient.class, id);
        if (p != null) getSession().delete(p);
    }

    public Patient findById(Long id) {
        return getSession().get(Patient.class, id);
    }

    public List<Patient> findAll() {
        return getSession().createQuery("from Patient", Patient.class).list();
    }
}
