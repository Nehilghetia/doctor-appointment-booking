<%-- book_appointment.jsp – Book appointment form (patient only) --%>
    <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
        <%@ page import="com.hospital.dao.DoctorDAO, com.hospital.model.Doctor, com.hospital.model.User, java.util.List"
            %>
            <% User loggedUser=(User) session.getAttribute("user"); if (loggedUser==null ||
                !"patient".equals(loggedUser.getRole())) { response.sendRedirect("login.jsp"); return; } DoctorDAO
                doctorDAO=new DoctorDAO(); List<Doctor> doctors = doctorDAO.getAllDoctors();
                String preSelectedDoctorId = request.getParameter("doctorId");
                %>


                <!DOCTYPE html>
                <html lang="en">

                <head>
                    <meta charset="UTF-8">
                    <meta name="viewport" content="width=device-width, initial-scale=1.0">
                    <title>Book Appointment – MediCare</title>
                    <link rel="stylesheet"
                        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
                    <link rel="stylesheet"
                        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
                    <link rel="stylesheet" href="css/style.css">
                </head>

                <body>

                    <%@ include file="components/navbar.jsp" %>

                        <div class="page-header">
                            <div class="container">
                                <h1><i class="bi bi-calendar2-plus me-2" style="color:var(--teal);"></i>Book an
                                    Appointment</h1>
                                <p style="color:var(--text-muted);margin:0;">Choose your doctor and preferred date</p>
                            </div>
                        </div>

                        <div class="container py-4">
                            <div class="row justify-content-center">
                                <div class="col-lg-7">
                                    <div class="glass-card p-4">

                                        <!-- Error message -->
                                        <% if (request.getAttribute("error") !=null) { %>
                                            <div class="alert-custom-danger auto-dismiss mb-4">
                                                <i class="bi bi-exclamation-circle me-2"></i>
                                                <%= request.getAttribute("error") %>
                                            </div>
                                            <% } %>

                                                <h4 style="font-weight:700;margin-bottom:1.5rem;">
                                                    <i class="bi bi-stethoscope me-2"
                                                        style="color:var(--teal);"></i>Appointment Details
                                                </h4>

                                                <form id="bookingForm" action="appointment" method="post" novalidate>
                                                    <input type="hidden" name="action" value="book">

                                                    <!-- Doctor selection -->
                                                    <div class="mb-4">
                                                        <label for="doctorId" class="form-label">Select Doctor <span
                                                                style="color:var(--danger);">*</span></label>
                                                        <select class="form-select" id="doctorId" name="doctorId"
                                                            required onchange="updateDoctorInfo(this)">
                                                            <option value="" disabled selected>— Choose a specialist —
                                                            </option>
                                                            <% for (Doctor doc : doctors) { boolean
                                                                isSelected=preSelectedDoctorId !=null &&
                                                                preSelectedDoctorId.equals(String.valueOf(doc.getId()));
                                                                %>
                                                                <option value="<%= doc.getId() %>"
                                                                    data-fee="<%= doc.getFees() %>"
                                                                    data-spec="<%= doc.getSpecialization() %>"
                                                                    <%=isSelected ? "selected" : "" %>>
                                                                    Dr. <%= doc.getName() %> – <%=
                                                                            doc.getSpecialization() %>
                                                                </option>
                                                                <% } %>
                                                        </select>
                                                    </div>

                                                    <!-- Dynamic doctor info panel -->
                                                    <div class="mb-4 p-3"
                                                        style="background:rgba(13,202,240,0.06);border:1px solid rgba(13,202,240,0.2);border-radius:10px;">
                                                        <div class="row">
                                                            <div class="col-6">
                                                                <div style="color:var(--text-muted);font-size:0.82rem;">
                                                                    Specialization</div>
                                                                <div id="doctorSpecDisplay"
                                                                    style="font-weight:600;color:var(--teal);">
                                                                    — Select a doctor —
                                                                </div>
                                                            </div>
                                                            <div class="col-6 text-end">
                                                                <div style="color:var(--text-muted);font-size:0.82rem;">
                                                                    Consultation Fee</div>
                                                                <div id="doctorFeeDisplay"
                                                                    style="font-weight:700;font-size:1.3rem;color:var(--primary);">
                                                                    —
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>

                                                    <!-- Date picker -->
                                                    <div class="mb-4">
                                                        <label for="appointmentDate" class="form-label">Appointment Date
                                                            <span style="color:var(--danger);">*</span></label>
                                                        <div class="input-icon-wrap">
                                                            <i class="bi bi-calendar3 input-icon"></i>
                                                            <input type="date" class="form-control" id="appointmentDate"
                                                                name="appointmentDate" required>
                                                        </div>
                                                        <small style="color:var(--text-muted);">Only future dates are
                                                            allowed</small>
                                                    </div>

                                                    <!-- Patient info (read-only) -->
                                                    <div class="mb-4">
                                                        <label class="form-label">Booked For</label>
                                                        <div class="form-control"
                                                            style="pointer-events:none;opacity:0.75;">
                                                            <i class="bi bi-person-fill me-2"
                                                                style="color:var(--teal);"></i>
                                                            <%= loggedUser.getName() %> &nbsp;|&nbsp; <%=
                                                                    loggedUser.getEmail() %>
                                                        </div>
                                                    </div>

                                                    <button type="submit" class="btn-primary-grad btn" id="bookBtn">
                                                        <i class="bi bi-calendar2-check me-2"></i>Confirm Booking
                                                    </button>
                                                </form>
                                    </div>

                                    <!-- Info note -->
                                    <div class="mt-3 p-3"
                                        style="background:rgba(255,255,255,0.04);border-radius:10px;border:1px solid var(--border-color);">
                                        <p style="color:var(--text-muted);font-size:0.85rem;margin:0;">
                                            <i class="bi bi-info-circle me-1" style="color:var(--teal);"></i>
                                            Your appointment will be marked as <strong>Pending</strong> until the doctor
                                            approves it.
                                            You can track the status in <a href="view_appointments.jsp">My
                                                Appointments</a>.
                                        </p>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <%@ include file="components/footer.jsp" %>

                            <script
                                src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
                            <script src="js/main.js"></script>
                            <script>
                                // Auto-trigger info update if a doctor is pre-selected
                                document.addEventListener('DOMContentLoaded', function () {
                                    const sel = document.getElementById('doctorId');
                                    if (sel && sel.value) updateDoctorInfo(sel);
                                });
                            </script>
                </body>

                </html>