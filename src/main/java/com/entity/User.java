package com.entity;

public class User {
public int id;
public String name,email,password,about;
public User() {
	super();
	// TODO Auto-generated constructor stub
}

public User(String name, String email, String password, String about) {
	super();
	this.name = name;
	this.email = email;
	this.password = password;
	this.about = about;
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
public String getPassword() {
	return password;
}
public void setPassword(String password) {
	this.password = password;
}
public String getAbout() {
	return about;
}
public void setAbout(String about) {
	this.about = about;
}

}
