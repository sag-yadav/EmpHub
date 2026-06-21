package com.springemp.Model;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;



@Entity
@Table(name="attendence")
public class Attendencedata {

	@Id
	@GeneratedValue(strategy=GenerationType.AUTO)
	private int id;
	private String name;
	private String email;
	private String dsg;
private String attend;

	public Attendencedata() {}
	
	public Attendencedata(int id, String name, String email, String dsg,String attend) {
		super();
		this.id = id;
		this.name = name;
		this.email = email;
		this.dsg = dsg;
		this.attend= attend;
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

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getDsg() {
		return dsg;
	}

	public void setDsg(String dsg) {
		this.dsg = dsg;
	}

	public String getAttend() {
		return attend;
	}

	public void setAttend(String attend) {
		this.attend = attend;
	}

	@Override
	public String toString() {
		return "Attendencedata [id=" + id + ", name=" + name + ", email=" + email + ", dsg=" + dsg + ", attend="
				+ attend + "]";
	}

	
}
