<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.time.Year" %>
        <footer class="site-footer">
            <div class="container">
                <div class="row align-items-center gy-3">
                    <div class="col-md-4 text-md-start text-center">
                        <span style="font-family:'Poppins',sans-serif;font-weight:700;font-size:1.1rem;
                             background:linear-gradient(90deg,#0d6efd,#0dcaf0);
                             -webkit-background-clip:text;-webkit-text-fill-color:transparent;background-clip:text;">
                            🏥 MediCare
                        </span>
                    </div>
                    <div class="col-md-4 text-center">
                        <p class="mb-0" style="font-size:0.9rem;">
                            &copy; <%= java.time.Year.now() %> MediCare System. All rights reserved.
                        </p>
                    </div>
                    <div class="col-md-4 text-md-end text-center">
                        <span style="font-size:0.85rem;">
                            🔒 Secure &amp; Trusted Healthcare Platform
                        </span>
                    </div>
                </div>
                <hr style="border-color:rgba(255,255,255,0.08);margin:1rem 0 0.5rem;">
                <p class="text-center mb-0" style="font-size:0.8rem;color:var(--text-muted);">
                    Built with Java Servlets &bull; JSP &bull; JDBC &bull; MySQL &bull; Bootstrap 5
                </p>
            </div>
        </footer>