package com.ecommerce.servlet;

import com.ecommerce.model.*;
import com.ecommerce.dao.ProductDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/add-to-wishlist")
public class AddToWishlistServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String idStr = request.getParameter("id");
        if (idStr != null) {
            int id = Integer.parseInt(idStr);
            ProductDAO productDAO = new ProductDAO();
            Product product = productDAO.getProductById(id);

            if (product != null) {
                HttpSession session = request.getSession();
                List<Product> wishlist = (List<Product>) session.getAttribute("wishlist");
                if (wishlist == null) {
                    wishlist = new ArrayList<>();
                }
                
                // Check if already in wishlist
                boolean exists = false;
                for (Product p : wishlist) {
                    if (p.getId() == product.getId()) {
                        exists = true;
                        break;
                    }
                }
                
                if (exists) {
                    wishlist.removeIf(p -> p.getId() == product.getId());
                } else {
                    wishlist.add(product);
                }
                session.setAttribute("wishlist", wishlist);
            }
        }
        
        String referer = request.getHeader("referer");
        response.sendRedirect(referer != null ? referer : "home");
    }
}
