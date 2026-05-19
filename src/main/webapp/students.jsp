<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.student.model.Student, java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>All Students</title>
<style>
@import url('https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700&family=Lato:wght@300;400;700&display=swap');

*, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

:root {
  --bg:      #0f1923;
  --surface: #172030;
  --border:  #253040;
  --gold:    #e8b94f;
  --text:    #dce6f0;
  --muted:   #7a8fa6;
  --hover:   #1e2d40;
}

body {
  font-family: 'Lato', sans-serif;
  background: var(--bg);
  color: var(--text);
  min-height: 100vh;
  padding: 48px 20px;
}

.container { max-width: 900px; margin: 0 auto; }

/* ── Header ── */
.page-header {
  display: flex;
  align-items: flex-end;
  justify-content: space-between;
  margin-bottom: 32px;
  flex-wrap: wrap;
  gap: 16px;
}

.page-header h1 {
  font-family: 'Playfair Display', serif;
  font-size: 34px;
  line-height: 1.1;
}

.page-header h1 span { color: var(--gold); }

.page-header p { color: var(--muted); font-size: 13px; margin-top: 4px; font-weight: 300; }

.btn-back {
  display: inline-block;
  padding: 9px 20px;
  background: transparent;
  border: 1px solid var(--gold);
  color: var(--gold);
  border-radius: 4px;
  text-decoration: none;
  font-family: 'Lato', sans-serif;
  font-size: 12px;
  font-weight: 700;
  letter-spacing: 1px;
  text-transform: uppercase;
  transition: background .2s, color .2s;
  white-space: nowrap;
}

.btn-back:hover { background: var(--gold); color: #0f1923; }

/* ── Stats badge ── */
.stats {
  background: var(--surface);
  border: 1px solid var(--border);
  border-radius: 4px;
  padding: 12px 20px;
  margin-bottom: 24px;
  font-size: 13px;
  color: var(--muted);
}

.stats strong { color: var(--gold); font-size: 22px; margin-right: 6px; font-family: 'Playfair Display', serif; }

/* ── Table ── */
.table-wrap {
  background: var(--surface);
  border: 1px solid var(--border);
  border-top: 3px solid var(--gold);
  border-radius: 6px;
  overflow: hidden;
}

table {
  width: 100%;
  border-collapse: collapse;
}

thead tr {
  background: rgba(232,185,79,.08);
}

thead th {
  padding: 14px 18px;
  text-align: left;
  font-size: 10px;
  font-weight: 700;
  letter-spacing: 2px;
  text-transform: uppercase;
  color: var(--gold);
  border-bottom: 1px solid var(--border);
}

tbody tr {
  border-bottom: 1px solid var(--border);
  transition: background .15s;
}

tbody tr:last-child { border-bottom: none; }
tbody tr:hover { background: var(--hover); }

tbody td {
  padding: 14px 18px;
  font-size: 14px;
  color: var(--text);
  vertical-align: middle;
}

/* ID badge */
.id-badge {
  display: inline-block;
  background: rgba(232,185,79,.12);
  color: var(--gold);
  border-radius: 3px;
  padding: 2px 8px;
  font-size: 12px;
  font-weight: 700;
}

/* Course pill */
.course-pill {
  display: inline-block;
  background: rgba(220,230,240,.07);
  border: 1px solid var(--border);
  color: var(--muted);
  border-radius: 20px;
  padding: 3px 12px;
  font-size: 12px;
  white-space: nowrap;
}

/* Date text */
.date-text { color: var(--muted); font-size: 12px; }

/* ── Empty state ── */
.empty {
  text-align: center;
  padding: 60px 20px;
  color: var(--muted);
}

.empty .icon { font-size: 40px; margin-bottom: 12px; }
.empty p { font-size: 15px; }
.empty a { color: var(--gold); text-decoration: none; }
.empty a:hover { text-decoration: underline; }
</style>
</head>
<body>

<%
  /* Retrieve the list set by ListServlet */
  List<Student> students = (List<Student>) request.getAttribute("students");
%>

<div class="container">

  <!-- Header -->
  <div class="page-header">
    <div>
      <h1>All <span>Students</span></h1>
      <p>Complete list of registered students from the database.</p>
    </div>
    <a href="index.jsp" class="btn-back">+ Register New</a>
  </div>

  <!-- Stats -->
  <div class="stats">
    <strong><%= students.size() %></strong> student<%= students.size() == 1 ? "" : "s" %> registered in total
  </div>

  <!-- Table -->
  <div class="table-wrap">
    <% if (students.isEmpty()) { %>

      <div class="empty">
        <div class="icon">&#128203;</div>
        <p>No students registered yet. <a href="index.jsp">Register the first one →</a></p>
      </div>

    <% } else { %>

      <table>
        <thead>
          <tr>
            <th>#</th>
            <th>Name</th>
            <th>Email</th>
            <th>Course</th>
            <th>Registered On</th>
          </tr>
        </thead>
        <tbody>
          <%
            /* ── JSP TABLE DISPLAY — iterating the List ── */
            for (Student s : students) {
          %>
          <tr>
            <td><span class="id-badge"><%= s.getId() %></span></td>
            <td><strong><%= s.getName() %></strong></td>
            <td><%= s.getEmail() %></td>
            <td><span class="course-pill"><%= s.getCourse() %></span></td>
            <td><span class="date-text"><%= s.getRegDate() %></span></td>
          </tr>
          <% } %>
        </tbody>
      </table>

    <% } %>
  </div>

</div>
</body>
</html>
