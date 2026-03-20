<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page
        import="com.hospital.dao.AppointmentDAO, com.hospital.model.Appointment, com.hospital.model.User, java.util.List"
        %>

        <% User user=(User) session.getAttribute("user"); if (user==null ||
            !"patient".equals(session.getAttribute("userRole"))) { response.sendRedirect("login.jsp"); return; }
            AppointmentDAO apptDAO=new AppointmentDAO(); List<Appointment> appointments =
            apptDAO.getAppointmentsByUser(user.getId());

            int pendingCount = 0, approvedCount = 0, rejectedCount = 0;
            for (Appointment a : appointments) {
            if ("Pending".equals(a.getStatus())) pendingCount++;
            else if ("Approved".equals(a.getStatus())) approvedCount++;
            else if ("Rejected".equals(a.getStatus())) rejectedCount++;
            }
            %>

            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>My Appointments – MediCare</title>
                <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
                <link rel="stylesheet"
                    href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
                <link rel="stylesheet" href="css/style.css">
            </head>

            <body>

                <%@ include file="components/navbar.jsp" %>

                    <div class="page-header">
                        <div class="container d-flex justify-content-between align-items-center flex-wrap gap-3">
                            <div>
                                <h1><i class="bi bi-calendar-check me-3 text-teal"></i>My Appointments</h1>
                                <p class="text-muted mb-0">Track your consultation history and real-time status</p>
                            </div>
                            <a href="book_appointment.jsp" class="btn btn-primary-grad"
                                style="width: auto; padding: 0.7rem 2rem;">
                                <i class="bi bi-plus-lg me-2"></i>New Booking
                            </a>
                        </div>
                    </div>

                    <div class="container py-4">

                        <!-- Success message -->
                        <% if (request.getParameter("booked") !=null) { %>
                            <div class="alert-custom-success animate-up mb-4">
                                <i class="bi bi-check-circle-fill me-2"></i>
                                Appointment requested successfully! Our team will notify you once approved.
                            </div>
                            <% } %>

                                <!-- Summary Statistics -->
                                <div class="row g-3 mb-5">
                                    <div class="col-md-4">
                                        <div class="stat-card">
                                            <div class="stat-icon" style="font-size: 1.8rem;">📋</div>
                                            <div class="stat-value" style="font-size: 1.7rem;">
                                                <%= appointments.size() %>
                                            </div>
                                            <div class="stat-text">Total Applications</div>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="stat-card" style="border-color: rgba(255,193,7,0.3);">
                                            <div class="stat-icon" style="font-size: 1.8rem;">⏳</div>
                                            <div class="stat-value text-warning" style="font-size: 1.7rem;">
                                                <%= pendingCount %>
                                            </div>
                                            <div class="stat-text">Under Review</div>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="stat-card" style="border-color: rgba(40,167,69,0.3);">
                                            <div class="stat-icon" style="font-size: 1.8rem;">✅</div>
                                            <div class="stat-value text-success" style="font-size: 1.7rem;">
                                                <%= approvedCount %>
                                            </div>
                                            <div class="stat-text">Successfully Confirmed</div>
                                        </div>
                                    </div>
                                </div>

                                <!-- History Table -->
                                <div class="glass-card p-0 overflow-hidden animate-up">
                                    <div class="dashboard-header">
                                        <h5 class="mb-0 font-weight-bold">Appointment History</h5>
                                    </div>
                                    <div class="p-3">
                                        <% if (appointments.isEmpty()) { %>
                                            <div class="text-center py-5">
                                                <span style="font-size:4.5rem;">📅</span>
                                                <h5 class="mt-4">Your calendar is empty</h5>
                                                <p class="text-muted mb-4">Book your first consultation today with
                                                    India's best doctors.</p>
                                                <a href="doctors.jsp" class="btn btn-outline-teal"
                                                    style="padding: 0.7rem 2rem;">
                                                    <i class="bi bi-search me-2"></i>Find a Specialist
                                                </a>
                                            </div>
                                            <% } else { %>
                                                <div class="table-responsive">
                                                    <table class="table-dark-custom">
                                                        <thead>
                                                            <tr>
                                                                <th>#</th>
                                                                <th>Specialist</th>
                                                                <th>Specialization</th>
                                                                <th>Date & Time</th>
                                                                <th>Consultation Fee</th>
                                                                <th>Current Status</th>
                                                            </tr>
                                                        </thead>
                                                        <tbody>
                                                            <% int sno=1; for (Appointment appt : appointments) { String
                                                                status=appt.getStatus(); String
                                                                badgeClass="badge-pending" ; String icon="⏳" ; if
                                                                ("Approved".equals(status)) {
                                                                badgeClass="badge-approved" ; icon="✅" ; } else if
                                                                ("Rejected".equals(status)) {
                                                                badgeClass="badge-rejected" ; icon="❌" ; } %>
                                                                <tr>
                                                                    <td>
                                                                        <%= sno++ %>
                                                                    </td>
                                                                    <td>
                                                                        <div class="d-flex align-items-center gap-2">
                                                                            <div class="avatar-sm">👨‍⚕️</div>
                                                                            <strong>
                                                                                <%= appt.getDoctorName() %>
                                                                            </strong>
                                                                        </div>
                                                                    </td>
                                                                    <td><span class="spec-badge">
                                                                            <%= appt.getSpecialization() %>
                                                                        </span></td>
                                                                    <td>
                                                                        <div class="text-teal font-weight-bold">
                                                                            <i class="bi bi-calendar3 me-2"></i>
                                                                            <%= appt.getAppointmentDate() %>
                                                                        </div>
                                                                    </td>
                                                                    <td>
                                                                        <span class="text-primary font-weight-bold">₹<%=
                                                                                String.format("%.0f", appt.getFees()) %>
                                                                        </span>
                                                                    </td>
                                                                    <td>
                                                                        <span class="<%= badgeClass %>">
                                                                            <%= icon %>
                                                                                <%= status %>
                                                                        </span>
                                                                    </td>
                                                                </tr>
                                                                <% } %>
                                                        </tbody>
                                                    </table>
                                                </div>
                                                <% } %>
                                    </div>
                                </div>
                    </div>

                    <%@ include file="components/footer.jsp" %>

                        <script
                            src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

                        <style>
                            .avatar-sm {
                                width: 36px;
                                height: 36px;
                                background: var(--gradient-card);
                                border-radius: 50%;
                                display: flex;
                                align-items: center;
                                justify-content: center;
                                font-size: 1rem;
                                border: 1px solid rgba(255, 255, 255, 0.1);
                            }
                        </style>

            </body>

            </html>