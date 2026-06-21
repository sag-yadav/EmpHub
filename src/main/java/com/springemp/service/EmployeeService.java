package com.springemp.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.springemp.Model.Employee;
import com.springemp.dao.EmployeeDao;



@Service
public class EmployeeService {

	@Autowired
	private EmployeeDao employeeDao;
	public int InsertData(Employee employee)
	{
		return this.employeeDao.saveData(employee);
	}
	
	public Employee getSingleData(int id)
	{
		return employeeDao.getData(id);
	}
	
	//get all data
	public List<Employee>getAllData()
	{
		List<Employee> data=this.employeeDao.getAll();
		return data;
	}
	
	//delete data
	public void deleteData(int id)
	{
	    employeeDao.deleteData(id);  
	}
	
	//update
	public void updateData(Employee employee)
	{
		this.employeeDao.updateData(employee);
	}
	
}
