package com.bloodbank.repository;

import com.bloodbank.model.Donor;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class DonorRepository {

    @Autowired
    private SessionFactory sessionFactory;

    protected Session getSession() {
        return sessionFactory.getCurrentSession();
    }

    public void saveOrUpdate(Donor donor) {
        getSession().saveOrUpdate(donor);
    }

    public void delete(Long id) {
        Donor donor = getSession().get(Donor.class, id);
        if (donor != null) getSession().delete(donor);
    }

    public Donor findById(Long id) {
        return getSession().get(Donor.class, id);
    }

    public List<Donor> findAll() {
        return getSession().createQuery("from Donor", Donor.class).list();
    }

    public List<Donor> findByBloodGroup(String bloodGroup) {
        return getSession().createQuery("from Donor where bloodGroup = :bg", Donor.class)
                .setParameter("bg", bloodGroup)
                .list();
    }
}
