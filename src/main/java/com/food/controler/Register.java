package com.food.controler;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.foodapp.impl.UserDaoImpl;
import com.foodapp.model.User;

 


@WebServlet("/Register")
public class Register extends HttpServlet {

	private static final long serialVersionUID = 1L;
	private UserDaoImpl udaoi;

	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp)
			throws ServletException, IOException {
		
		String password=req.getParameter("password");
		if(password.equals(req.getParameter("cpassword"))) 
		{
			String username=req.getParameter("username");
			String email=req.getParameter("email");
			String address=req.getParameter("address");
			String role=req.getParameter("role");
			
			udaoi=new UserDaoImpl();
			int x=udaoi.insert(new User(username,password,email,address,role));
			if(x==1) {
				resp.sendRedirect("login.jsp");
			}
			else {
				resp.sendRedirect("failure.jsp");
			}
	
		}
		else 
		{
			resp.getWriter().println("password mismatch");
		}
		
		
	}
	
}
