/**
 * main.js – Doctor Appointment Booking System
 * Client-side validation, UI enhancements, and interactive features
 */

/* ── DOMContentLoaded bootstrap ──────────────────────────────── */
document.addEventListener('DOMContentLoaded', function () {
    initFormValidation();
    initTooltips();
    initAutoHideAlerts();
    highlightActiveNav();
    initDatePicker();
    initDeleteConfirm();
});

/* ── Form Validation ─────────────────────────────────────────── */
function initFormValidation() {
    // Registration form
    const registerForm = document.getElementById('registerForm');
    if (registerForm) {
        registerForm.addEventListener('submit', function (e) {
            const name     = document.getElementById('name').value.trim();
            const email    = document.getElementById('email').value.trim();
            const password = document.getElementById('password').value;
            const confirm  = document.getElementById('confirm').value;
            const agree    = document.getElementById('agreeTerms');

            if (!name || !email || !password || !confirm) {
                e.preventDefault();
                showAlert('All fields are required.', 'danger');
                return;
            }

            if (agree && !agree.checked) {
                e.preventDefault();
                showAlert('You must agree to the Terms of Service.', 'danger');
                return;
            }

            if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
                e.preventDefault();
                showAlert('Please enter a valid email address.', 'danger');
                return;
            }

            if (password.length < 6) {
                e.preventDefault();
                showAlert('Password must be at least 6 characters.', 'danger');
                return;
            }

            if (password !== confirm) {
                e.preventDefault();
                showAlert('Passwords do not match.', 'danger');
                return;
            }

            // Show loading state
            const btn = registerForm.querySelector('[type="submit"]');
            if (btn) { btn.innerHTML = '<span class="spinner-border spinner-border-sm me-2"></span>Registering…'; btn.disabled = true; }
        });
    }

    // Login form
    const loginForm = document.getElementById('loginForm');
    if (loginForm) {
        loginForm.addEventListener('submit', function (e) {
            const email    = document.getElementById('email').value.trim();
            const password = document.getElementById('password').value;

            if (!email || !password) {
                e.preventDefault();
                showAlert('Email and password are required.', 'danger');
                return;
            }

            const btn = loginForm.querySelector('[type="submit"]');
            if (btn) { btn.innerHTML = '<span class="spinner-border spinner-border-sm me-2"></span>Signing in…'; btn.disabled = true; }
        });
    }

    // Booking form
    const bookForm = document.getElementById('bookingForm');
    if (bookForm) {
        bookForm.addEventListener('submit', function (e) {
            const doctorId = document.getElementById('doctorId');
            const apptDate = document.getElementById('appointmentDate');

            if (!doctorId || !doctorId.value) {
                e.preventDefault();
                showAlert('Please select a doctor.', 'danger');
                return;
            }

            if (!apptDate || !apptDate.value) {
                e.preventDefault();
                showAlert('Please select an appointment date.', 'danger');
                return;
            }

            const selected = new Date(apptDate.value);
            const today    = new Date();
            today.setHours(0, 0, 0, 0);

            if (selected < today) {
                e.preventDefault();
                showAlert('Appointment date cannot be in the past.', 'danger');
                return;
            }

            const btn = bookForm.querySelector('[type="submit"]');
            if (btn) { btn.innerHTML = '<span class="spinner-border spinner-border-sm me-2"></span>Booking…'; btn.disabled = true; }
        });
    }
}

/* ── Date Picker (min = today) ───────────────────────────────── */
function initDatePicker() {
    const dateInput = document.getElementById('appointmentDate');
    if (dateInput) {
        const today = new Date().toISOString().split('T')[0];
        dateInput.setAttribute('min', today);
    }
}

/* ── Bootstrap Tooltips ──────────────────────────────────────── */
function initTooltips() {
    const tooltipTriggers = document.querySelectorAll('[data-bs-toggle="tooltip"]');
    tooltipTriggers.forEach(el => new bootstrap.Tooltip(el));
}

/* ── Auto-dismiss alerts (4 seconds) ────────────────────────── */
function initAutoHideAlerts() {
    const alerts = document.querySelectorAll('.auto-dismiss');
    alerts.forEach(function (alert) {
        setTimeout(function () {
            alert.style.transition = 'opacity 0.6s ease';
            alert.style.opacity    = '0';
            setTimeout(() => alert.remove(), 600);
        }, 4000);
    });
}

/* ── Active Nav Link Highlight ──────────────────────────────── */
function highlightActiveNav() {
    const current = window.location.pathname.split('/').pop();
    document.querySelectorAll('.nav-link').forEach(link => {
        const href = link.getAttribute('href');
        if (href && href.includes(current) && current !== '') {
            link.classList.add('active-nav');
        }
    });
}

/* ── Delete confirmation dialogs ────────────────────────────── */
function initDeleteConfirm() {
    document.querySelectorAll('.confirm-delete').forEach(btn => {
        btn.addEventListener('click', function (e) {
            if (!confirm('Are you sure you want to delete this record? This action cannot be undone.')) {
                e.preventDefault();
            }
        });
    });
}

/* ── Display inline alert ────────────────────────────────────── */
function showAlert(message, type) {
    const existing = document.getElementById('js-alert');
    if (existing) existing.remove();

    const div = document.createElement('div');
    div.id = 'js-alert';
    div.className = `alert alert-${type === 'danger' ? 'custom-danger' : 'custom-success'} auto-dismiss mb-3`;
    div.style.cssText = 'border-radius:10px;padding:0.85rem 1.2rem;';
    div.innerHTML = `<i class="bi bi-exclamation-circle me-2"></i>${message}`;

    const form = document.querySelector('form');
    if (form) form.insertBefore(div, form.firstChild);

    initAutoHideAlerts();
}

/* ── Fee display on doctor select (booking page) ────────────── */
function updateDoctorInfo(select) {
    const option = select.options[select.selectedIndex];
    const feeEl  = document.getElementById('doctorFeeDisplay');
    const specEl = document.getElementById('doctorSpecDisplay');

    if (feeEl && option.dataset.fee) {
        feeEl.textContent = '₹' + parseFloat(option.dataset.fee).toFixed(2);
    }

    if (specEl && option.dataset.spec) {
        specEl.textContent = option.dataset.spec;
    }
}

/* ── Tab switching on admin dashboard ───────────────────────── */
function switchTab(tabId) {
    document.querySelectorAll('.tab-content-section').forEach(sec => sec.classList.add('d-none'));
    document.querySelectorAll('.nav-pill-item').forEach(btn => btn.classList.remove('active'));

    const target = document.getElementById(tabId);
    const btnEl  = document.querySelector(`[onclick="switchTab('${tabId}')"]`);

    if (target) target.classList.remove('d-none');
    if (btnEl)  btnEl.classList.add('active');
}

/* ── Populate edit-doctor modal ─────────────────────────────── */
function populateEditModal(id, name, spec, fees) {
    document.getElementById('editDoctorId').value             = id;
    document.getElementById('editDoctorName').value          = name;
    document.getElementById('editDoctorSpec').value          = spec;
    document.getElementById('editDoctorFees').value          = fees;
    const modal = new bootstrap.Modal(document.getElementById('editDoctorModal'));
    modal.show();
}
