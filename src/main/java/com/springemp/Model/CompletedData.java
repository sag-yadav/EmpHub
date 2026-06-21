 package com.springemp.Model;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;

@Entity
 @Table(name="projectComp")
public class CompletedData {
	@Id
	@GeneratedValue(strategy=GenerationType.AUTO)
	private int id;
	private String pname;
	private String name;
	private String status;
	private String date;
	public int getId() {
		return id;
	}
	
	public CompletedData() {
		super();
		// TODO Auto-generated constructor stub
	}

	public void setId(int id) {
		this.id = id;
	}
	public String getPname() {
		return pname;
	}
	public void setPname(String pname) {
		this.pname = pname;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getStatus() {
		return status;
	}
	public void setStatus(String status) {
		this.status = status;
	}
	public String getDate() {
		return date;
	}
	public void setDate(String date) {
		this.date = date;
	}
	public CompletedData(int id, String pname, String name, String status, String date) {
		super();
		this.id = id;
		this.pname = pname;
		this.name = name;
		this.status = status;
		this.date = date;
	}

	@Override
	public String toString() {
		return "CompetedData [id=" + id + ", pname=" + pname + ", name=" + name + ", status=" + status + ", date="
				+ date + "]";
	}
	
	
}
