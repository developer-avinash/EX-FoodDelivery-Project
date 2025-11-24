package com.food.controler;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.foodapp.impl.RestaurantDaoImpl;
import com.foodapp.interfaces.RestaurantDao;
import com.foodapp.model.Restaurant;

@WebServlet("/GetAllRestaurants")
public class GetAllRestaurants extends HttpServlet
{
	
	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private ArrayList<Restaurant> restaurantList;

	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp)
			throws ServletException, IOException 
	{
		
		if(req.getCookies()[0].getValue()!=null) {  //instead of cookies[0]  write req.getCookies()[0]
			
			
			RestaurantDao rdao=new RestaurantDaoImpl();
			restaurantList=rdao.fetchAll();
			
			HttpSession session = req.getSession();
			session.setAttribute("restaurantList", restaurantList);
			
			resp.sendRedirect("userDashboard.jsp");
			

		}
		else {
			resp.sendRedirect("login.jsp");
		}
	}


}
