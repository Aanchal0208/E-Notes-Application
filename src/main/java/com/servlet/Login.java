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

@WebServlet("/Login")
public class Login extends HttpServlet {
	private static final long serialVersionUID = 1L;

    public Login() {
        super();
        // TODO Auto-generated constructor stub
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String email=request.getParameter("email");
		String pass=request.getParameter("pass");
		
		UserDAO dao=new UserDAO(DbConnection.getconn());
		User f=dao.selectUser(email, pass);
		
		HttpSession session=request.getSession();
		
		if(f!=null) {
			session.setAttribute("userObj", f);
			session.setAttribute("successmsg", "Login Successful...");
			response.sendRedirect("index.jsp");
		}else {
			session.setAttribute("errorsmsg", "Login Failed (Check the email and password)...");
			response.sendRedirect("login.jsp");
		}
	}

}
