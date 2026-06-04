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

@WebServlet("/user")
public class UserServlet extends HttpServlet {
    private UserManager userManager;
    
    @Override
    public void init() {
        userManager = new UserManager();
    }
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        String action = req.getParameter("action");
        
        if (action == null) action = "list";
        
        switch (action) {
            case "list":
                listUsers(req, resp);
                break;
            case "add":
                req.getRequestDispatcher("/add.jsp").forward(req, resp);
                break;
            case "edit":
                editUser(req, resp);
                break;
            case "delete":
                deleteUser(req, resp);
                break;
            case "search":
                searchUsers(req, resp);
                break;
            default:
                listUsers(req, resp);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        String action = req.getParameter("action");
        
        if ("add".equals(action)) {
            addUser(req, resp);
        } else if ("edit".equals(action)) {
            updateUser(req, resp);
        }
    }
    
    private void listUsers(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        List<User> users = userManager.getAllUsers();
        req.setAttribute("users", users);
        req.getRequestDispatcher("/list.jsp").forward(req, resp);
    }
    
    private void editUser(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        String id = req.getParameter("id");
        User user = userManager.findById(id);
        req.setAttribute("user", user);
        req.getRequestDispatcher("/edit.jsp").forward(req, resp);
    }
    
    private void addUser(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        String id = req.getParameter("id");
        String password = req.getParameter("password");
        String fullname = req.getParameter("fullname");
        String email = req.getParameter("email");
        String phone = req.getParameter("phone");
        boolean admin = req.getParameter("admin") != null;
        
        User user = new User(id, password, fullname, email, phone, admin);
        String result = userManager.createUser(user);
        
        if ("success".equals(result)) {
            resp.sendRedirect(req.getContextPath() + "/user?action=list&msg=added");
        } else {
            req.setAttribute("error", result);
            req.setAttribute("user", user);
            req.getRequestDispatcher("/add.jsp").forward(req, resp);
        }
    }
    
    private void updateUser(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        String id = req.getParameter("id");
        String password = req.getParameter("password");
        String fullname = req.getParameter("fullname");
        String email = req.getParameter("email");
        String phone = req.getParameter("phone");
        boolean admin = req.getParameter("admin") != null;
        
        User user = new User(id, password, fullname, email, phone, admin);
        String result = userManager.updateUser(user);
        
        if ("success".equals(result)) {
            resp.sendRedirect(req.getContextPath() + "/user?action=list&msg=updated");
        } else {
            req.setAttribute("error", result);
            req.setAttribute("user", user);
            req.getRequestDispatcher("/edit.jsp").forward(req, resp);
        }
    }
    
    private void deleteUser(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        String id = req.getParameter("id");
        String result = userManager.deleteUser(id);
        resp.sendRedirect(req.getContextPath() + "/user?action=list&msg=deleted");
    }
    
    // THÊM METHOD SEARCH NÀY
    private void searchUsers(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        String keyword = req.getParameter("keyword");
        List<User> users = userManager.searchUsers(keyword);
        req.setAttribute("users", users);
        req.setAttribute("keyword", keyword);
        req.getRequestDispatcher("/search.jsp").forward(req, resp);
    }
    
    @Override
    public void destroy() {
        if (userManager != null) userManager.close();
    }
}