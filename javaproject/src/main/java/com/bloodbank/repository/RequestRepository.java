package com.bloodbank.repository;

import com.bloodbank.model.Request;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class RequestRepository {

    @Autowired
    private SessionFactory sessionFactory;

    protected Session getSession() {
        return sessionFactory.getCurrentSession();
    }

    public void saveOrUpdate(Request request) {
        getSession().saveOrUpdate(request);
    }

    public Request findById(Long id) {
        return getSession().createQuery("from Request r join fetch r.patient where r.id = :id", Request.class)
                .setParameter("id", id)
                .uniqueResult();
    }

    public List<Request> findAll() {
        return getSession().createQuery("select distinct r from Request r join fetch r.patient", Request.class).list();
    }

    public List<Request> findByStatus(String status) {
        return getSession().createQuery("from Request r join fetch r.patient where r.status = :status", Request.class)
                .setParameter("status", status)
                .list();
    }
}
