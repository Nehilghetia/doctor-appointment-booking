<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.hospital.dao.AppointmentDAO, com.hospital.dao.DoctorDAO" %>
        <%@ page
            import="com.hospital.model.Appointment, com.hospital.model.Doctor, com.hospital.model.User, java.util.List"
            %>
            <% User loggedUser=(User) session.getAttribute("user"); if (loggedUser==null ||
                !"doctor".equals(loggedUser.getRole())) { response.sendRedirect("login.jsp"); return; } DoctorDAO
                docDAO=new DoctorDAO(); Doctor doctor=docDAO.getDoctorByUserId(loggedUser.getId()); AppointmentDAO
                apptDAO=new AppointmentDAO(); List<Appointment> appointments = (doctor != null)
                ? apptDAO.getAppointmentsByDoctor(doctor.getId())
                : new java.util.ArrayList<>();

                    long pending = 0, approved = 0, rejected = 0;
                    for (Appointment a : appointments) {
                    if ("Pending".equals(a.getStatus())) pending++;
                    else if ("Approved".equals(a.getStatus())) approved++;
                    else if ("Rejected".equals(a.getStatus())) rejected++;
                    }
                    %>
                    <!DOCTYPE html>
                    <html lang="en">

                    <head>
                        <meta charset="UTF-8">
                        <meta name="viewport" content="width=device-width, initial-scale=1.0">
                        <title>Doctor Panel – MediCare</title>
                        <link rel="stylesheet"
                            href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
                        <link rel="stylesheet"
                            href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
                        <link rel="stylesheet" href="css/style.css">
                    </head>

                    <body>

                        <%@ include file="components/navbar.jsp" %>

                            <div class="page-header">
                                <div
                                    class="container d-flex justify-content-between align-items-center flex-wrap gap-3">
                                    <div>
                                        <h1><i class="bi bi-stethoscope me-3 text-teal"></i>Doctor Dashboard</h1>
                                        <p class="text-light mb-0" style="opacity: 0.9; font-weight: 500;">
                                            Welcome, <strong class="text-teal">
                                                <%= loggedUser.getName() %>
                                            </strong>
                                            <% if (doctor !=null) { %> • <span class="spec-badge">
                                                    <%= doctor.getSpecialization() %>
                                                </span>
                                                • <span style="font-size: 0.85rem; opacity: 0.8;">
                                                    <%= doctor.getEmail() %>
                                                </span>
                                                <% } %>
                                        </p>
                                    </div>
                                    <div class="d-flex gap-2">
                                        <div class="badge-custom">
                                            <i class="bi bi-clock-history me-1"></i>
                                            <%= new java.util.Date().toString().substring(0, 10) %>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="container py-4">

                                <!-- Feedback alerts -->
                                <% if (request.getParameter("updated") !=null) { %>
                                    <div class="alert-custom-success animate-up mb-4">
                                        <i class="bi bi-check-circle-fill me-2"></i>Appointment status has been updated
                                        successfully.
                                    </div>
                                    <% } %>

                                        <!-- Stats Row -->
                                        <div class="row g-3 mb-5">
                                            <div class="col-md-3">
                                                <div class="stat-card">
                                                    <div class="stat-icon">📋</div>
                                                    <div class="stat-value">
                                                        <%= appointments.size() %>
                                                    </div>
                                                    <div class="stat-text">Assignments</div>
                                                </div>
                                            </div>
                                            <div class="col-md-3">
                                                <div class="stat-card" style="border-color: rgba(255,193,7,0.3);">
                                                    <div class="stat-icon">⏳</div>
                                                    <div class="stat-value text-warning">
                                                        <%= pending %>
                                                    </div>
                                                    <div class="stat-text">Waitlist</div>
                                                </div>
                                            </div>
                                            <div class="col-md-3">
                                                <div class="stat-card" style="border-color: rgba(40,167,69,0.3);">
                                                    <div class="stat-icon">✅</div>
                                                    <div class="stat-value text-success">
                                                        <%= approved %>
                                                    </div>
                                                    <div class="stat-text">Confirmed</div>
                                                </div>
                                            </div>
                                            <div class="col-md-3">
                                                <div class="stat-card" style="border-color: rgba(220,53,69,0.3);">
                                                    <div class="stat-icon">❌</div>
                                                    <div class="stat-value text-danger">
                                                        <%= rejected %>
                                                    </div>
                                                    <div class="stat-text">Cancelled</div>
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Appointments Table -->
                                        <div class="glass-card p-0 overflow-hidden animate-up">
                                            <div
                                                class="dashboard-header d-flex justify-content-between align-items-center">
                                                <h5 class="mb-0 font-weight-bold">Patient Appointments</h5>
                                                <span class="badge bg-dark px-3 py-2 border-1 border-secondary">
                                                    <%= appointments.size() %> Loaded
                                                </span>
                                            </div>
                                            <div class="p-3">
                                                <% if (appointments.isEmpty()) { %>
                                                    <div class="text-center py-5">
                                                        <span style="font-size:4rem;">📭</span>
                                                        <h5 class="mt-3">No Appointments Found</h5>
                                                        <p class="text-muted">You don't have any appointments scheduled
                                                            at the moment.</p>
                                                    </div>
                                                    <% } else { %>
                                                        <div class="table-responsive">
                                                            <table class="table-dark-custom">
                                                                <thead>
                                                                    <tr>
                                                                        <th>#</th>
                                                                        <th>Patient Details</th>
                                                                        <th>Appointment Date</th>
                                                                        <th>Status</th>
                                                                        <th class="text-end">Actions</th>
                                                                    </tr>
                                                                </thead>
                                                                <tbody>
                                                                    <% int sno=1; for (Appointment appt : appointments)
                                                                        { String st=appt.getStatus(); String
                                                                        badgeCls="Approved" .equals(st)
                                                                        ? "badge-approved" : "Rejected" .equals(st)
                                                                        ? "badge-rejected" : "badge-pending" ; %>
                                                                        <tr>
                                                                            <td>
                                                                                <%= sno++ %>
                                                                            </td>
                                                                            <td>
                                                                                <div
                                                                                    class="d-flex align-items-center gap-2">
                                                                                    <div class="avatar-sm">👤</div>
                                                                                    <div>
                                                                                        <div class="font-weight-bold">
                                                                                            <%= appt.getPatientName() %>
                                                                                        </div>
                                                                                        <div class="text-muted small">
                                                                                            Patient ID: #<%=
                                                                                                appt.getUserId() %>
                                                                                        </div>
                                                                                    </div>
                                                                                </div>
                                                                            </td>
                                                                            <td>
                                                                                <div
                                                                                    class="d-flex align-items-center gap-2">
                                                                                    <i
                                                                                        class="bi bi-calendar-event text-teal"></i>
                                                                                    <span>
                                                                                        <%= appt.getAppointmentDate() %>
                                                                                    </span>
                                                                                </div>
                                                                            </td>
                                                                            <td><span class="<%= badgeCls %>">
                                                                                    <%= st %>
                                                                                </span></td>
                                                                            <td class="text-end">
                                                                                <% if ("Pending".equals(st)) { %>
                                                                                    <div
                                                                                        class="d-flex justify-content-end gap-2">
                                                                                        <form action="appointment"
                                                                                            method="post">
                                                                                            <input type="hidden"
                                                                                                name="action"
                                                                                                value="updateStatus">
                                                                                            <input type="hidden"
                                                                                                name="appointmentId"
                                                                                                value="<%= appt.getId() %>">
                                                                                            <input type="hidden"
                                                                                                name="status"
                                                                                                value="Approved">
                                                                                            <button type="submit"
                                                                                                class="btn btn-sm btn-success-soft"
                                                                                                title="Approve">
                                                                                                <i
                                                                                                    class="bi bi-check-lg"></i>
                                                                                                Approve
                                                                                            </button>
                                                                                        </form>
                                                                                        <form action="appointment"
                                                                                            method="post">
                                                                                            <input type="hidden"
                                                                                                name="action"
                                                                                                value="updateStatus">
                                                                                            <input type="hidden"
                                                                                                name="appointmentId"
                                                                                                value="<%= appt.getId() %>">
                                                                                            <input type="hidden"
                                                                                                name="status"
                                                                                                value="Rejected">
                                                                                            <button type="submit"
                                                                                                class="btn btn-sm btn-danger-soft"
                                                                                                title="Reject">
                                                                                                <i
                                                                                                    class="bi bi-x-lg"></i>
                                                                                                Reject
                                                                                            </button>
                                                                                        </form>
                                                                                    </div>
                                                                                    <% } else { %>
                                                                                        <span
                                                                                            class="text-muted small italic">Resolved</span>
                                                                                        <% } %>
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
                                    .badge-custom {
                                        background: rgba(13, 202, 240, 0.1);
                                        color: var(--teal);
                                        border: 1px solid rgba(13, 202, 240, 0.2);
                                        padding: 0.5rem 1.2rem;
                                        border-radius: 50px;
                                        font-weight: 600;
                                        font-size: 0.85rem;
                                    }

                                    .avatar-sm {
                                        width: 36px;
                                        height: 36px;
                                        background: var(--gradient-card);
                                        border-radius: 50%;
                                        display: flex;
                                        align-items: center;
                                        justify-content: center;
                                        font-size: 0.9rem;
                                        border: 1px solid rgba(255, 255, 255, 0.1);
                                    }

                                    .btn-success-soft {
                                        background: rgba(40, 167, 69, 0.15) !important;
                                        color: #28a745 !important;
                                        border: 1px solid rgba(40, 167, 69, 0.3) !important;
                                    }

                                    .btn-success-soft:hover {
                                        background: rgba(40, 167, 69, 0.25) !important;
                                    }

                                    .btn-danger-soft {
                                        background: rgba(220, 53, 69, 0.15) !important;
                                        color: #dc3545 !important;
                                        border: 1px solid rgba(220, 53, 69, 0.3) !important;
                                    }

                                    .btn-danger-soft:hover {
                                        background: rgba(220, 53, 69, 0.25) !important;
                                    }
                                </style>

                    </body>

                    </html>