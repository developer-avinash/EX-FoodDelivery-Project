package com.food.controler;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/LogoutServlet")
public class LogoutServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        // 1. Invalidate session
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }

        // 2. Delete JWT and email cookies properly
        Cookie jwt = new Cookie("jwt", "");
        jwt.setMaxAge(0);
        jwt.setPath("/"); // important: match path of original cookie

        Cookie email = new Cookie("email", "");
        email.setMaxAge(0);
        email.setPath("/"); // important

        response.addCookie(jwt);
        response.addCookie(email);

        // 3. Redirect to login page
        response.sendRedirect("login.jsp");
    }
}
