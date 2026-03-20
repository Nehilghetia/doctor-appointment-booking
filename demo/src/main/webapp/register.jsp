<%-- register.jsp – Patient registration page --%>
    <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Register – MediCare</title>
            <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
            <link rel="stylesheet"
                href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
            <link rel="stylesheet" href="css/style.css">
        </head>

        <body>

            <%@ include file="components/navbar.jsp" %>

                <div class="auth-page">
                    <div class="container">
                        <div class="row justify-content-center">
                            <div class="col-md-5">
                                <div class="auth-card animate-up">

                                    <!-- Header -->
                                    <div class="text-center mb-4">
                                        <div style="font-size:3rem;">✨</div>
                                        <h1 class="auth-title">Create Account</h1>
                                        <p style="color:var(--text-muted);font-size:0.9rem;">Join MediCare for free
                                            healthcare booking</p>
                                    </div>

                                    <!-- Server error -->
                                    <% if (request.getAttribute("error") !=null) { %>
                                        <div class="alert-custom-danger auto-dismiss mb-3">
                                            <i class="bi bi-exclamation-circle me-2"></i>
                                            <%= request.getAttribute("error") %>
                                        </div>
                                        <% } %>

                                            <!-- Registration form -->
                                            <form id="registerForm" action="register" method="post" novalidate>
                                                <div class="mb-3">
                                                    <label for="name" class="form-label">Full Name</label>
                                                    <div class="input-icon-wrap">
                                                        <i class="bi bi-person input-icon"></i>
                                                        <input type="text" class="form-control" id="name" name="name"
                                                            placeholder="John Doe" required autofocus
                                                            value="<%= request.getParameter(" name") !=null ?
                                                            request.getParameter("name") : "" %>">
                                                    </div>
                                                </div>
                                                <div class="mb-3">
                                                    <label for="email" class="form-label">Email Address</label>
                                                    <div class="input-icon-wrap">
                                                        <i class="bi bi-envelope input-icon"></i>
                                                        <input type="email" class="form-control" id="email" name="email"
                                                            placeholder="you@example.com" required
                                                            value="<%= request.getParameter(" email") !=null ?
                                                            request.getParameter("email") : "" %>">
                                                    </div>
                                                </div>
                                                <div class="mb-3">
                                                    <label for="password" class="form-label">Password</label>
                                                    <div class="input-icon-wrap">
                                                        <i class="bi bi-lock input-icon"></i>
                                                        <input type="password" class="form-control" id="password"
                                                            name="password" placeholder="Min. 6 characters" required>
                                                    </div>
                                                </div>
                                                <div class="mb-4">
                                                    <label for="confirm" class="form-label">Confirm Password</label>
                                                    <div class="input-icon-wrap">
                                                        <i class="bi bi-shield-lock input-icon"></i>
                                                        <input type="password" class="form-control" id="confirm"
                                                            name="confirm" placeholder="Repeat password" required>
                                                    </div>
                                                </div>

                                                <div class="form-check mb-4 d-flex align-items-center gap-2">
                                                    <input class="form-check-input" type="checkbox" id="agreeTerms"
                                                        name="agree" required
                                                        style="width: 1.2rem; height: 1.2rem; background-color: rgba(255,255,255,0.1); border-color: var(--border-color); cursor: pointer;">
                                                    <label class="form-check-label ms-1" for="agreeTerms"
                                                        style="color:var(--text-light); opacity: 0.8; font-size:0.88rem; cursor: pointer;">
                                                        I agree to the <a href="#" class="text-teal"
                                                            style="color:var(--teal); text-decoration: underline;">Terms
                                                            of Service</a>
                                                        and <a href="#"
                                                            style="color:var(--teal); text-decoration: underline;">Privacy
                                                            Policy</a>
                                                    </label>
                                                </div>

                                                <button type="submit" class="btn-primary-grad btn" id="registerBtn">
                                                    <i class="bi bi-person-check me-2"></i>Create Account
                                                </button>
                                            </form>

                                            <hr style="border-color:var(--border-color);margin:1.5rem 0;">
                                            <p class="text-center mb-0"
                                                style="color:var(--text-muted);font-size:0.9rem;">
                                                Already have an account?
                                                <a href="login.jsp" style="color:var(--teal);font-weight:600;">Sign
                                                    In</a>
                                            </p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <%@ include file="components/footer.jsp" %>

                    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
                    <script src="js/main.js"></script>
        </body>

        </html>