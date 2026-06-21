package com.springemp.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.springemp.Model.CompletedData;
import com.springemp.dao.CompletedDao;



@Service
public class CompletedService {
    @Autowired
    private CompletedDao completedDao;

    // insert project
    public int insertData(CompletedData project1) {
        return this.completedDao.saveProject(project1);
    }

    // get single project
    public CompletedData getSingleData(int id) {
        return completedDao.getProject(id);
    }

    // get all projects
    public List<CompletedData> getAllData() {
        return this.completedDao.getAllProjects();
    }

    // delete project
    public void deleteData(int id) {
    	completedDao.deleteProject(id);
    }

    // update project
    public void updateData(CompletedData project1) {
        this.completedDao.updateProject(project1);
    }


}

