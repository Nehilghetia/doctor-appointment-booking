package com.hospital.model;

/**
 * Doctor.java
 * Model class representing a doctor in the system.
 */
public class Doctor {

    private int id;
    private String name;
    private String email;
    private String specialization;
    private double fees;
    private String password;

    // ── Constructors ───────────────────────────────────────────────────────
    public Doctor() {
    }

    public Doctor(int id, String name, String email, String specialization, double fees) {
        this.id = id;
        this.name = name;
        this.email = email;
        this.specialization = specialization;
        this.fees = fees;
    }

    // ── Getters & Setters ──────────────────────────────────────────────────
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String n) {
        this.name = n;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String e) {
        this.email = e;
    }

    public String getSpecialization() {
        return specialization;
    }

    public void setSpecialization(String s) {
        this.specialization = s;
    }

    public double getFees() {
        return fees;
    }

    public void setFees(double f) {
        this.fees = f;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    @Override
    public String toString() {
        return "Doctor{id=" + id + ", name='" + name + "', email='" + email + "', specialization='" + specialization
                + "', fees=" + fees + "}";
    }
}
