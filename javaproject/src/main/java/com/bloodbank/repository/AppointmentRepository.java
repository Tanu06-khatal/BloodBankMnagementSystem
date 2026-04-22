package com.bloodbank.repository;

import com.bloodbank.model.Appointment;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class AppointmentRepository {

    @Autowired
    private SessionFactory sessionFactory;

    protected Session getSession() {
        return sessionFactory.getCurrentSession();
    }

    public void saveOrUpdate(Appointment appointment) {
        getSession().saveOrUpdate(appointment);
    }

    public Appointment findById(Long id) {
        return getSession().createQuery("from Appointment a join fetch a.donor where a.id = :id", Appointment.class)
                .setParameter("id", id)
                .uniqueResult();
    }

    public List<Appointment> findAll() {
        return getSession().createQuery("select distinct a from Appointment a join fetch a.donor", Appointment.class).list();
    }
}
