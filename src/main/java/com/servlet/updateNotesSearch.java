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
import com.entity.Notes;

@WebServlet("/updateNotesSearch")
public class updateNotesSearch extends HttpServlet {
	private static final long serialVersionUID = 1L;

    public updateNotesSearch() {
        super();
        // TODO Auto-generated constructor stub
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		int noteid=Integer.parseInt(request.getParameter("noteid"));
		String name=request.getParameter("name");
		String content=request.getParameter("content");
		
		Notes n=new Notes(noteid,name,content);
		NotesDAO dao=new NotesDAO(DbConnection.getconn());
		boolean f=dao.updateNotes(n);
		HttpSession session=request.getSession();
		String encodedName = URLEncoder.encode(name, "UTF-8");
		if(f) {
			session.setAttribute("sucmsg", "Record Updated Sucessfully...");
			response.sendRedirect("serachNotes.jsp?name=" + encodedName);
		}else {
			session.setAttribute("errmsg", "Record Failed to Update...");
			response.sendRedirect("serachNotes.jsp?name=" + encodedName);
		}
	}

}
