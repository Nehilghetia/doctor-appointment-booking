package com.hospital.servlet;

import com.hospital.dao.UserDAO;
import com.hospital.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

/**
 * LoginServlet.java
 * Authenticates users (patient / doctor / admin) and establishes session.
 * Routes to the appropriate dashboard based on role.
 */
@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String email = req.getParameter("email") != null ? req.getParameter("email").trim() : "";
        String password = req.getParameter("password") != null ? req.getParameter("password").trim() : "";

        // ── Server-side validation ─────────────────────────────────────────
        if (email.isEmpty() || password.isEmpty()) {
            req.setAttribute("error", "Email and password are required.");
            req.getRequestDispatcher("login.jsp").forward(req, res);
            return;
        }

        // ── Authenticate ───────────────────────────────────────────────────
        try {
            User user = userDAO.validateLogin(email, password);

            if (user == null) {
                req.setAttribute("error", "Invalid email or password. Please try again.");
                req.getRequestDispatcher("login.jsp").forward(req, res);
                return;
            }

            // ── Create session ─────────────────────────────────────────────────
            HttpSession session = req.getSession(true);
            session.setAttribute("user", user);
            session.setAttribute("userId", user.getId());
            session.setAttribute("userName", user.getName());
            session.setAttribute("userRole", user.getRole());
            session.setMaxInactiveInterval(30 * 60); // 30-minute session timeout

            // ── Role-based redirect ────────────────────────────────────────────
            switch (user.getRole()) {
                case "admin":
                    res.sendRedirect("admin_dashboard.jsp");
                    break;
                case "doctor":
                    res.sendRedirect("doctor_dashboard.jsp");
                    break;
                default: // patient
                    res.sendRedirect("index.jsp");
            }
        } catch (Exception e) {
            req.setAttribute("error", "Database connection error: " + e.getMessage());
            req.getRequestDispatcher("login.jsp").forward(req, res);
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        res.sendRedirect("login.jsp");
    }
}
