package com.lab5.servlet;

import com.lab5.dao.UserManager;
import com.lab5.entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/searchFpt")
public class SearchServlet extends HttpServlet {
    private UserManager userManager;
    
    @Override
    public void init() {
        userManager = new UserManager();
    }
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        // Gọi phương thức tìm user FPT non-admin
        List<User> fptUsers = userManager.findFptNonAdminUsers();
        req.setAttribute("fptUsers", fptUsers);
        req.setAttribute("fromFpt", true);  // Đánh dấu để hiển thị thông báo
        req.getRequestDispatcher("/search.jsp").forward(req, resp);
    }
    
    @Override
    public void destroy() {
        if (userManager != null) userManager.close();
    }
}