package com.springemp.dao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import com.springemp.Model.ProjectData;



@Repository
public class ProjectDao {

    @Autowired
    private HibernateTemplate hibernateTemplate;

    // Save/insert project
    @Transactional
    public int saveProject(ProjectData project) {
        this.hibernateTemplate.save(project);
        return 0;
    }

    // Get single project by id
    public ProjectData getProject(int id) {
        return this.hibernateTemplate.get(ProjectData.class, id);
    }

    // Get all projects
    public List<ProjectData> getAllProjects() {
        return this.hibernateTemplate.loadAll(ProjectData.class);
    }

    // Delete project by id
    @Transactional
 	public void deleteProject(int id) {
 		 ProjectData pd =this.hibernateTemplate.get(ProjectData.class,id);
 		this.hibernateTemplate.delete(pd);}
 		

    // Update project
    @Transactional
    public void updateProject(ProjectData project) {
        this.hibernateTemplate.update(project);
    }

    // Getter / Setter for hibernateTemplate
    public HibernateTemplate getHibernateTemplate() {
        return hibernateTemplate;
    }

    public void setHibernateTemplate(HibernateTemplate hibernateTemplate) {
        this.hibernateTemplate = hibernateTemplate;
    }
}
