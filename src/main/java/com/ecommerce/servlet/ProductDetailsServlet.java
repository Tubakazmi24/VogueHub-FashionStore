package com.ecommerce.servlet;

import com.ecommerce.dao.ProductDAO;
import com.ecommerce.model.Product;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/product-details")
public class ProductDetailsServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String idStr = request.getParameter("id");
        if (idStr != null) {
            try {
                int id = Integer.parseInt(idStr);
                ProductDAO productDAO = new ProductDAO();
                Product product = productDAO.getProductById(id);
                
                if (product != null) {
                    java.util.List<Product> relatedProducts = productDAO.getProductsByCategory(product.getCategoryId());
                    // Remove current product from related list
                    relatedProducts.removeIf(p -> p.getId() == product.getId());
                    
                    request.setAttribute("product", product);
                    request.setAttribute("relatedProducts", relatedProducts);
                    request.getRequestDispatcher("/product-details.jsp").forward(request, response);
                    return;
                }
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }
        response.sendRedirect("home");
    }
}
