# 🏥 MediCare - Doctor Appointment System

MediCare is a comprehensive, production-ready **Doctor Appointment Booking System** built using the MVC architecture. It provides a seamless interface for patients to book consultations, doctors to manage their schedules, and administrators to oversee the entire healthcare operation.

---

## ✨ Key Features

### 👤 Patient Portal
- **Secure Registration & Login**: Personalized access to healthcare services.
- **Find Specialists**: Browse and filter doctors by specialization and fees.
- **Instant Booking**: Request appointments with a single click.
- **Appointment History**: Track clinical visits and real-time approval status.

### 👨‍⚕️ Doctor Dashboard
- **Patient Management**: View detailed assignments and patient lists.
- **Real-time Review**: Approve or Reject appointment requests instantly.
- **Status Tracking**: Visual indicators for pending, confirmed, and resolved visits.
- **Personal Profile**: Display specialization and contact information.

### ⚙️ Admin Control Panel
- **System Overview**: High-level statistics of patients, doctors, and appointments.
- **Doctor Management**: Full CRUD operations (Add, Edit, Delete) for medical staff.
- **Secure Credentials**: Manage doctor passwords and logins directly.
- **Appointment Oversight**: View every appointment in the system.

---

## 🛠️ Technology Stack

| Layer | Technology |
| :--- | :--- |
| **Frontend** | JSP, Bootstrap 5.3, Bootstrap Icons, Vanilla CSS |
| **Backend** | Java Servlets, JDBC |
| **Database** | MySQL 8.0 |
| **Build Tool** | Maven 3.x |
| **Design** | Modern Glassmorphism & Dark Mode Aesthetics |

---

## 🚀 Getting Started

### Prerequisites
- **JDK**: Version 17 or higher.
- **Database**: MySQL Server.
- **Server**: Apache Tomcat 9.x.
- **IDE**: VS Code (with Java extensions) or IntelliJ IDEA.

### 1. Database Configuration
1. Create a database named `hospital_db`.
2. Import the `hospital_db.sql` (or `database.sql`) file located in the root directory.
3. Update `src/main/java/com/hospital/util/DBConnection.java` with your MySQL username and password.

### 2. Build the Project
Open a terminal in the `demo` directory and run:
```bash
mvn clean package
```

### 3. Deploy
1. Deploy the generated `.war` file from the `target/` directory to your Tomcat server.
2. Visit `http://localhost:8080/DoctorAppointmentSystem` in your browser.

---

## 🔐 Default Credentials (for testing)

| Role | Email | Password |
| :--- | :--- | :--- |
| **Admin** | `admin@medicare.com` | `admin123` |
| **Doctor** | `nehil@medicare.com` | `nehil123` |
| **Patient** | `patient@test.com` | `patient123` |

---

## 🎨 Design Highlights
- **Vibrant UI**: Responsive design optimized for all screen sizes.
- **Interactive Elements**: Hover effects, micro-animations, and status badges.
- **Dark Mode**: High-contrast, easy-on-the-eyes healthcare interface.

---

## ⚖️ License
This project is for educational and professional demonstration purposes. Feel free to clone and enhance it for your own institutional needs.
