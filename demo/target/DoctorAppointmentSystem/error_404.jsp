<%-- error_404.jsp – Custom 404 page --%>
    <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Page Not Found – MediCare</title>
            <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
            <link rel="stylesheet" href="css/style.css">
        </head>

        <body>
            <%@ include file="components/navbar.jsp" %>
                <div
                    style="min-height:70vh;display:flex;align-items:center;justify-content:center;text-align:center;flex-direction:column;padding:3rem;">
                    <div style="font-size:6rem;">🔍</div>
                    <h1 style="font-family:'Poppins',sans-serif;font-size:3rem;font-weight:800;margin:1rem 0 0.5rem;">
                        404</h1>
                    <h2 style="font-weight:600;margin-bottom:1rem;">Page Not Found</h2>
                    <p style="color:var(--text-muted);max-width:400px;margin-bottom:2rem;">
                        Oops! The page you're looking for doesn't exist or has been moved.
                    </p>
                    <a href="index.jsp" class="btn-primary-grad btn" style="width:auto;">
                        🏠 Return Home
                    </a>
                </div>
                <%@ include file="components/footer.jsp" %>
                    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
        </body>

        </html>