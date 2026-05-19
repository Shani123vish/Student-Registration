package com.student.servlet;

import com.student.dao.StudentDAO;
import com.student.model.Student;

// ── Tomcat 10+ uses jakarta.servlet  (NOT javax.servlet) ────────────────────
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

/**
 * RegisterServlet.java
 * --------------------
 * Handles POST request from the registration form (index.jsp).
 *
 *  Flow:
 *    index.jsp  →  POST /RegisterServlet
 *                     │
 *                     ├─ reads name, email, course
 *                     ├─ calls StudentDAO.insertStudent()  →  INSERT SQL
 *                     │
 *                     ├─ success → redirect index.jsp?msg=success
 *                     └─ failure → redirect index.jsp?msg=error
 *
 *  NOTE: If you use Tomcat 9 or below, change all
 *        "jakarta.servlet" → "javax.servlet"
 */
@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final StudentDAO dao = new StudentDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Always set encoding before reading parameters
        request.setCharacterEncoding("UTF-8");

        // ── Step 1: Read form parameters ─────────────────────────────────────
        String name   = request.getParameter("name");
        String email  = request.getParameter("email");
        String course = request.getParameter("course");

        // ── Step 2: Server-side validation ───────────────────────────────────
        if (name == null || email == null || course == null ||
            name.trim().isEmpty() || email.trim().isEmpty() || course.trim().isEmpty()) {

            response.sendRedirect("index.jsp?msg=error");
            return;
        }

        // ── Step 3: Create Student & call DAO ────────────────────────────────
        Student student = new Student();
        student.setName(name.trim());
        student.setEmail(email.trim());
        student.setCourse(course.trim());

        boolean isSaved = dao.insertStudent(student);

        // ── Step 4: Redirect based on result ─────────────────────────────────
        if (isSaved) {
            response.sendRedirect("index.jsp?msg=success");
        } else {
            response.sendRedirect("index.jsp?msg=error");
        }
    }
}