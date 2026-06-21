package com.springemp.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.springemp.Model.Attendencedata;
import com.springemp.dao.AttendenceDao;

@Service
public class AttendenceService {

    @Autowired
    private AttendenceDao attendenceDao;

    // Insert new attendance 
    public int insertData(Attendencedata data) {
        return this.attendenceDao.saveData(data);
    }

    // Get single attendance by ID
    public Attendencedata getSingleData(int id) {
        return this.attendenceDao.getData(id);
    }

    // Get all attendance
    public List<Attendencedata> getAllData() {
        return this.attendenceDao.getAll();
    }

    // Delete attendance
    public void deleteData1(int id) {
        this.attendenceDao.deleteData1(id);
    }

    // Update attendance
    public void updateData(Attendencedata data) {
        this.attendenceDao.updateData(data);
    }

}
