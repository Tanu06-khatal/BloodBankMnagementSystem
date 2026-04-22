package com.bloodbank.repository;

import com.bloodbank.model.BloodStock;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class BloodStockRepository {

    @Autowired
    private SessionFactory sessionFactory;

    protected Session getSession() {
        return sessionFactory.getCurrentSession();
    }

    public void saveOrUpdate(BloodStock stock) {
        getSession().saveOrUpdate(stock);
    }

    public BloodStock findByGroup(String bloodGroup) {
        return getSession().createQuery("from BloodStock where bloodGroup = :bg", BloodStock.class)
                .setParameter("bg", bloodGroup)
                .uniqueResult();
    }

    public List<BloodStock> findAll() {
        return getSession().createQuery("from BloodStock", BloodStock.class).list();
    }
}
