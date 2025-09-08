package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.entity.Notes;

public class NotesDAO {
public Connection conn;

public NotesDAO(Connection conn) {
	super();
	this.conn = conn;
}

//insert notes
public boolean insertNotes(Notes n) {
	boolean f=false;
	try {
	String sql="insert into notes(notename,notecontent,userid) values(?,?,?)";
	PreparedStatement pst=conn.prepareStatement(sql);
	pst.setString(1, n.getName());
	pst.setString(2, n.getContent());
	pst.setString(3, n.getUserid());
	int value=pst.executeUpdate();
	if(value>0) {
		f=true;
	}
	}catch(Exception e) {
		e.printStackTrace();
	}
	return f;
}

//select all userid notes
public List<Notes> selectNotesByUserId(int userid) {
	List<Notes> list=new ArrayList<Notes>();
	Notes n=null;
	try {
		String sql="select * from notes where userid=?";
		PreparedStatement pst=conn.prepareStatement(sql);
		pst.setInt(1, userid);
		ResultSet rs=pst.executeQuery();
		while(rs.next()) {
			n=new Notes();
			n.setNoteid(rs.getInt("noteid"));
			n.setName(rs.getString("notename"));
			n.setContent(rs.getString("notecontent"));
			n.setUserid(rs.getString("userid"));
			list.add(n);
		}
	}catch(Exception e) {
		e.printStackTrace();
	}
	return list;
}

//delete notes
public boolean deleteNotes(int noteid) {
	boolean f=false;
	try {
		String sql="delete from notes where noteid = ?";
		PreparedStatement pst=conn.prepareStatement(sql);
		pst.setInt(1, noteid);
		int value=pst.executeUpdate();
		if(value>0) {
			f=true;
		}
	}catch(Exception e) {
		e.printStackTrace();
	}
	return f;
}

//select all userid notes
public List<Notes> selectNotesByUserId1(int userid) {
	List<Notes> list=new ArrayList<Notes>();
	Notes n=null;
	try {
		String sql="select * from notes where userid=?";
		PreparedStatement pst=conn.prepareStatement(sql);
		pst.setInt(1, userid);
		ResultSet rs=pst.executeQuery();
		while(rs.next()) {
			n=new Notes();
			n.setNoteid(rs.getInt("noteid"));
			n.setName(rs.getString("notename"));
			n.setContent(rs.getString("notecontent"));
			n.setUserid(rs.getString("userid"));
			list.add(n);
		}
	}catch(Exception e) {
		e.printStackTrace();
	}
	return list;
}

//update Notes
public boolean updateNotes(Notes noteid) {
	boolean f=false;
	try {
	String sql="update notes set notename=?, notecontent=? where noteid=?";
	PreparedStatement pst=conn.prepareStatement(sql);
	pst.setString(1, noteid.getName());
	pst.setString(2, noteid.getContent());
	pst.setInt(3, noteid.getNoteid());
	int value=pst.executeUpdate();
	if(value>0) {
		f=true;
	}
	}catch(Exception e) {
		e.printStackTrace();
	}
	return f;
}

//select noteid note
public Notes selectNotesByNoteId(int noteid) {
	Notes n=null;
	try {
		String sql="select * from notes where noteid=?";
		PreparedStatement pst=conn.prepareStatement(sql);
		pst.setInt(1, noteid);
		ResultSet rs=pst.executeQuery();
		while(rs.next()) {
			n=new Notes();
			n.setNoteid(rs.getInt("noteid"));
			n.setName(rs.getString("notename"));
			n.setContent(rs.getString("notecontent"));
			n.setUserid(rs.getString("userid"));
		}
	}catch(Exception e) {
		e.printStackTrace();
	}
	return n;
}

//search notes
public List<Notes> searchNotes(String name, String userid){
	List<Notes> list=new ArrayList<Notes>();
	Notes n=new Notes();
	try {
	String sql="select * from notes where notename like ? and userid = ?";
	PreparedStatement pst=conn.prepareStatement(sql);
	pst.setString(1, "%" + name + "%");
	pst.setString(2, userid);
	ResultSet rs=pst.executeQuery();
	while(rs.next()) {
		n=new Notes();
		n.setNoteid(rs.getInt("noteid"));
		n.setName(rs.getString("notename"));
		n.setContent(rs.getString("notecontent"));
		n.setUserid(rs.getString("userid"));
		list.add(n);
	}
	}catch(Exception e) {
		e.printStackTrace();
	}
	return list;
}
}
