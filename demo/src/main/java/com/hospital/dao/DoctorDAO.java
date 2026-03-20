package com.hospital.dao;

import com.hospital.model.Doctor;
import com.hospital.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * DoctorDAO.java
 * Data Access Object for Doctor-related database operations.
 */
public class DoctorDAO {

    // Get all doctors
    public List<Doctor> getAllDoctors() {
        List<Doctor> list = new ArrayList<>();
        String sql = "SELECT d.*, u.password FROM doctors d " +
                "LEFT JOIN users u ON d.email = u.email AND u.role = 'doctor' " +
                "WHERE d.name NOT LIKE '%Het%' " +
                "ORDER BY d.name";
        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(mapRow(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // Get doctor by ID
    public Doctor getDoctorById(int id) {
        String sql = "SELECT * FROM doctors WHERE id = ?";
        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next())
                return mapRow(rs);

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // ── Add a new doctor (Admin only) ──────────────────────────────────────
    public boolean addDoctor(Doctor doctor) {
        String docSql = "INSERT INTO doctors (name, email, specialization, fees) VALUES (?, ?, ?, ?)";
        String userSql = "INSERT INTO users (name, email, password, role) VALUES (?, ?, ?, 'doctor')";

        try (Connection con = DBConnection.getConnection()) {
            con.setAutoCommit(false); // Enable transaction

            try (PreparedStatement psDoc = con.prepareStatement(docSql);
                    PreparedStatement psUser = con.prepareStatement(userSql)) {

                // 1. Insert into doctors table
                psDoc.setString(1, doctor.getName());
                psDoc.setString(2, doctor.getEmail());
                psDoc.setString(3, doctor.getSpecialization());
                psDoc.setDouble(4, doctor.getFees());
                psDoc.executeUpdate();

                // 2. Insert into users table
                psUser.setString(1, doctor.getName());
                psUser.setString(2, doctor.getEmail());
                psUser.setString(3, doctor.getPassword());
                psUser.executeUpdate();

                con.commit();
                return true;
            } catch (SQLException e) {
                con.rollback();
                e.printStackTrace();
                return false;
            } finally {
                con.setAutoCommit(true);
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // ── Update doctor details (Admin only) ────────────────────────────────
    public boolean updateDoctor(Doctor doctor) {
        // 1. Get current doctor info from DB to find the account in 'users' via old
        // email
        Doctor oldDoc = getDoctorById(doctor.getId());
        if (oldDoc == null)
            return false;

        String docSql = "UPDATE doctors SET name = ?, email = ?, specialization = ?, fees = ? WHERE id = ?";
        String userSql = "UPDATE users SET name = ?, email = ?, password = ? WHERE email = ? AND role = 'doctor'";

        try (Connection con = DBConnection.getConnection()) {
            con.setAutoCommit(false);
            try (PreparedStatement psDoc = con.prepareStatement(docSql);
                    PreparedStatement psUser = con.prepareStatement(userSql)) {

                // 1. Update doctors table
                psDoc.setString(1, doctor.getName());
                psDoc.setString(2, doctor.getEmail());
                psDoc.setString(3, doctor.getSpecialization());
                psDoc.setDouble(4, doctor.getFees());
                psDoc.setInt(5, doctor.getId());
                psDoc.executeUpdate();

                // 2. Update users table using old email as key
                psUser.setString(1, doctor.getName());
                psUser.setString(2, doctor.getEmail());
                psUser.setString(3, doctor.getPassword());
                psUser.setString(4, oldDoc.getEmail()); // Key is the old email
                psUser.executeUpdate();

                con.commit();
                return true;
            } catch (SQLException e) {
                con.rollback();
                e.printStackTrace();
                return false;
            } finally {
                con.setAutoCommit(true);
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // ── Delete a doctor (Admin only) ───────────────────────────────────────
    public boolean deleteDoctor(int id) {
        String sql = "DELETE FROM doctors WHERE id = ?";
        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // ── Count total doctors ────────────────────────────────────────────────
    public int countDoctors() {
        String sql = "SELECT COUNT(*) FROM doctors WHERE name NOT LIKE '%Het%'";
        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()) {

            if (rs.next())
                return rs.getInt(1);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    // ── Get doctor by linked user account ─────────────────────────────────
    public Doctor getDoctorByUserId(int userId) {
        // Link by email between users and doctors
        String sql = "SELECT d.* FROM doctors d " +
                "JOIN users u ON u.email = d.email " +
                "WHERE u.id = ? AND u.role = 'doctor'";
        try (Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next())
                return mapRow(rs);

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // ── Row mapper helper ──────────────────────────────────────────────────
    private Doctor mapRow(ResultSet rs) throws SQLException {
        Doctor d = new Doctor();
        d.setId(rs.getInt("id"));
        d.setName(rs.getString("name"));
        d.setEmail(rs.getString("email"));
        d.setSpecialization(rs.getString("specialization"));
        d.setFees(rs.getDouble("fees"));
        // Handle password column only if it exists in ResultSet
        try {
            d.setPassword(rs.getString("password"));
        } catch (Exception e) {
            // Silently ignore if password column is not present in some queries
        }
        return d;
    }
}
