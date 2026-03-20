<%-- index.jsp – Home Page with Hero Section --%>
    <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>MediCare – Your Health, Our Priority</title>
            <meta name="description"
                content="MediCare online doctor appointment booking system. Book appointments with trusted doctors easily and securely.">
            <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
            <link rel="stylesheet"
                href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
            <link rel="stylesheet" href="css/style.css">
        </head>

        <body>

            <%@ include file="components/navbar.jsp" %>

                <!-- ══ Hero Section ══════════════════════════════════════════════ -->
                <section class="hero-section">
                    <div class="hero-overlay"></div>
                    <div class="container position-relative" style="z-index: 2;">
                        <div class="row align-items-center gy-5">
                            <div class="col-lg-7 animate-up">
                                <div class="hero-badge animate-up delay-1">
                                    <i class="bi bi-patch-check-fill me-2"></i>
                                    Future of Digital Healthcare
                                </div>
                                <h1 class="hero-title animate-up delay-1">
                                    Modern Care,<br>
                                    <span class="gradient-text">Personalized for You</span>
                                </h1>
                                <p class="hero-desc animate-up delay-2">
                                    Skip the waiting room. Connect with world-class medical specialists from the comfort
                                    of your home. 100% Secure, Private & Instant.
                                </p>
                                <div class="d-flex gap-3 flex-wrap animate-up delay-3">
                                    <% if (session.getAttribute("user")==null) { %>
                                        <a href="register.jsp" class="btn-primary-grad btn"
                                            style="width:auto; padding: 1rem 2.5rem;">
                                            <i class="bi bi-calendar-heart me-2"></i>Get Started Now
                                        </a>
                                        <a href="doctors.jsp" class="btn btn-outline-teal" style="padding: 1rem 2rem;">
                                            <i class="bi bi-search me-2"></i>Find a Specialist
                                        </a>
                                        <% } else { String role=(String) session.getAttribute("userRole"); String
                                            target="patient" .equals(role) ? "book_appointment.jsp" : "doctor"
                                            .equals(role) ? "doctor_dashboard.jsp" : "admin_dashboard.jsp" ; %>
                                            <a href="<%= target %>" class="btn-primary-grad btn"
                                                style="width:auto; padding: 1rem 2.5rem;">
                                                <i class="bi bi-speedometer2 me-2"></i>Go to Dashboard
                                            </a>
                                            <% } %>
                                </div>

                                <!-- Stats -->
                                <div class="hero-stats mt-5 animate-up delay-3">
                                    <div class="hero-stat">
                                        <div class="stat-number">50+</div>
                                        <div class="stat-label">Experts</div>
                                    </div>
                                    <div class="hero-divider"></div>
                                    <div class="hero-stat">
                                        <div class="stat-number">10k+</div>
                                        <div class="stat-label">Consultations</div>
                                    </div>
                                    <div class="hero-divider"></div>
                                    <div class="hero-stat">
                                        <div class="stat-number">4.9/5</div>
                                        <div class="stat-label">Patient Rating</div>
                                    </div>
                                </div>
                            </div>

                            <div class="col-lg-5 animate-up delay-2">
                                <div class="hero-glass-card">
                                    <div class="pulse-icon mb-3">🏥</div>
                                    <h3 class="font-weight-bold mb-3">Quick Check-up?</h3>
                                    <p class="text-muted mb-4 small">Our AI-driven system matches you with the best
                                        available doctor in under 60 seconds.</p>

                                    <div class="mini-features">
                                        <div class="m-feat">
                                            <div class="m-feat-icon"><i class="bi bi-clock"></i></div>
                                            <span>24/7 Availability</span>
                                        </div>
                                        <div class="m-feat">
                                            <div class="m-feat-icon"><i class="bi bi-wallet2"></i></div>
                                            <span>Affordable Pricing</span>
                                        </div>
                                        <div class="m-feat">
                                            <div class="m-feat-icon"><i class="bi bi-shield-lock"></i></div>
                                            <span>End-to-End Encryption</span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- Floating Elements -->
                    <div class="floating-circle circle-1"></div>
                    <div class="floating-circle circle-2"></div>
                </section>


                <!-- ══ Features Section ══════════════════════════════════════════ -->
                <section class="features-section">
                    <div class="container">
                        <h2 class="section-title centered text-center mb-5">Why Choose MediCare?</h2>
                        <div class="row g-4">
                            <div class="col-md-4 animate-up delay-1">
                                <div class="feature-card text-center">
                                    <div class="feature-icon mx-auto">🩺</div>
                                    <h5 style="font-weight:700;margin-bottom:0.5rem;">Trusted Doctors Available</h5>
                                    <p style="color:var(--text-muted);font-size:0.9rem;">
                                        Our team of board-certified specialists cover 15+ medical disciplines to provide
                                        comprehensive care.
                                    </p>
                                </div>
                            </div>
                            <div class="col-md-4 animate-up delay-2">
                                <div class="feature-card text-center">
                                    <div class="feature-icon mx-auto">📅</div>
                                    <h5 style="font-weight:700;margin-bottom:0.5rem;">Easy Online Booking</h5>
                                    <p style="color:var(--text-muted);font-size:0.9rem;">
                                        Book, track, and manage your appointments in just a few clicks — anytime,
                                        anywhere.
                                    </p>
                                </div>
                            </div>
                            <div class="col-md-4 animate-up delay-3">
                                <div class="feature-card text-center">
                                    <div class="feature-icon mx-auto">🔒</div>
                                    <h5 style="font-weight:700;margin-bottom:0.5rem;">Safe & Secure Platform</h5>
                                    <p style="color:var(--text-muted);font-size:0.9rem;">
                                        Your data is protected with industry-standard security. We keep your health
                                        records private.
                                    </p>
                                </div>
                            </div>
                        </div>
                    </div>
                </section>

                <!-- ══ How It Works ═══════════════════════════════════════════════ -->
                <section style="padding:80px 0;background:var(--dark);">
                    <div class="container">
                        <h2 class="section-title centered text-center mb-5">How It Works</h2>
                        <div class="row g-4 justify-content-center">
                            <div class="col-md-3 text-center">
                                <div
                                    style="width:70px;height:70px;border-radius:50%;background:linear-gradient(135deg,var(--primary),var(--teal));display:flex;align-items:center;justify-content:center;margin:0 auto 1rem;font-size:1.8rem;">
                                    1</div>
                                <h6 style="font-weight:700;">Register</h6>
                                <p style="color:var(--text-muted);font-size:0.9rem;">Create your free patient account in
                                    seconds.</p>
                            </div>
                            <div class="col-md-3 text-center">
                                <div
                                    style="width:70px;height:70px;border-radius:50%;background:linear-gradient(135deg,var(--primary),var(--teal));display:flex;align-items:center;justify-content:center;margin:0 auto 1rem;font-size:1.8rem;">
                                    2</div>
                                <h6 style="font-weight:700;">Choose Doctor</h6>
                                <p style="color:var(--text-muted);font-size:0.9rem;">Browse doctors by specialization
                                    and schedule.</p>
                            </div>
                            <div class="col-md-3 text-center">
                                <div
                                    style="width:70px;height:70px;border-radius:50%;background:linear-gradient(135deg,var(--primary),var(--teal));display:flex;align-items:center;justify-content:center;margin:0 auto 1rem;font-size:1.8rem;">
                                    3</div>
                                <h6 style="font-weight:700;">Book Appointment</h6>
                                <p style="color:var(--text-muted);font-size:0.9rem;">Select your preferred date and
                                    confirm booking.</p>
                            </div>
                            <div class="col-md-3 text-center">
                                <div
                                    style="width:70px;height:70px;border-radius:50%;background:linear-gradient(135deg,var(--primary),var(--teal));display:flex;align-items:center;justify-content:center;margin:0 auto 1rem;font-size:1.8rem;">
                                    4</div>
                                <h6 style="font-weight:700;">Get Approved</h6>
                                <p style="color:var(--text-muted);font-size:0.9rem;">Doctor confirms your appointment –
                                    You're all set!</p>
                            </div>
                        </div>
                    </div>
                </section>

                <!-- ══ CTA Banner ════════════════════════════════════════════════ -->
                <% if (session.getAttribute("user")==null) { %>
                    <section
                        style="padding:60px 0;background:linear-gradient(135deg,rgba(13,110,253,0.2),rgba(13,202,240,0.1));border-top:1px solid var(--border-color);border-bottom:1px solid var(--border-color);">
                        <div class="container text-center">
                            <h2
                                style="font-family:'Poppins',sans-serif;font-size:2rem;font-weight:700;margin-bottom:1rem;">
                                Ready to Get Started?
                            </h2>
                            <p style="color:var(--text-muted);margin-bottom:2rem;">
                                Join thousands of patients who trust MediCare for their healthcare needs.
                            </p>
                            <div class="d-flex gap-3 justify-content-center flex-wrap">
                                <a href="register.jsp" class="btn-primary-grad btn"
                                    style="width:auto;padding:0.75rem 2rem;">
                                    <i class="bi bi-person-plus me-2"></i>Create Free Account
                                </a>
                                <a href="doctors.jsp" class="btn-outline-teal btn" style="padding:0.75rem 2rem;">
                                    <i class="bi bi-people me-2"></i>View Our Doctors
                                </a>
                            </div>
                        </div>
                    </section>
                    <% } %>

                        <%@ include file="components/footer.jsp" %>

                            <script
                                src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
                            <script src="js/main.js"></script>
        </body>

        </html>