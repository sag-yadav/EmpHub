package com.springemp.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.springemp.Model.ProjectData;
import com.springemp.dao.ProjectDao;

@Service
public class ProjectService {

    @Autowired
    private ProjectDao projectDao;

    // insert project
    public int insertData(ProjectData project) {
        return this.projectDao.saveProject(project);
    }

    // get single project
    public ProjectData getSingleData(int id) {
        return projectDao.getProject(id);
    }

    // get all projects
    public List<ProjectData> getAllData() {
        return this.projectDao.getAllProjects();
    }

    // delete project
    public void deleteData(int id) {
        projectDao.deleteProject(id);
    }

    // update project
    public void updateData(ProjectData project) {
        this.projectDao.updateProject(project);
    }
}
