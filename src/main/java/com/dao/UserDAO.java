package com.dao;

import java.sql.Connection;

import com.entity.User;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
public class UserDAO {
public Connection conn;

public UserDAO(Connection conn) {
	super();
	this.conn = conn;
}

public boolean insertUser(User u) {
	boolean f=false;
	try {
		String sql="insert into users(name,email,password,about) values(?,?,?,?)";
		PreparedStatement pst=conn.prepareCall(sql);
		pst.setString(1, u.getName());
		pst.setString(2, u.getEmail());
		pst.setString(3, u.getPassword());
		pst.setString(4, u.getAbout());
		int rs=pst.executeUpdate();
		if(rs>0) {
			f=true;
		}
	}catch(Exception e) {
		e.printStackTrace();
	}
	return f;
}

public User selectUser(String p, String q) {
	User u=null;
	try {
		String sql="select * from users where email=? and password=?";
		PreparedStatement pst= conn.prepareStatement(sql);
		pst.setString(1, p);
		pst.setString(2, q);
		ResultSet rs=pst.executeQuery();
		if(rs.next()) {
			u=new User();
			u.setId(rs.getInt("id"));
			u.setName(rs.getString("name"));
			u.setEmail(rs.getString("email"));
			u.setPassword(rs.getString("password"));
			u.setAbout(rs.getString("about"));
		}
	} catch (Exception e) {
		e.printStackTrace();
	}

	return u;
	
}
}
