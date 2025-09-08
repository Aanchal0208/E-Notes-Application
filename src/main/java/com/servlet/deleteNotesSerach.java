package com.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.net.URLEncoder;

import com.conn.DbConnection;
import com.dao.NotesDAO;

@WebServlet("/deleteNotesSerach")
public class deleteNotesSerach extends HttpServlet {
	private static final long serialVersionUID = 1L;

    public deleteNotesSerach() {
        super();
        // TODO Auto-generated constructor stub
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		int n1=Integer.parseInt(request.getParameter("noteid"));
		String name = request.getParameter("name");
		NotesDAO dao=new NotesDAO(DbConnection.getconn());
		boolean f=dao.deleteNotes(n1);
		HttpSession session=request.getSession();
		String encodedName = URLEncoder.encode(name, "UTF-8");
		if(f) {
			response.sendRedirect("serachNotes.jsp?name="+encodedName);
			session.setAttribute("sucess", "Record Deleted Successfully...");
		}else {
			response.sendRedirect("serachNotes.jsp?name="+encodedName);
			session.setAttribute("error", "Deleting the record get Failed...");
		}
	}


	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
