package com.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

import com.conn.DbConnection;
import com.dao.*;
import com.entity.*;

@WebServlet("/addNotes")
public class addNotes extends HttpServlet {
	private static final long serialVersionUID = 1L;

    public addNotes() {
        super();
        // TODO Auto-generated constructor stub
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String name=request.getParameter("name");
		String content=request.getParameter("content");
		
		HttpSession session=request.getSession();
		
		User u=(User)session.getAttribute("userObj");
		String userIdStr = "";
		if(u!=null) {
			userIdStr = String.valueOf(u.getId());
		}
		
		Notes n=new Notes(name,content,userIdStr);
		NotesDAO dao=new NotesDAO(DbConnection.getconn());
		boolean f= dao.insertNotes(n);
		
		if(f) {
			session.setAttribute("sucmsg", "Note Inserted Successfully...");
			response.sendRedirect("addnotes.jsp");
		}else {
			session.setAttribute("errmsg", "Note Failed to Stored...");
			response.sendRedirect("addnotes.jsp");
		}
		
	}

}
