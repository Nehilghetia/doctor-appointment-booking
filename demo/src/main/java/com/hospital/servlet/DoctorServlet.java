package com.hospital.servlet;

import com.hospital.dao.DoctorDAO;
import com.hospital.model.Doctor;
import com.hospital.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

/**
 * DoctorServlet.java
 * Admin-only controller for managing doctor records.
 * Supports add, update, and delete actions via action parameter.
 */
@WebServlet("/doctor")
public class DoctorServlet extends HttpServlet {

    private final DoctorDAO doctorDAO = new DoctorDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        // ── Session + Role Guard ───────────────────────────────────────────
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            res.sendRedirect("login.jsp");
            return;
        }
        User user = (User) session.getAttribute("user");
        if (!"admin".equals(user.getRole())) {
            res.sendRedirect("index.jsp");
            return;
        }

        String action = req.getParameter("action");

        switch (action == null ? "" : action) {
            case "add":
                handleAdd(req, res);
                break;
            case "update":
                handleUpdate(req, res);
                break;
            case "delete":
                handleDelete(req, res);
                break;
            default:
                res.sendRedirect("admin_dashboard.jsp");
        }
    }

    // ── Add new doctor ─────────────────────────────────────────────────────
    private void handleAdd(HttpServletRequest req, HttpServletResponse res) throws IOException, ServletException {
        String name = req.getParameter("name") != null ? req.getParameter("name").trim() : "";
        String email = req.getParameter("email") != null ? req.getParameter("email").trim() : "";
        String specialization = req.getParameter("specialization") != null ? req.getParameter("specialization").trim()
                : "";
        String feesStr = req.getParameter("fees") != null ? req.getParameter("fees").trim() : "0";
        String password = req.getParameter("password") != null ? req.getParameter("password").trim() : "";

        if (name.isEmpty() || email.isEmpty() || specialization.isEmpty() || password.isEmpty()) {
            req.setAttribute("error", "Name, Email, Specialization and Password are required.");
            req.getRequestDispatcher("admin_dashboard.jsp").forward(req, res);
            return;
        }

        double fees;
        try {
            fees = Double.parseDouble(feesStr);
        } catch (NumberFormatException e) {
            fees = 0.0;
        }

        Doctor doc = new Doctor();
        doc.setName(name);
        doc.setEmail(email);
        doc.setSpecialization(specialization);
        doc.setFees(fees);
        doc.setPassword(password);

        doctorDAO.addDoctor(doc);
        res.sendRedirect("admin_dashboard.jsp?added=true");
    }

    // ── Update doctor ──────────────────────────────────────────────────────
    private void handleUpdate(HttpServletRequest req, HttpServletResponse res) throws IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        String name = req.getParameter("name") != null ? req.getParameter("name").trim() : "";
        String email = req.getParameter("email") != null ? req.getParameter("email").trim() : "";
        String specialization = req.getParameter("specialization") != null ? req.getParameter("specialization").trim()
                : "";
        String feesStr = req.getParameter("fees") != null ? req.getParameter("fees").trim() : "0";
        String password = req.getParameter("password") != null ? req.getParameter("password").trim() : "";

        double fees;
        try {
            fees = Double.parseDouble(feesStr);
        } catch (NumberFormatException e) {
            fees = 0.0;
        }

        Doctor doc = new Doctor();
        doc.setId(id);
        doc.setName(name);
        doc.setEmail(email);
        doc.setSpecialization(specialization);
        doc.setFees(fees);
        doc.setPassword(password);

        doctorDAO.updateDoctor(doc);
        res.sendRedirect("admin_dashboard.jsp?updated=true");
    }

    // ── Delete doctor ──────────────────────────────────────────────────────
    private void handleDelete(HttpServletRequest req, HttpServletResponse res) throws IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        doctorDAO.deleteDoctor(id);
        res.sendRedirect("admin_dashboard.jsp?deleted=true");
    }
}
