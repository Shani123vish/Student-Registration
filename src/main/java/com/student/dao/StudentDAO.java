  package com.student.dao;

import com.student.db.DBConnection;
import com.student.model.Student;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/**
 * StudentDAO.java
 * ---------------
 * Data Access Object — all SQL queries live here.
 *
 *  INSERT → insertStudent()
 *  SELECT → getAllStudents()
 */
public class StudentDAO {

    // ════════════════════════════════════════════════════════════════ INSERT ══
    /**
     * Inserts a new student into the database.
     * Uses PreparedStatement to prevent SQL Injection.
     *
     * @param s  Student object with name, email, course filled in
     * @return   true if inserted successfully, false on error
     */
    public boolean insertStudent(Student s) {

        String sql = "INSERT INTO students (name, email, course) VALUES (?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, s.getName());
            ps.setString(2, s.getEmail());
            ps.setString(3, s.getCourse());

            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;

        } catch (SQLException e) {
            System.err.println("insertStudent() error: " + e.getMessage());
     return false;
           }
    }

    // ════════════════════════════════════════════════════════════════ SELECT ══
    /**
     * Retrieves all students from the database, newest first.
     *
     * @return List of Student objects (empty list if none found)
     */
    public List<Student> getAllStudents() {

        List<Student> list = new ArrayList<>();
        String sql = "SELECT id, name, email, course, reg_date FROM students ORDER BY id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Student s = new Student(
                    rs.getInt("id"),
                    rs.getString("name"),
                    rs.getString("email"),
                    rs.getString("course"),
                    rs.getString("reg_date")
                );
                list.add(s);
            }

        } catch (SQLException e) {
            System.err.println("getAllStudents() error: " + e.getMessage());
        }

        return list;
    }
}