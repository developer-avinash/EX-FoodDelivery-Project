package com.food.controler;


import java.io.IOException;
import java.util.Map.Entry;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.foodapp.impl.OrderItemsDaoImpl;
import com.foodapp.impl.OrdersDaoImpl;
import com.foodapp.model.Cart;
import com.foodapp.model.CartItem;
import com.foodapp.model.OrderItems;
import com.foodapp.model.Orders;
import com.foodapp.model.User;

@WebServlet("/checkout")
public class checkout extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private OrdersDaoImpl ordersDao;
    private OrderItemsDaoImpl orderItemsDao;

    @Override
    public void init() {
        ordersDao = new OrdersDaoImpl();
        orderItemsDao = new OrderItemsDaoImpl();
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession();
        Cart cart = (Cart) session.getAttribute("cart");
        User user = (User) session.getAttribute("u");

        if (cart == null || user == null || cart.getItems().isEmpty()) {
            resp.sendRedirect("userDashboard.jsp");
            return;
        }

        try {
            String paymentMethod = req.getParameter("paymentMethod");
            String restaurantId = (String) session.getAttribute("rid");

            // Create Order
            Orders order = new Orders();
            order.setUserId(user.getUserId());
            order.setRestaurantId(restaurantId);
            int totalAmount = cart.getItems().values().stream()
                    .mapToInt(i -> i.getPrice() * i.getQuantity())
                    .sum();
            order.setTotalAmount(totalAmount);
            order.setStatus("Pending");
            order.setPaymentMode(paymentMethod);

            // Insert Order and get generated ID
            int orderId = ordersDao.insert(order);
            if (orderId <= 0) {
                resp.sendRedirect("orderFailure.jsp");
                return;
            }

            // Insert Order Items
            boolean allInserted = true;
            for (Entry<String, CartItem> entry : cart.getItems().entrySet()) {
                CartItem item = entry.getValue();
                double itemTotal = item.getPrice() * item.getQuantity();
                int inserted = orderItemsDao.insert(
                        new OrderItems(orderId, item.getMenu_id(), item.getQuantity(), (int) itemTotal));
                if (inserted == 0) {
                    allInserted = false;
                    break;
                }
            }

            // Clear cart
            session.removeAttribute("cart");

            if (allInserted) {
                resp.sendRedirect("orderSuccess.jsp");
            } else {
                resp.sendRedirect("orderFailure.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("orderFailure.jsp");
        }
    }
}
