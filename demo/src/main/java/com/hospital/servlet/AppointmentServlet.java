package com.hospital.servlet;

import com.hospital.dao.AppointmentDAO;
import com.hospital.model.Appointment;
import com.hospital.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;

/**
 * AppointmentServlet.java
 * Handles booking new appointments and status updates by doctors.
 * Maps to /appointment URL pattern with action parameter routing.
 */
@WebServlet("/appointment")
public class AppointmentServlet extends HttpServlet {

    private final AppointmentDAO appointmentDAO = new AppointmentDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        // ── Session guard ──────────────────────────────────────────────────
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            res.sendRedirect("login.jsp");
            return;
        }

        String action = req.getParameter("action");

        if ("book".equals(action)) {
            handleBook(req, res, session);
        } else if ("updateStatus".equals(action)) {
            handleUpdateStatus(req, res, session);
        } else if ("delete".equals(action)) {
            handleDelete(req, res, session);
        } else {
            res.sendRedirect("index.jsp");
        }
    }

    // ── Book appointment (Patient) ─────────────────────────────────────────
    private void handleBook(HttpServletRequest req, HttpServletResponse res, HttpSession session)
            throws IOException, ServletException {

        User user = (User) session.getAttribute("user");

        String doctorIdStr      = req.getParameter("doctorId");
        String appointmentDateStr = req.getParameter("appointmentDate");

        // Server-side validation
        if (doctorIdStr == null || appointmentDateStr == null
                || doctorIdStr.isEmpty() || appointmentDateStr.isEmpty()) {
            req.setAttribute("error", "Please select a doctor and appointment date.");
            req.getRequestDispatcher("book_appointment.jsp").forward(req, res);
            return;
        }

        int  doctorId = Integer.parseInt(doctorIdStr);
        Date apptDate = Date.valueOf(appointmentDateStr);

        // Prevent booking past dates
        if (apptDate.before(new Date(System.currentTimeMillis()))) {
            req.setAttribute("error", "Appointment date cannot be in the past.");
            req.getRequestDispatcher("book_appointment.jsp").forward(req, res);
            return;
        }

        Appointment appt = new Appointment();
        appt.setUserId(user.getId());
        appt.setDoctorId(doctorId);
        appt.setAppointmentDate(apptDate);

        boolean booked = appointmentDAO.bookAppointment(appt);

        if (booked) {
            res.sendRedirect("view_appointments.jsp?booked=true");
        } else {
            req.setAttribute("error", "Booking failed. Please try again.");
            req.getRequestDispatcher("book_appointment.jsp").forward(req, res);
        }
    }

    // ── Update appointment status (Doctor: Approve / Reject) ───────────────
    private void handleUpdateStatus(HttpServletRequest req, HttpServletResponse res, HttpSession session)
            throws IOException {

        User user = (User) session.getAttribute("user");
        if (!"doctor".equals(user.getRole()) && !"admin".equals(user.getRole())) {
            res.sendRedirect("index.jsp");
            return;
        }

        int    appointmentId = Integer.parseInt(req.getParameter("appointmentId"));
        String newStatus     = req.getParameter("status"); // "Approved" | "Rejected"

        // Whitelist allowed statuses
        if (!"Approved".equals(newStatus) && !"Rejected".equals(newStatus)) {
            res.sendRedirect("doctor_dashboard.jsp?error=invalidStatus");
            return;
        }

        appointmentDAO.updateStatus(appointmentId, newStatus);
        res.sendRedirect("doctor_dashboard.jsp?updated=true");
    }

    // ── Delete appointment (Admin) ─────────────────────────────────────────
    private void handleDelete(HttpServletRequest req, HttpServletResponse res, HttpSession session)
            throws IOException {

        User user = (User) session.getAttribute("user");
        if (!"admin".equals(user.getRole())) {
            res.sendRedirect("index.jsp");
            return;
        }

        int id = Integer.parseInt(req.getParameter("appointmentId"));
        appointmentDAO.deleteAppointment(id);
        res.sendRedirect("admin_dashboard.jsp?deleted=true");
    }
}
