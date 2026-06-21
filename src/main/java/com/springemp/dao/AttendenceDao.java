package com.springemp.dao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import com.springemp.Model.Attendencedata;

@Repository
public class AttendenceDao {

    @Autowired
    private HibernateTemplate hibernateTemplate;

    // Save data
    @Transactional
    public int saveData(Attendencedata data) {
        return (Integer) this.hibernateTemplate.save(data);
    }

    // Get single record
    public Attendencedata getData(int id) {
        return this.hibernateTemplate.get(Attendencedata.class, id);
    }

    // Get all records
    public List<Attendencedata> getAll() {
        return this.hibernateTemplate.loadAll(Attendencedata.class);
    }
     
  //delete data
  	@Transactional
  	public void deleteData1(int id) {
  		 Attendencedata at =this.hibernateTemplate.get(Attendencedata.class,id);
  		this.hibernateTemplate.delete(at);}
  		
    // Update records
    @Transactional
    public void updateData(Attendencedata data) {
        this.hibernateTemplate.update(data);
    }

    public HibernateTemplate getHibernateTemplate() {
        return hibernateTemplate;
    }

    public void setHibernateTemplate(HibernateTemplate hibernateTemplate) {
        this.hibernateTemplate = hibernateTemplate;
    }
}

