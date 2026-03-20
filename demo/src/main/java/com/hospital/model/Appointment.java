package com.hospital.model;

import java.sql.Date;

/**
 * Appointment.java
 * Model class representing a booking/appointment record.
 */
public class Appointment {

    private int    id;
    private int    userId;
    private int    doctorId;
    private Date   appointmentDate;
    private String status;          // "Pending" | "Approved" | "Rejected"

    // Helper fields populated via JOIN queries (not stored in DB column directly)
    private String patientName;
    private String doctorName;
    private String specialization;
    private double fees;

    // ── Constructors ───────────────────────────────────────────────────────
    public Appointment() {}

    public Appointment(int id, int userId, int doctorId, Date appointmentDate, String status) {
        this.id              = id;
        this.userId          = userId;
        this.doctorId        = doctorId;
        this.appointmentDate = appointmentDate;
        this.status          = status;
    }

    // ── Getters & Setters ──────────────────────────────────────────────────
    public int    getId()               { return id; }
    public void   setId(int id)         { this.id = id; }

    public int    getUserId()           { return userId; }
    public void   setUserId(int v)      { this.userId = v; }

    public int    getDoctorId()         { return doctorId; }
    public void   setDoctorId(int v)    { this.doctorId = v; }

    public Date   getAppointmentDate()       { return appointmentDate; }
    public void   setAppointmentDate(Date d) { this.appointmentDate = d; }

    public String getStatus()           { return status; }
    public void   setStatus(String s)   { this.status = s; }

    // ── JOIN helper fields ─────────────────────────────────────────────────
    public String getPatientName()              { return patientName; }
    public void   setPatientName(String v)      { this.patientName = v; }

    public String getDoctorName()               { return doctorName; }
    public void   setDoctorName(String v)       { this.doctorName = v; }

    public String getSpecialization()           { return specialization; }
    public void   setSpecialization(String v)   { this.specialization = v; }

    public double getFees()                     { return fees; }
    public void   setFees(double v)             { this.fees = v; }

    @Override
    public String toString() {
        return "Appointment{id=" + id + ", userId=" + userId + ", doctorId=" + doctorId
               + ", date=" + appointmentDate + ", status='" + status + "'}";
    }
}
