<%-- doctors.jsp – Browse all available doctors with cards --%>
    <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
        <%@ page import="com.hospital.dao.DoctorDAO, com.hospital.model.Doctor, java.util.List" %>
            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Find Doctors – MediCare</title>
                <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
                <link rel="stylesheet"
                    href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
                <link rel="stylesheet" href="css/style.css">
            </head>

            <body>

                <%@ include file="components/navbar.jsp" %>

                    <!-- Page Header -->
                    <div class="page-header">
                        <div class="container">
                            <h1><i class="bi bi-people-fill me-2" style="color:var(--teal);"></i>Our Expert Doctors</h1>
                            <p style="color:var(--text-muted);margin:0;">Find the right specialist for your healthcare
                                needs</p>
                        </div>
                    </div>

                    <% DoctorDAO doctorDAO=new DoctorDAO(); List<Doctor> doctors = doctorDAO.getAllDoctors();

                        // Specialization icon map
                        java.util.Map<String, String> specIcons = new java.util.HashMap<>();
                                specIcons.put("Cardiologist", "❤️");
                                specIcons.put("Dermatologist", "🩹");
                                specIcons.put("Neurologist", "🧠");
                                specIcons.put("Orthopedic", "🦴");
                                specIcons.put("Pediatrician", "👶");
                                specIcons.put("Gynecologist", "🌸");
                                specIcons.put("Ophthalmologist", "👁️");
                                specIcons.put("ENT Specialist", "👂");
                                specIcons.put("General Physician", "🩺");
                                specIcons.put("Psychiatrist", "🧬");
                                %>

                                <div class="container py-4">
                                    <!-- Search/Filter Bar -->
                                    <div class="glass-card p-3 mb-4 d-flex align-items-center gap-3 flex-wrap">
                                        <i class="bi bi-search" style="color:var(--teal);font-size:1.1rem;"></i>
                                        <input type="text" id="doctorSearch" class="form-control"
                                            style="max-width:300px;" placeholder="Search doctor by name or specialty…"
                                            oninput="filterDoctors(this.value)">
                                        <span style="color:var(--text-muted);font-size:0.9rem;">
                                            Showing <strong style="color:var(--teal);" id="countDisplay">
                                                <%= doctors.size() %>
                                            </strong> available specialists
                                        </span>
                                    </div>

                                    <!-- Doctor Table Section -->
                                    <div class="glass-card p-0 overflow-hidden animate-up">
                                        <div class="table-responsive">
                                            <table class="table-dark-custom mb-0">
                                                <thead>
                                                    <tr>
                                                        <th>Doctor Name</th>
                                                        <th>Specialization</th>
                                                        <th>Consultation Fee</th>
                                                        <th class="text-end">Action</th>
                                                    </tr>
                                                </thead>
                                                <tbody id="doctorTableBody">
                                                    <% if (doctors.isEmpty()) { %>
                                                        <tr>
                                                            <td colspan="4" class="text-center py-5">
                                                                <span style="font-size:3rem;">🏥</span>
                                                                <p class="text-muted mt-2">No doctors available at the
                                                                    moment.</p>
                                                            </td>
                                                        </tr>
                                                        <% } else { for (Doctor doc : doctors) { String
                                                            icon=specIcons.getOrDefault(doc.getSpecialization(), "👨‍⚕️"
                                                            ); %>
                                                            <tr class="doctor-row"
                                                                data-name="<%= doc.getName().toLowerCase() %>"
                                                                data-spec="<%= doc.getSpecialization().toLowerCase() %>">
                                                                <td>
                                                                    <div class="d-flex align-items-center gap-3">
                                                                        <div class="avatar-sm"
                                                                            style="width:40px;height:40px;background:var(--gradient-card);border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:1.2rem;border:1px solid var(--border-color);">
                                                                            <%= icon %>
                                                                        </div>
                                                                        <div class="font-weight-bold">
                                                                            <%= doc.getName() %>
                                                                        </div>
                                                                    </div>
                                                                </td>
                                                                <td>
                                                                    <span class="spec-badge">
                                                                        <%= doc.getSpecialization() %>
                                                                    </span>
                                                                </td>
                                                                <td>
                                                                    <span class="text-primary font-weight-bold"
                                                                        style="font-size:1.1rem;">₹<%=
                                                                            String.format("%.0f", doc.getFees()) %>
                                                                    </span>
                                                                </td>
                                                                <td class="text-end">
                                                                    <% if
                                                                        ("admin".equals(session.getAttribute("userRole")))
                                                                        { %>
                                                                        <button
                                                                            class="btn btn-sm btn-success-soft edit-btn px-4"
                                                                            data-id="<%= doc.getId() %>"
                                                                            data-name="<%= doc.getName() %>"
                                                                            data-spec="<%= doc.getSpecialization() %>"
                                                                            data-fees="<%= doc.getFees() %>">
                                                                            <i class="bi bi-pencil-square me-1"></i>Edit
                                                                        </button>
                                                                        <% } else if (session.getAttribute("user")
                                                                            !=null && "patient"
                                                                            .equals(session.getAttribute("userRole"))) {
                                                                            %>
                                                                            <a href="book_appointment.jsp?doctorId=<%= doc.getId() %>"
                                                                                class="btn btn-sm btn-primary-grad px-4"
                                                                                style="width:auto;">
                                                                                <i
                                                                                    class="bi bi-calendar2-plus me-1"></i>Book
                                                                                Now
                                                                            </a>
                                                                            <% } else if
                                                                                (session.getAttribute("user")==null) {
                                                                                %>
                                                                                <a href="login.jsp"
                                                                                    class="btn btn-sm btn-outline-teal px-4">
                                                                                    <i
                                                                                        class="bi bi-person-lock me-1"></i>Sign
                                                                                    In to Book
                                                                                </a>
                                                                                <% } %>
                                                                </td>
                                                            </tr>
                                                            <% } } %>
                                                </tbody>
                                            </table>
                                        </div>
                                    </div>
                                </div>

                                <!-- EDIT MODAL -->
                                <div class="modal fade" id="editDoctorModal">
                                    <div class="modal-dialog modal-dialog-centered">
                                        <div class="modal-content glass-card border-0"
                                            style="background: var(--dark-secondary)!important;">
                                            <form action="doctor" method="post">
                                                <input type="hidden" name="action" value="update">
                                                <input type="hidden" name="id" id="editId">

                                                <div class="modal-header border-0 pb-0">
                                                    <h5 class="modal-title font-weight-bold">
                                                        <i class="bi bi-pencil-square me-2 text-teal"></i>Edit Doctor
                                                        Profile
                                                    </h5>
                                                    <button type="button" class="btn-close btn-close-white"
                                                        data-bs-dismiss="modal"></button>
                                                </div>

                                                <div class="modal-body p-4">
                                                    <div class="mb-3">
                                                        <label class="form-label">Full Name</label>
                                                        <input type="text" id="editName" name="name"
                                                            class="form-control" required>
                                                    </div>
                                                    <div class="mb-3">
                                                        <label class="form-label">Specialization</label>
                                                        <input type="text" id="editSpec" name="specialization"
                                                            class="form-control" required>
                                                    </div>
                                                    <div class="mb-3">
                                                        <label class="form-label">Consultation Fees (₹)</label>
                                                        <input type="number" id="editFees" name="fees"
                                                            class="form-control" required>
                                                    </div>
                                                </div>

                                                <div class="modal-footer border-0 pt-0">
                                                    <button type="button" class="btn btn-secondary-soft"
                                                        data-bs-dismiss="modal">Cancel</button>
                                                    <button type="submit" class="btn btn-primary-grad"
                                                        style="width: auto; padding: 0.6rem 2rem;">Save Changes</button>
                                                </div>
                                            </form>
                                        </div>
                                    </div>
                                </div>

                                <%@ include file="components/footer.jsp" %>

                                    <script
                                        src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
                                    <script src="js/main.js"></script>
                                    <script>
                                        function filterDoctors(query) {
                                            const rows = document.querySelectorAll('.doctor-row');
                                            const q = query.toLowerCase();
                                            let visible = 0;
                                            rows.forEach(row => {
                                                const match = row.dataset.name.includes(q) || row.dataset.spec.includes(q);
                                                row.style.display = match ? '' : 'none';
                                                if (match) visible++;
                                            });
                                            document.getElementById('countDisplay').textContent = visible;
                                        }

                                        // Edit logic
                                        document.querySelectorAll(".edit-btn").forEach(btn => {
                                            btn.addEventListener("click", function () {
                                                document.getElementById("editId").value = this.dataset.id;
                                                document.getElementById("editName").value = this.dataset.name;
                                                document.getElementById("editSpec").value = this.dataset.spec;
                                                document.getElementById("editFees").value = this.dataset.fees;

                                                new bootstrap.Modal(document.getElementById("editDoctorModal")).show();
                                            });
                                        });
                                    </script>
            </body>

            </html>