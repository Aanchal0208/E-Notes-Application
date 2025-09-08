package com.entity;

public class Notes {
	public int noteid;
public String name;
public String content;
public String userid;

public Notes(int noteid, String name, String content) {
	super();
	this.noteid = noteid;
	this.name = name;
	this.content = content;
}
public Notes(String name, String content, String userid) {
	super();
	this.name = name;
	this.content = content;
	this.userid = userid;
}
public Notes() {
	super();
	// TODO Auto-generated constructor stub
}
public Notes(String name, String content) {
	super();
	this.name = name;
	this.content = content;
}
public String getName() {
	return name;
}
public void setName(String name) {
	this.name = name;
}
public String getContent() {
	return content;
}
public void setContent(String content) {
	this.content = content;
}
public String getUserid() {
	return userid;
}
public void setUserid(String userid) {
	this.userid = userid;
}
public int getNoteid() {
	return noteid;
}
public void setNoteid(int noteid) {
	this.noteid = noteid;
}

}
