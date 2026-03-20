<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="com.hospital.dao.*, com.hospital.model.*, java.util.*" %>

        <% User loggedUser=(User) session.getAttribute("user"); if (loggedUser==null ||
            !"admin".equals(loggedUser.getRole())) { response.sendRedirect("login.jsp"); return; } UserDAO userDAO=new
            UserDAO(); DoctorDAO docDAO=new DoctorDAO(); AppointmentDAO apptDAO=new AppointmentDAO(); List<User> users =
            userDAO.getAllUsers();
            List<Doctor> doctors = docDAO.getAllDoctors();
                List<Appointment> appointments = apptDAO.getAllAppointments();

                    int totalUsers = userDAO.countPatients();
                    int totalDoctors = docDAO.countDoctors();
                    int totalAppts = apptDAO.countAppointments();
                    int pendingAppts = apptDAO.countPendingAppointments();
                    int approvedAppts = apptDAO.countApprovedAppointments();
                    int rejectedAppts = apptDAO.countRejectedAppointments();
                    %>

                    <!DOCTYPE html>
                    <html lang="en">

                    <head>
                        <meta charset="UTF-8">
                        <meta name="viewport" content="width=device-width, initial-scale=1.0">
                        <title>Admin Panel – MediCare</title>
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
                                        <h1><i class="bi bi-gear-wide-connected me-2 text-teal"></i>Admin Dashboard</h1>
                                        <p class="text-teal mb-0" style="opacity: 0.8; font-weight: 500;">System
                                            Overview & Management</p>
                                    </div>
                                    <div class="badge-custom">
                                        <i class="bi bi-person-circle me-1"></i> Admin: <%= loggedUser.getName() %>
                                    </div>
                                </div>
                            </div>

                            <div class="container py-4">

                                <%-- Success/Error Alerts --%>
                                    <% if (request.getParameter("added") !=null) { %>
                                        <div class="alert-custom-success auto-dismiss mb-4">
                                            <i class="bi bi-check-circle me-2"></i>Doctor added successfully!
                                        </div>
                                        <% } %>
                                            <% if (request.getParameter("updated") !=null) { %>
                                                <div class="alert-custom-success auto-dismiss mb-4">
                                                    <i class="bi bi-check-circle me-2"></i>Doctor information updated!
                                                </div>
                                                <% } %>
                                                    <% if (request.getParameter("deleted") !=null) { %>
                                                        <div class="alert-custom-success auto-dismiss mb-4">
                                                            <i class="bi bi-trash me-2"></i>Doctor record deleted
                                                            successfully.
                                                        </div>
                                                        <% } %>
                                                            <% if (request.getParameter("userDeleted") !=null) { %>
                                                                <div class="alert-custom-success auto-dismiss mb-4">
                                                                    <i class="bi bi-person-x me-2"></i>Patient account
                                                                    removed successfully.
                                                                </div>
                                                                <% } %>

                                                                    <!-- DASHBOARD STATS -->
                                                                    <div class="row g-3 mb-5">
                                                                        <div class="col-md-2">
                                                                            <div class="stat-card">
                                                                                <div class="stat-icon"
                                                                                    style="font-size: 1.8rem;">👥</div>
                                                                                <div class="stat-value"
                                                                                    style="font-size: 1.6rem;">
                                                                                    <%= totalUsers %>
                                                                                </div>
                                                                                <div class="stat-text">Patients</div>
                                                                            </div>
                                                                        </div>
                                                                        <div class="col-md-2">
                                                                            <div class="stat-card">
                                                                                <div class="stat-icon"
                                                                                    style="font-size: 1.8rem;">🩺</div>
                                                                                <div class="stat-value"
                                                                                    style="font-size: 1.6rem;">
                                                                                    <%= totalDoctors %>
                                                                                </div>
                                                                                <div class="stat-text">Doctors</div>
                                                                            </div>
                                                                        </div>
                                                                        <div class="col-md-2">
                                                                            <div class="stat-card">
                                                                                <div class="stat-icon"
                                                                                    style="font-size: 1.8rem;">⏳</div>
                                                                                <div class="stat-value text-warning"
                                                                                    style="font-size: 1.6rem;">
                                                                                    <%= pendingAppts %>
                                                                                </div>
                                                                                <div class="stat-text">Pending</div>
                                                                            </div>
                                                                        </div>
                                                                        <div class="col-md-2">
                                                                            <div class="stat-card">
                                                                                <div class="stat-icon"
                                                                                    style="font-size: 1.8rem;">✅</div>
                                                                                <div class="stat-value text-success"
                                                                                    style="font-size: 1.6rem;">
                                                                                    <%= approvedAppts %>
                                                                                </div>
                                                                                <div class="stat-text">Approved</div>
                                                                            </div>
                                                                        </div>
                                                                        <div class="col-md-2">
                                                                            <div class="stat-card">
                                                                                <div class="stat-icon"
                                                                                    style="font-size: 1.8rem;">❌</div>
                                                                                <div class="stat-value text-danger"
                                                                                    style="font-size: 1.6rem;">
                                                                                    <%= rejectedAppts %>
                                                                                </div>
                                                                                <div class="stat-text">Rejected</div>
                                                                            </div>
                                                                        </div>
                                                                        <div class="col-md-2">
                                                                            <div class="stat-card">
                                                                                <div class="stat-icon"
                                                                                    style="font-size: 1.8rem;">📅</div>
                                                                                <div class="stat-value"
                                                                                    style="font-size: 1.6rem;">
                                                                                    <%= totalAppts %>
                                                                                </div>
                                                                                <div class="stat-text">Total Bookings
                                                                                </div>
                                                                            </div>
                                                                        </div>
                                                                    </div>

                                                                    <!-- MAIN NAV PILLS -->
                                                                    <div class="text-center mb-4">
                                                                        <div class="dashboard-nav-pill">
                                                                            <button class="nav-pill-item active"
                                                                                id="btn-doctors"
                                                                                onclick="switchTab('doctors', this)">
                                                                                <i class="bi bi-stethoscope me-1"></i>
                                                                                Doctors
                                                                            </button>
                                                                            <button class="nav-pill-item" id="btn-users"
                                                                                onclick="switchTab('users', this)">
                                                                                <i class="bi bi-people me-1"></i>
                                                                                Patients
                                                                            </button>
                                                                            <button class="nav-pill-item"
                                                                                id="btn-appointments"
                                                                                onclick="switchTab('appointments', this)">
                                                                                <i
                                                                                    class="bi bi-calendar-event me-1"></i>
                                                                                Appointments
                                                                            </button>
                                                                        </div>
                                                                    </div>

                                                                    <!-- DOCTORS SECTION -->
                                                                    <div id="doctors"
                                                                        class="tab-pane-custom animate-up">
                                                                        <div class="glass-card p-0 overflow-hidden">
                                                                            <div
                                                                                class="dashboard-header d-flex justify-content-between align-items-center">
                                                                                <h5 class="mb-0">Manage Doctors</h5>
                                                                                <button
                                                                                    class="btn btn-sm btn-primary-grad px-3"
                                                                                    data-bs-toggle="modal"
                                                                                    data-bs-target="#addDoctorModal"
                                                                                    style="width:auto;">
                                                                                    <i
                                                                                        class="bi bi-person-plus-fill me-1"></i>Add
                                                                                    New Doctor
                                                                                </button>
                                                                            </div>
                                                                            <div class="p-3">
                                                                                <div class="table-responsive">
                                                                                    <table class="table-dark-custom">
                                                                                        <thead>
                                                                                            <tr>
                                                                                                <th>ID</th>
                                                                                                <th>Name</th>
                                                                                                <th>Email</th>
                                                                                                <th>Specialization</th>
                                                                                                <th>Consultation Fee
                                                                                                </th>
                                                                                                <th>Password</th>
                                                                                                <th>Action</th>
                                                                                            </tr>
                                                                                        </thead>
                                                                                        <tbody>
                                                                                            <% for (Doctor d : doctors)
                                                                                                { %>
                                                                                                <tr>
                                                                                                    <td>#<%= d.getId()
                                                                                                            %>
                                                                                                    </td>
                                                                                                    <td><strong>
                                                                                                            <%= d.getName()
                                                                                                                %>
                                                                                                        </strong>
                                                                                                    </td>
                                                                                                    <td><span
                                                                                                            style="color:var(--teal);opacity:0.9;">
                                                                                                            <%= d.getEmail()
                                                                                                                %>
                                                                                                        </span></td>
                                                                                                    <td><span
                                                                                                            class="spec-badge">
                                                                                                            <%= d.getSpecialization()
                                                                                                                %>
                                                                                                        </span></td>
                                                                                                    <td
                                                                                                        class="text-primary font-weight-bold">
                                                                                                        ₹<%= String.format("%.0f",
                                                                                                            d.getFees())
                                                                                                            %>
                                                                                                    </td>
                                                                                                    <td><code
                                                                                                            class="text-teal"><%= d.getPassword() != null ? d.getPassword() : "****" %></code>
                                                                                                    </td>
                                                                                                    <td
                                                                                                        class="d-flex gap-2">
                                                                                                        <button
                                                                                                            class="btn btn-sm btn-success-soft edit-btn"
                                                                                                            data-id="<%= d.getId() %>"
                                                                                                            data-name="<%= d.getName() %>"
                                                                                                            data-email="<%= d.getEmail() %>"
                                                                                                            data-spec="<%= d.getSpecialization() %>"
                                                                                                            data-fees="<%= d.getFees() %>"
                                                                                                            data-password="<%= d.getPassword() %>">
                                                                                                            <i
                                                                                                                class="bi bi-pencil-square"></i>
                                                                                                            Edit
                                                                                                        </button>
                                                                                                        <form
                                                                                                            action="doctor"
                                                                                                            method="post"
                                                                                                            onsubmit="return confirm('Delete this doctor record?')">
                                                                                                            <input
                                                                                                                type="hidden"
                                                                                                                name="action"
                                                                                                                value="delete">
                                                                                                            <input
                                                                                                                type="hidden"
                                                                                                                name="id"
                                                                                                                value="<%= d.getId() %>">
                                                                                                            <button
                                                                                                                type="submit"
                                                                                                                class="btn btn-sm btn-danger-soft">
                                                                                                                <i
                                                                                                                    class="bi bi-trash"></i>
                                                                                                            </button>
                                                                                                        </form>
                                                                                                    </td>
                                                                                                </tr>
                                                                                                <% } %>
                                                                                        </tbody>
                                                                                    </table>
                                                                                </div>
                                                                            </div>
                                                                        </div>
                                                                    </div>

                                                                    <!-- USERS SECTION -->
                                                                    <div id="users"
                                                                        class="tab-pane-custom d-none animate-up">
                                                                        <div class="glass-card p-0 overflow-hidden">
                                                                            <div class="dashboard-header">
                                                                                <h5 class="mb-0">Patient Directory</h5>
                                                                            </div>
                                                                            <div class="p-3">
                                                                                <div class="table-responsive">
                                                                                    <table class="table-dark-custom">
                                                                                        <thead>
                                                                                            <tr>
                                                                                                <th>ID</th>
                                                                                                <th>Name</th>
                                                                                                <th>Email Address</th>
                                                                                                <th class="text-end">
                                                                                                    Action</th>
                                                                                            </tr>
                                                                                        </thead>
                                                                                        <tbody>
                                                                                            <% for (User u : users) { %>
                                                                                                <tr>
                                                                                                    <td>#<%= u.getId()
                                                                                                            %>
                                                                                                    </td>
                                                                                                    <td>
                                                                                                        <div
                                                                                                            class="d-flex align-items-center gap-2">
                                                                                                            <div
                                                                                                                class="avatar-sm">
                                                                                                                👤</div>
                                                                                                            <strong>
                                                                                                                <%= u.getName()
                                                                                                                    %>
                                                                                                            </strong>
                                                                                                        </div>
                                                                                                    </td>
                                                                                                    <td
                                                                                                        style="color: var(--teal); opacity: 0.9;">
                                                                                                        <%= u.getEmail()
                                                                                                            %>
                                                                                                    </td>
                                                                                                    <td
                                                                                                        class="text-end">
                                                                                                        <form
                                                                                                            action="user"
                                                                                                            method="post"
                                                                                                            onsubmit="return confirm('Remove this patient account?')">
                                                                                                            <input
                                                                                                                type="hidden"
                                                                                                                name="action"
                                                                                                                value="delete">
                                                                                                            <input
                                                                                                                type="hidden"
                                                                                                                name="id"
                                                                                                                value="<%= u.getId() %>">
                                                                                                            <button
                                                                                                                type="submit"
                                                                                                                class="btn btn-sm btn-danger-soft">
                                                                                                                <i
                                                                                                                    class="bi bi-person-x me-1"></i>Remove
                                                                                                            </button>
                                                                                                        </form>
                                                                                                    </td>
                                                                                                </tr>
                                                                                                <% } %>
                                                                                        </tbody>
                                                                                    </table>
                                                                                </div>
                                                                            </div>
                                                                        </div>
                                                                    </div>

                                                                    <!-- APPOINTMENTS SECTION -->
                                                                    <div id="appointments"
                                                                        class="tab-pane-custom d-none animate-up">
                                                                        <div class="glass-card p-0 overflow-hidden">
                                                                            <div class="dashboard-header">
                                                                                <h5 class="mb-0">Recent Appointments
                                                                                </h5>
                                                                            </div>
                                                                            <div class="p-3">
                                                                                <div class="table-responsive">
                                                                                    <table class="table-dark-custom">
                                                                                        <thead>
                                                                                            <tr>
                                                                                                <th>ID</th>
                                                                                                <th>Patient</th>
                                                                                                <th>Doctor</th>
                                                                                                <th>Date</th>
                                                                                                <th>Status</th>
                                                                                            </tr>
                                                                                        </thead>
                                                                                        <tbody>
                                                                                            <% for (Appointment a :
                                                                                                appointments) { String
                                                                                                st=a.getStatus(); String
                                                                                                badgeCls="Approved"
                                                                                                .equals(st)
                                                                                                ? "badge-approved"
                                                                                                : "Rejected" .equals(st)
                                                                                                ? "badge-rejected"
                                                                                                : "badge-pending" ; %>
                                                                                                <tr>
                                                                                                    <td>#<%= a.getId()
                                                                                                            %>
                                                                                                    </td>
                                                                                                    <td>
                                                                                                        <%= a.getPatientName()
                                                                                                            %>
                                                                                                    </td>
                                                                                                    <td>
                                                                                                        <%= a.getDoctorName()
                                                                                                            %>
                                                                                                    </td>
                                                                                                    <td><i
                                                                                                            class="bi bi-calendar3 me-1 text-teal"></i>
                                                                                                        <%= a.getAppointmentDate()
                                                                                                            %>
                                                                                                    </td>
                                                                                                    <td><span
                                                                                                            class="<%= badgeCls %>">
                                                                                                            <%= st %>
                                                                                                        </span></td>
                                                                                                </tr>
                                                                                                <% } %>
                                                                                        </tbody>
                                                                                    </table>
                                                                                </div>
                                                                            </div>
                                                                        </div>
                                                                    </div>

                                                                    <!-- ADD DOCTOR MODAL -->
                                                                    <div class="modal fade" id="addDoctorModal">
                                                                        <div class="modal-dialog modal-dialog-centered">
                                                                            <div class="modal-content glass-card border-0"
                                                                                style="background: var(--dark-secondary)!important;">
                                                                                <form action="doctor" method="post">
                                                                                    <input type="hidden" name="action"
                                                                                        value="add">
                                                                                    <div
                                                                                        class="modal-header border-0 pb-0">
                                                                                        <h5
                                                                                            class="modal-title font-weight-bold">
                                                                                            <i
                                                                                                class="bi bi-person-plus-fill me-2 text-teal"></i>Register
                                                                                            New Doctor
                                                                                        </h5>
                                                                                        <button type="button"
                                                                                            class="btn-close btn-close-white"
                                                                                            data-bs-dismiss="modal"></button>
                                                                                    </div>
                                                                                    <div class="modal-body p-4">
                                                                                        <div class="mb-3">
                                                                                            <label
                                                                                                class="form-label">Full
                                                                                                Name</label>
                                                                                            <input type="text"
                                                                                                name="name"
                                                                                                class="form-control"
                                                                                                placeholder="e.g. Dr. John Doe"
                                                                                                required>
                                                                                        </div>
                                                                                        <div class="mb-3">
                                                                                            <label
                                                                                                class="form-label">Email
                                                                                                Address</label>
                                                                                            <input type="email"
                                                                                                name="email"
                                                                                                class="form-control"
                                                                                                placeholder="dr.doe@medicare.com"
                                                                                                required>
                                                                                        </div>
                                                                                        <div class="mb-3">
                                                                                            <label
                                                                                                class="form-label">Specialization</label>
                                                                                            <select
                                                                                                name="specialization"
                                                                                                class="form-select"
                                                                                                required>
                                                                                                <option value="">Select
                                                                                                    Specialty...
                                                                                                </option>
                                                                                                <option
                                                                                                    value="Cardiologist">
                                                                                                    Cardiologist
                                                                                                </option>
                                                                                                <option
                                                                                                    value="Dermatologist">
                                                                                                    Dermatologist
                                                                                                </option>
                                                                                                <option
                                                                                                    value="Neurologist">
                                                                                                    Neurologist</option>
                                                                                                <option
                                                                                                    value="Orthopedic">
                                                                                                    Orthopedic</option>
                                                                                                <option
                                                                                                    value="Pediatrician">
                                                                                                    Pediatrician
                                                                                                </option>
                                                                                                <option
                                                                                                    value="Gynecologist">
                                                                                                    Gynecologist
                                                                                                </option>
                                                                                                <option
                                                                                                    value="Ophthalmologist">
                                                                                                    Ophthalmologist
                                                                                                </option>
                                                                                                <option
                                                                                                    value="ENT Specialist">
                                                                                                    ENT Specialist
                                                                                                </option>
                                                                                                <option
                                                                                                    value="General Physician">
                                                                                                    General Physician
                                                                                                </option>
                                                                                                <option
                                                                                                    value="Psychiatrist">
                                                                                                    Psychiatrist
                                                                                                </option>
                                                                                            </select>
                                                                                        </div>
                                                                                        <div class="mb-3">
                                                                                            <label
                                                                                                class="form-label">Consultation
                                                                                                Fees (₹)</label>
                                                                                            <input type="number"
                                                                                                name="fees"
                                                                                                class="form-control"
                                                                                                placeholder="500"
                                                                                                required>
                                                                                        </div>
                                                                                        <div class="mb-3">
                                                                                            <label
                                                                                                class="form-label">Password</label>
                                                                                            <input type="text"
                                                                                                name="password"
                                                                                                class="form-control"
                                                                                                placeholder="Strong password"
                                                                                                required>
                                                                                        </div>
                                                                                    </div>
                                                                                    <div
                                                                                        class="modal-footer border-0 pt-0">
                                                                                        <button type="button"
                                                                                            class="btn btn-secondary-soft"
                                                                                            data-bs-dismiss="modal">Close</button>
                                                                                        <button type="submit"
                                                                                            class="btn btn-primary-grad"
                                                                                            style="width: auto; padding: 0.6rem 2rem;">Add
                                                                                            Doctor</button>
                                                                                    </div>
                                                                                </form>
                                                                            </div>
                                                                        </div>
                                                                    </div>

                                                                    <!-- EDIT MODAL (RE-DESIGNED) -->
                                                                    <div class="modal fade" id="editDoctorModal">
                                                                        <div class="modal-dialog modal-dialog-centered">
                                                                            <div class="modal-content glass-card border-0"
                                                                                style="background: var(--dark-secondary)!important;">
                                                                                <form action="doctor" method="post">
                                                                                    <input type="hidden" name="action"
                                                                                        value="update">
                                                                                    <input type="hidden" name="id"
                                                                                        id="editId">

                                                                                    <div
                                                                                        class="modal-header border-0 pb-0">
                                                                                        <h5
                                                                                            class="modal-title font-weight-bold">
                                                                                            <i
                                                                                                class="bi bi-pencil-square me-2 text-teal"></i>Edit
                                                                                            Doctor
                                                                                            Profile
                                                                                        </h5>
                                                                                        <button type="button"
                                                                                            class="btn-close btn-close-white"
                                                                                            data-bs-dismiss="modal"></button>
                                                                                    </div>

                                                                                    <div class="modal-body p-4">
                                                                                        <div class="mb-3">
                                                                                            <label
                                                                                                class="form-label">Full
                                                                                                Name</label>
                                                                                            <input type="text"
                                                                                                id="editName"
                                                                                                name="name"
                                                                                                class="form-control"
                                                                                                required>
                                                                                        </div>
                                                                                        <div class="mb-3">
                                                                                            <label
                                                                                                class="form-label">Email
                                                                                                Address</label>
                                                                                            <input type="email"
                                                                                                id="editEmail"
                                                                                                name="email"
                                                                                                class="form-control"
                                                                                                required>
                                                                                        </div>
                                                                                        <div class="mb-3">
                                                                                            <label
                                                                                                class="form-label">Specialization</label>
                                                                                            <input type="text"
                                                                                                id="editSpec"
                                                                                                name="specialization"
                                                                                                class="form-control"
                                                                                                required>
                                                                                        </div>
                                                                                        <div class="mb-3">
                                                                                            <label
                                                                                                class="form-label">Consultation
                                                                                                Fees (₹)</label>
                                                                                            <input type="number"
                                                                                                id="editFees"
                                                                                                name="fees"
                                                                                                class="form-control"
                                                                                                required>
                                                                                        </div>
                                                                                        <div class="mb-3">
                                                                                            <label
                                                                                                class="form-label">Password</label>
                                                                                            <input type="text"
                                                                                                id="editPassword"
                                                                                                name="password"
                                                                                                class="form-control"
                                                                                                required>
                                                                                        </div>
                                                                                    </div>

                                                                                    <div
                                                                                        class="modal-footer border-0 pt-0">
                                                                                        <button type="button"
                                                                                            class="btn btn-secondary-soft"
                                                                                            data-bs-dismiss="modal">Cancel</button>
                                                                                        <button type="submit"
                                                                                            class="btn btn-primary-grad"
                                                                                            style="width: auto; padding: 0.6rem 2rem;">Save
                                                                                            Changes</button>
                                                                                    </div>
                                                                                </form>
                                                                            </div>
                                                                        </div>
                                                                    </div>

                                                                    <%@ include file="components/footer.jsp" %>

                                                                        <script
                                                                            src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

                                                                        <script>
                                                                            function switchTab(tabId, el) {
                                                                                // Toggle tabs
                                                                                document.querySelectorAll(".tab-pane-custom").forEach(t => t.classList.add("d-none"));
                                                                                document.getElementById(tabId).classList.remove("d-none");

                                                                                // Toggle button active state
                                                                                document.querySelectorAll(".nav-pill-item").forEach(b => b.classList.remove("active"));
                                                                                el.classList.add("active");
                                                                            }

                                                                            function populateEditModal(id, name, email, spec, fees, password) {
                                                                                document.getElementById("editId").value = id;
                                                                                document.getElementById("editName").value = name;
                                                                                document.getElementById("editEmail").value = email;
                                                                                document.getElementById("editSpec").value = spec;
                                                                                document.getElementById("editFees").value = fees;
                                                                                document.getElementById("editPassword").value = password || "";
                                                                            }

                                                                            document.querySelectorAll(".edit-btn").forEach(btn => {
                                                                                btn.addEventListener("click", function () {
                                                                                    populateEditModal(
                                                                                        this.dataset.id,
                                                                                        this.dataset.name,
                                                                                        this.dataset.email,
                                                                                        this.dataset.spec,
                                                                                        this.dataset.fees,
                                                                                        this.dataset.password
                                                                                    );

                                                                                    new bootstrap.Modal(document.getElementById("editDoctorModal")).show();
                                                                                });
                                                                            });
                                                                        </script>

                                                                        <style>
                                                                            .badge-custom {
                                                                                background: rgba(13, 202, 240, 0.15);
                                                                                color: var(--teal);
                                                                                border: 1px solid rgba(13, 202, 240, 0.3);
                                                                                padding: 0.5rem 1.2rem;
                                                                                border-radius: 50px;
                                                                                font-weight: 600;
                                                                                font-size: 0.9rem;
                                                                            }

                                                                            .avatar-sm {
                                                                                width: 32px;
                                                                                height: 32px;
                                                                                background: var(--gradient-card);
                                                                                border-radius: 50%;
                                                                                display: flex;
                                                                                align-items: center;
                                                                                justify-content: center;
                                                                                font-size: 0.8rem;
                                                                            }

                                                                            .tab-pane-custom {
                                                                                min-height: 400px;
                                                                            }

                                                                            .btn-secondary-soft {
                                                                                background: rgba(255, 255, 255, 0.05);
                                                                                border: 1px solid var(--border-color);
                                                                                color: var(--text-muted);
                                                                                border-radius: var(--radius-sm);
                                                                                padding: 0.6rem 1.5rem;
                                                                            }

                                                                            .btn-secondary-soft:hover {
                                                                                background: rgba(255, 255, 255, 0.1);
                                                                                color: #fff;
                                                                            }
                                                                        </style>

                    </body>

                    </html>