package com.springemp.dao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import com.springemp.Model.CompletedData;


@Repository
public class CompletedDao {
	
	 @Autowired
	    private HibernateTemplate hibernateTemplate;

	    // Save/insert project
	    @Transactional
	    public int saveProject(CompletedData project1) {
	        this.hibernateTemplate.save(project1);
	        return 0;
	    }

	    // Get single project by id
	    public CompletedData getProject(int id) {
	        return this.hibernateTemplate.get(CompletedData.class, id);
	    }

	    // Get all projects
	    public List<CompletedData> getAllProjects() {
	        return this.hibernateTemplate.loadAll(CompletedData.class);
	    }

	    // Delete project by id
	    @Transactional
	 	public void deleteProject(int id) {
	    	CompletedData cd =this.hibernateTemplate.get(CompletedData.class,id);
	 		this.hibernateTemplate.delete(cd);}
	 		

	    // Update project
	    @Transactional
	    public void updateProject(CompletedData project1) {
	        this.hibernateTemplate.update(project1);
	    }

	    // Getter / Setter for hibernateTemplate
	    public HibernateTemplate getHibernateTemplate() {
	        return hibernateTemplate;
	    }

	    public void setHibernateTemplate(HibernateTemplate hibernateTemplate) {
	        this.hibernateTemplate = hibernateTemplate;
	    }
}
