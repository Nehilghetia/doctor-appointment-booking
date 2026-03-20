<%@ page isErrorPage="true" language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>500 Internal Error – MediCare</title>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
        <link rel="stylesheet" href="css/style.css">
    </head>

    <body class="d-flex align-items-center justify-content-center" style="min-height: 100vh; background: #0b1a2c;">

        <div class="text-center p-5 animate-up" style="max-width: 800px;">
            <h1 class="display-1 fw-bold text-danger">500</h1>
            <h2 class="text-light mb-4 text-uppercase tracking-wider">Internal Server Error</h2>
            <p class="text-muted mb-4">Something went wrong on our end. We're troubleshooting it as you read this.</p>

            <!-- Debug Info -->
            <div class="glass-card mb-4 text-start p-3 overflow-auto"
                style="max-height: 300px; border: 1px solid rgba(220,53,69,0.3);">
                <p class="text-danger small mb-1 fw-bold">Runtime Exception Details:</p>
                <code class="text-teal" style="font-size: 0.85rem;">
                <% 
                    if (exception != null) {
                        out.println(exception.toString());
                        StackTraceElement[] trace = exception.getStackTrace();
                        for (int i = 0; i < Math.min(trace.length, 5); i++) {
                            out.println("<br>&nbsp;&nbsp;at " + trace[i]);
                        }
                    } else {
                        out.println("No exception message available.");
                    }
                %>
            </code>
            </div>

            <a href="index.jsp" class="btn btn-primary-grad" style="padding: 0.8rem 2.5rem; width: auto;">
                <i class="bi bi-house-door me-2"></i>Return to Home
            </a>
        </div>

    </body>

    </html>