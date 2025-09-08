package com.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

import com.conn.DbConnection;
import com.dao.NotesDAO;
import com.entity.Notes;

@WebServlet("/deleteNotes")
public class deleteNotes extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    public deleteNotes() {
        super();
        // TODO Auto-generated constructor stub
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		int n1=Integer.parseInt(request.getParameter("noteid"));
		NotesDAO dao=new NotesDAO(DbConnection.getconn());
		boolean f=dao.deleteNotes(n1);
		HttpSession session=request.getSession();
		if(f) {
			response.sendRedirect("ShowNotes.jsp");
			session.setAttribute("sucess", "Record Deleted Successfully...");
		}else {
			response.sendRedirect("ShowNotes.jsp");
			session.setAttribute("error", "Deleting the record get Failed...");
		}
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
