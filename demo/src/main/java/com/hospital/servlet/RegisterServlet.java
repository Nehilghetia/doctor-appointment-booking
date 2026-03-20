package com.hospital.servlet;

import com.hospital.dao.UserDAO;
import com.hospital.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

/**
 * RegisterServlet.java
 * Handles patient registration form submission.
 * Validates input server-side and persists new user to DB.
 */
@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        // Sanitize inputs
        String name     = req.getParameter("name")    != null ? req.getParameter("name").trim()    : "";
        String email    = req.getParameter("email")   != null ? req.getParameter("email").trim()   : "";
        String password = req.getParameter("password")!= null ? req.getParameter("password").trim(): "";
        String confirm  = req.getParameter("confirm") != null ? req.getParameter("confirm").trim() : "";

        // ── Server-side validation ─────────────────────────────────────────
        if (name.isEmpty() || email.isEmpty() || password.isEmpty()) {
            req.setAttribute("error", "All fields are required.");
            req.getRequestDispatcher("register.jsp").forward(req, res);
            return;
        }

        if (!password.equals(confirm)) {
            req.setAttribute("error", "Passwords do not match.");
            req.getRequestDispatcher("register.jsp").forward(req, res);
            return;
        }

        if (password.length() < 6) {
            req.setAttribute("error", "Password must be at least 6 characters.");
            req.getRequestDispatcher("register.jsp").forward(req, res);
            return;
        }

        if (userDAO.emailExists(email)) {
            req.setAttribute("error", "Email already registered. Please login.");
            req.getRequestDispatcher("register.jsp").forward(req, res);
            return;
        }

        // ── Persist new user ───────────────────────────────────────────────
        User user = new User();
        user.setName(name);
        user.setEmail(email);
        user.setPassword(password); // Store hashed in production
        user.setRole("patient");

        boolean success = userDAO.registerUser(user);

        if (success) {
            res.sendRedirect("login.jsp?registered=true");
        } else {
            req.setAttribute("error", "Registration failed. Please try again.");
            req.getRequestDispatcher("register.jsp").forward(req, res);
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        res.sendRedirect("register.jsp");
    }
}
