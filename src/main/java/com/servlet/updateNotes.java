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

@WebServlet("/updateNotes")
public class updateNotes extends HttpServlet {
	private static final long serialVersionUID = 1L;

    public updateNotes() {
        super();
        // TODO Auto-generated constructor stub
    }


	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		int noteid=Integer.parseInt(request.getParameter("noteid"));
		String name=request.getParameter("name");
		String content=request.getParameter("content");
		
		Notes n=new Notes(noteid,name,content);
		NotesDAO dao=new NotesDAO(DbConnection.getconn());
		boolean f=dao.updateNotes(n);
		HttpSession session=request.getSession();
		if(f) {
			session.setAttribute("sucmsg", "Record Updated Sucessfully...");
			response.sendRedirect("updateNotes.jsp?noteid=" + noteid);
		}else {
			session.setAttribute("errmsg", "Record Failed to Update...");
			response.sendRedirect("updateNotes.jsp?noteid=" + noteid);
		}
	}

}
