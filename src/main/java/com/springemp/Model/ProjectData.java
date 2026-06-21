package com.springemp.Model;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;

@Entity
@Table(name="project")
public class ProjectData {

	@Id
	@GeneratedValue(strategy=GenerationType.AUTO)
	private int id;
	private String name;
	private String dev;
	private String description;
	private String date;
	
	public ProjectData() {
		super();
		// TODO Auto-generated constructor stub
	}
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getDev() {
		return dev;
	}
	public void setDev(String dev) {
		this.dev = dev;
	}
	public String getDescription() {
		return description;
	}
	public void setDescription(String description) {
		this.description = description;
	}
	public String getDate() {
		return date;
	}
	public void setDate(String date) {
		this.date = date;
	}
	
	public ProjectData(int id, String name, String dev, String description, String date) {
		super();
		this.id = id;
		this.name = name;
		this.dev = dev;
		this.description = description;
		this.date = date;
	}
	@Override
	public String toString() {
		return "ProjectData [id=" + id + ", name=" + name + ", dev=" + dev + ", description=" + description + ", date="
				+ date + "]";
	}
	
}
