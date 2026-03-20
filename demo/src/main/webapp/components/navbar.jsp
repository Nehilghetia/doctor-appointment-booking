<%-- navbar.jsp – Reusable navigation bar component --%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<nav class="navbar navbar-expand-lg">
    <div class="container">
        <!-- Brand -->
        <a class="navbar-brand" href="index.jsp">
            <span class="brand-icon">🏥</span> MediCare
        </a>

        <!-- Mobile toggle -->
        <button class="navbar-toggler" type="button"
                data-bs-toggle="collapse" data-bs-target="#navbarMain"
                aria-controls="navbarMain" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <!-- Nav links -->
        <div class="collapse navbar-collapse" id="navbarMain">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                <li class="nav-item">
                    <a class="nav-link" href="index.jsp">🏠 Home</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="doctors.jsp">👨‍⚕️ Doctors</a>
                </li>
                <%-- Show booking options only for logged-in patients --%>
                <% if (session.getAttribute("user") != null && "patient".equals(session.getAttribute("userRole"))) { %>
                <li class="nav-item">
                    <a class="nav-link" href="book_appointment.jsp">📅 Book Appointment</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="view_appointments.jsp">📋 My Appointments</a>
                </li>
                <% } %>
                <%-- Doctor dashboard link --%>
                <% if ("doctor".equals(session.getAttribute("userRole"))) { %>
                <li class="nav-item">
                    <a class="nav-link" href="doctor_dashboard.jsp">🩺 Dashboard</a>
                </li>
                <% } %>
                <%-- Admin dashboard link --%>
                <% if ("admin".equals(session.getAttribute("userRole"))) { %>
                <li class="nav-item">
                    <a class="nav-link" href="admin_dashboard.jsp">⚙️ Admin Panel</a>
                </li>
                <% } %>
            </ul>

            <!-- Auth buttons -->
            <div class="d-flex align-items-center gap-2">
                <% if (session.getAttribute("user") == null) { %>
                    <a href="login.jsp" class="btn btn-outline-light btn-sm px-3"
                       style="border-color:var(--border-color);border-radius:50px;">Sign In</a>
                    <a href="register.jsp" class="btn-nav-cta btn btn-sm">Register</a>
                <% } else { %>
                    <span class="badge" style="background:rgba(13,202,240,0.15);color:var(--teal);border:1px solid rgba(13,202,240,0.3);padding:0.4rem 0.9rem;border-radius:50px;">
                        👤 <%= session.getAttribute("userName") %>
                    </span>
                    <a href="logout" class="btn btn-sm btn-danger-soft">Logout</a>
                <% } %>
            </div>
        </div>
    </div>
</nav>
