<%-- login.jsp – Secure login page --%>
    <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Sign In – MediCare</title>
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

                                    <!-- Logo -->
                                    <div class="text-center mb-4">
                                        <div style="font-size:3rem;">🏥</div>
                                        <h1 class="auth-title">Welcome Back</h1>
                                        <p style="color:var(--text-muted);font-size:0.9rem;">Sign in to access your
                                            healthcare dashboard</p>
                                    </div>

                                    <!-- Server messages -->
                                    <% if (request.getParameter("logout") !=null) { %>
                                        <div class="alert-custom-success auto-dismiss mb-3">
                                            <i class="bi bi-check-circle me-2"></i>You have been logged out
                                            successfully.
                                        </div>
                                        <% } %>
                                            <% if (request.getParameter("registered") !=null) { %>
                                                <div class="alert-custom-success auto-dismiss mb-3">
                                                    <i class="bi bi-check-circle me-2"></i>Registration successful!
                                                    Please sign in.
                                                </div>
                                                <% } %>
                                                    <% if (request.getAttribute("error") !=null) { %>
                                                        <div class="alert-custom-danger auto-dismiss mb-3">
                                                            <i class="bi bi-exclamation-circle me-2"></i>
                                                            <%= request.getAttribute("error") %>
                                                        </div>
                                                        <% } %>

                                                            <!-- Login Form -->
                                                            <form id="loginForm" action="login" method="post"
                                                                novalidate>
                                                                <div class="mb-3">
                                                                    <label for="email" class="form-label">Email
                                                                        Address</label>
                                                                    <div class="input-icon-wrap">
                                                                        <i class="bi bi-envelope input-icon"></i>
                                                                        <input type="email" class="form-control"
                                                                            id="email" name="email"
                                                                            placeholder="you@example.com" required
                                                                            autofocus>
                                                                    </div>
                                                                </div>
                                                                <div class="mb-4">
                                                                    <label for="password"
                                                                        class="form-label">Password</label>
                                                                    <div class="input-icon-wrap">
                                                                        <i class="bi bi-lock input-icon"></i>
                                                                        <input type="password" class="form-control"
                                                                            id="password" name="password"
                                                                            placeholder="Enter your password" required>
                                                                    </div>
                                                                </div>

                                                                <button type="submit" class="btn-primary-grad btn">
                                                                    <i class="bi bi-box-arrow-in-right me-2"></i>Sign In
                                                                </button>
                                                            </form>

                                                            <hr
                                                                style="border-color:var(--border-color);margin:1.5rem 0;">

                                                            <p class="text-center mb-0"
                                                                style="color:var(--text-muted);font-size:0.9rem;">
                                                                Don't have an account?
                                                                <a href="register.jsp"
                                                                    style="color:var(--teal);font-weight:600;">Create
                                                                    one free</a>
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