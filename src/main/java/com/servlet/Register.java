package com.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

import com.conn.DbConnection;
import com.dao.UserDAO;
import com.entity.User;

@WebServlet("/Register")
public class Register extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    public Register() {
        super();
        // TODO Auto-generated constructor stub
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String name=request.getParameter("name");
		String email=request.getParameter("email");
		String pass=request.getParameter("pass");
		String about=request.getParameter("about");
		
		User u=new User(name,email,pass,about);
		UserDAO dao=new UserDAO(DbConnection.getconn());
		boolean f=dao.insertUser(u);
		
		HttpSession session=request.getSession();
		
		if(f) {
			session.setAttribute("sucssmsg","Register Sucessfully...");
			response.sendRedirect("register.jsp");
		}else {
			session.setAttribute("errormsg","Register Failed...");
			response.sendRedirect("register.jsp");
		}
		
	}

}
