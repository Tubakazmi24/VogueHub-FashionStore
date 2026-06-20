package com.ecommerce.servlet;

import com.ecommerce.model.Product;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/remove-from-wishlist")
public class RemoveFromWishlistServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String idStr = request.getParameter("id");
        if (idStr != null) {
            int id = Integer.parseInt(idStr);
            HttpSession session = request.getSession();
            List<Product> wishlist = (List<Product>) session.getAttribute("wishlist");
            
            if (wishlist != null) {
                wishlist.removeIf(p -> p.getId() == id);
                session.setAttribute("wishlist", wishlist);
            }
        }
        response.sendRedirect("wishlist.jsp");
    }
}
