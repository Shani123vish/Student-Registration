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
import java.util.List;

/**
 * ListServlet.java
 * ----------------
 * Handles GET request to show all students.
 *
 *  Flow:
 *    /ListServlet  (GET)
 *         │
 *         ├─ calls StudentDAO.getAllStudents()  →  SELECT SQL
 *         ├─ stores List<Student> in request attribute
 *         └─ forwards to students.jsp  →  renders HTML table
 *
 *  NOTE: Must use forward (NOT redirect) so students.jsp
 *        can read the "students" attribute from request scope.
 *
 *  NOTE: If you use Tomcat 9 or below, change all
 *        "jakarta.servlet" → "javax.servlet"
 */
@WebServlet("/ListServlet")
public class ListServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final StudentDAO dao = new StudentDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // ── Step 1: Fetch all students from DB ───────────────────────────────
        List<Student> students = dao.getAllStudents();

        // ── Step 2: Store in request scope so JSP can read it ────────────────
        request.setAttribute("students", students);

        // ── Step 3: Forward to JSP for rendering ─────────────────────────────
        //    Use forward() NOT sendRedirect() — redirect loses request attributes!
        request.getRequestDispatcher("students.jsp").forward(request, response);
    }
}