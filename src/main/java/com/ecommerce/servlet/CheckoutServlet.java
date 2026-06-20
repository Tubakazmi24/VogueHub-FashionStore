package com.ecommerce.servlet;

import com.ecommerce.model.*;
import com.ecommerce.dao.OrderDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        
        if (cart == null || cart.isEmpty()) {
            response.sendRedirect("cart.jsp");
            return;
        }
        
        request.getRequestDispatcher("/checkout.jsp").forward(request, response);
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        User user = (User) session.getAttribute("user");
        
        if (cart == null || cart.isEmpty()) {
            response.sendRedirect("home");
            return;
        }
        
        // Get shipping info
        String name = request.getParameter("name");
        String address = request.getParameter("address") + ", " + request.getParameter("city") + " - " + request.getParameter("zip");
        
        double total = 5.00; // Shipping
        for (CartItem item : cart) {
            total += item.getSubtotal();
        }
        
        // Save to Database if user is logged in
        if (user != null) {
            OrderDAO orderDAO = new OrderDAO();
            int orderId = orderDAO.createOrder(user.getId(), total, address);
            
            if (orderId != -1) {
                for (CartItem item : cart) {
                    orderDAO.addOrderItem(orderId, item.getProduct().getId(), item.getQuantity(), item.getProduct().getPrice());
                }
            }
        }
        
        session.removeAttribute("cart");
        response.sendRedirect("order-success.jsp");
    }
}
