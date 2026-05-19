package com.student.model;

/**
 * Student.java
 * ------------
 * Plain Java Object (POJO) — represents one row in the students table.
 */
public class Student {

    private int    id;
    private String name;
    private String email;
    private String course;
    private String regDate;

    // ── Constructors ─────────────────────────────────────────────────────────

    public Student() {}

    public Student(int id, String name, String email, String course, String regDate) {
        this.id      = id;
        this.name    = name;
        this.email   = email;
        this.course  = course;
        this.regDate = regDate;
    }

    // ── Getters ──────────────────────────────────────────────────────────────

    public int    getId()      { return id; }
    public String getName()    { return name; }
    public String getEmail()   { return email; }
    public String getCourse()  { return course; }
    public String getRegDate() { return regDate; }

    // ── Setters ──────────────────────────────────────────────────────────────

    public void setId(int id)          { this.id      = id; }
    public void setName(String name)   { this.name    = name; }
    public void setEmail(String email) { this.email   = email; }
    public void setCourse(String c)    { this.course  = c; }
    public void setRegDate(String d)   { this.regDate = d; }
}