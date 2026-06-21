package com.springemp.dao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import com.springemp.Model.Employee;


@Repository
public class EmployeeDao {

	@Autowired
	private HibernateTemplate hibernateTemplate;
	
	@Transactional
	public int saveData(Employee employee) {
	    this.hibernateTemplate.save(employee);
		return 0;
	}
	//get single data
	public Employee getData(int id) {
		Employee s=this.hibernateTemplate.get(Employee.class,id);
		return s;
	}
	
	//get all data
	public List<Employee> getAll() {
		List<Employee> data=this.hibernateTemplate.loadAll(Employee.class);
		return data;
	}
	
	//delete data
	
	@Transactional
	public void deleteData(int id) {
		Employee emps =this.hibernateTemplate.get(Employee.class,id);
		this.hibernateTemplate.delete(emps);
	}
	
	
	//update data
	@Transactional
	public void updateData(Employee employee) {
		this.hibernateTemplate.update(employee);
	}
	public HibernateTemplate getHibernateTemplate() {
		return hibernateTemplate;
	}
	public void setHibernateTemplate(HibernateTemplate hibernateTemplate) {
		this.hibernateTemplate = hibernateTemplate;
	}
	
}
