package com.food.controler;

import java.io.IOException;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.food.JWT.JwtUtil;
import com.foodapp.impl.RestaurantDaoImpl;
import com.foodapp.impl.UserDaoImpl;
import com.foodapp.interfaces.RestaurantDao;
import com.foodapp.model.Restaurant;
import com.foodapp.model.User;

@WebServlet("/LoginServelet")
public class LoginServelet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void service(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        UserDaoImpl udaoi = new UserDaoImpl();
        User u = udaoi.fetchByEmailAndPassword(email, password);

        if (u != null) {

            //  Generate JWT token and expiry
            String token = JwtUtil.generateToken(u.getEmail());
            long expiry = JwtUtil.getExpiryMillis(token);

            //  Store both in session
            session.setAttribute("jwtToken", token);
            session.setAttribute("jwtExpiry", expiry);
            session.setAttribute("u", u);

            //  Optional: Set HttpOnly cookie for JWT
            Cookie jwtCookie = new Cookie("jwtToken", token);
            jwtCookie.setHttpOnly(true);
            jwtCookie.setPath("/");
            jwtCookie.setMaxAge(15 * 60); // 15 minutes
            resp.addCookie(jwtCookie);

            // ✅ 4. Redirect according to role
            if ("admin".equalsIgnoreCase(u.getRole())) {
                RestaurantDao rdao = new RestaurantDaoImpl();
                ArrayList<Restaurant> restaurantList = rdao.fetchAll();
                session.setAttribute("restaurantList", restaurantList);
                session.setAttribute("admin", u);
                req.getRequestDispatcher("adminDashboard.jsp").forward(req, resp);
            } else {
                RestaurantDao rdao = new RestaurantDaoImpl();
                ArrayList<Restaurant> restaurantList = rdao.fetchAll();
                session.setAttribute("restaurantList", restaurantList);
                req.getRequestDispatcher("userDashboard.jsp").forward(req, resp);
            }

        } else {
            req.setAttribute("error", "Invalid Email or Password");
            req.getRequestDispatcher("login.jsp").forward(req, resp);
        }
    }
}










/*
 * package com.food.controler;
 * 
 * import java.io.IOException; import java.util.ArrayList;
 * 
 * import javax.servlet.ServletException; import
 * javax.servlet.annotation.WebServlet; import javax.servlet.http.Cookie; import
 * javax.servlet.http.HttpServlet; import javax.servlet.http.HttpServletRequest;
 * import javax.servlet.http.HttpServletResponse; import
 * javax.servlet.http.HttpSession;
 * 
 * import com.foodapp.impl.RestaurantDaoImpl; import
 * com.foodapp.impl.UserDaoImpl; import com.foodapp.interfaces.RestaurantDao;
 * import com.foodapp.model.Restaurant; import com.foodapp.model.User;
 * 
 * @WebServlet("/LoginServelet") public class LoginServelet extends HttpServlet
 * {
 * 
 * private static final long serialVersionUID = 1L; private UserDaoImpl udaoi;
 * private User u; private ArrayList<Restaurant> restaurantList;
 * 
 * 
 * @Override protected void service(HttpServletRequest req, HttpServletResponse
 * resp) throws ServletException, IOException {
 * 
 * 
 * 
 * HttpSession session =req.getSession();
 * 
 * 
 * String email=req.getParameter("email"); String
 * password=req.getParameter("password");
 * 
 * udaoi=new UserDaoImpl(); u = udaoi.fetchByEmailAndPassword(email, password);
 * 
 * System.out.println(u);
 * 
 * Cookie ck=new Cookie("email",email); resp.addCookie(ck);
 * 
 * // System.out.println(u.getRole()); if (u != null) {
 * 
 * if(u.getRole().equals("admin")) {
 * 
 * RestaurantDao rdao=new RestaurantDaoImpl(); restaurantList=rdao.fetchAll();
 * 
 * //System.out.println(restaurantList);
 * 
 * session.setAttribute("restaurantList", restaurantList);
 * 
 * session.setAttribute("admin", u);
 * req.getRequestDispatcher("adminDashboard.jsp").forward(req, resp);
 * 
 * }else {
 * 
 * session.setAttribute("u", u);
 * req.getRequestDispatcher("GetAllRestaurants").forward(req, resp); } } else {
 * req.setAttribute("error", "Invalid Email or Password");
 * req.getRequestDispatcher("login.jsp").forward(req, resp); }
 * 
 * 
 * 
 * 
 * // u = udaoi.fetch(email);
 * 
 * // req.getRequestDispatcher("GetAllRestaurants").forward(req,resp);
 * 
 * 
 * }
 * 
 * 
 * }
 */