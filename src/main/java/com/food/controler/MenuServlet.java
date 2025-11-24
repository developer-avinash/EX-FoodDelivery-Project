package com.food.controler;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.foodapp.impl.MenuDaoImpl;
import com.foodapp.interfaces.MenuDao;
import com.foodapp.model.Menu;




@WebServlet("/MenuServlet")
public class MenuServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private ArrayList<Menu> menuList;
	
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) 
			throws ServletException, IOException {
		
		HttpSession session=req.getSession();
		MenuDao mdao=new MenuDaoImpl();
		
		String rid=req.getParameter("restaurantId");
		//System.out.println(rid);
		session.setAttribute("rid",req.getParameter("restaurantId"));
		
		
		//System.out.println(id);
		
		menuList=mdao.fetchMenuByRestaurantId(rid);
		
		System.out.println(menuList);
		
		
		

		
		
		session.setAttribute("menuList", menuList);
		resp.sendRedirect("Menu.jsp");
		
		
		
		
		
		
	}

    

}
