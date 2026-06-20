package com.ecommerce.servlet;

import com.ecommerce.dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/reset-password")
public class ResetPasswordServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String email = (String) session.getAttribute("resetEmail");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        
        if (email == null) {
            response.sendRedirect("forgot-password.jsp");
            return;
        }
        
        if (password != null && password.equals(confirmPassword)) {
            UserDAO userDAO = new UserDAO();
            boolean success = userDAO.updatePassword(email, password);
            
            if (success) {
                session.removeAttribute("resetEmail");
                request.setAttribute("success", "Password updated successfully! Please login.");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            } else {
                request.setAttribute("error", "Failed to update password. Try again.");
                request.getRequestDispatcher("reset-password.jsp").forward(request, response);
            }
        } else {
            request.setAttribute("error", "Passwords do not match!");
            request.getRequestDispatcher("reset-password.jsp").forward(request, response);
        }
    }
}
