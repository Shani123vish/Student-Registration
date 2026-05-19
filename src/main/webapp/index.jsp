<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Student Registration</title>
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
  --danger:  #e05555;
  --success: #4caf7d;
}

body {
  font-family: 'Lato', sans-serif;
  background: var(--bg);
  color: var(--text);
  min-height: 100vh;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 40px 20px;
}

.page-header { text-align: center; margin-bottom: 36px; }

.page-header .tag {
  display: inline-block;
  border: 1px solid var(--gold);
  color: var(--gold);
  font-size: 10px;
  font-weight: 700;
  letter-spacing: 3px;
  text-transform: uppercase;
  padding: 3px 12px;
  border-radius: 2px;
  margin-bottom: 14px;
}

.page-header h1 {
  font-family: 'Playfair Display', serif;
  font-size: 38px;
  color: var(--text);
  line-height: 1.15;
}

.page-header h1 span { color: var(--gold); }

.page-header p { color: var(--muted); margin-top: 8px; font-size: 14px; font-weight: 300; }

.card {
  background: var(--surface);
  border: 1px solid var(--border);
  border-top: 3px solid var(--gold);
  border-radius: 6px;
  padding: 36px 40px;
  width: 100%;
  max-width: 480px;
}

.alert {
  display: flex;
  align-items: center;
  gap: 10px;
  padding: 12px 16px;
  border-radius: 4px;
  margin-bottom: 24px;
  font-size: 14px;
  font-weight: 700;
}

.alert.success { background: rgba(76,175,125,.12); color: var(--success); border: 1px solid rgba(76,175,125,.3); }
.alert.error   { background: rgba(224,85,85,.12);  color: var(--danger);  border: 1px solid rgba(224,85,85,.3); }

.field { margin-bottom: 20px; }

label {
  display: block;
  font-size: 11px;
  font-weight: 700;
  letter-spacing: 1.5px;
  text-transform: uppercase;
  color: var(--muted);
  margin-bottom: 7px;
}

input[type="text"], input[type="email"], select {
  width: 100%;
  padding: 11px 14px;
  background: var(--bg);
  border: 1.5px solid var(--border);
  border-radius: 4px;
  color: var(--text);
  font-family: 'Lato', sans-serif;
  font-size: 14px;
  outline: none;
  transition: border-color .2s, box-shadow .2s;
  appearance: none;
}

input:focus, select:focus {
  border-color: var(--gold);
  box-shadow: 0 0 0 3px rgba(232,185,79,.12);
}

select {
  background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='8' viewBox='0 0 12 8'%3E%3Cpath d='M1 1l5 5 5-5' stroke='%237a8fa6' stroke-width='1.5' fill='none' stroke-linecap='round'/%3E%3C/svg%3E");
  background-repeat: no-repeat;
  background-position: right 14px center;
  cursor: pointer;
}

select option { background: var(--surface); }

.btn-submit {
  width: 100%;
  padding: 13px;
  background: var(--gold);
  color: #0f1923;
  border: none;
  border-radius: 4px;
  font-family: 'Lato', sans-serif;
  font-size: 14px;
  font-weight: 700;
  letter-spacing: 1px;
  text-transform: uppercase;
  cursor: pointer;
  margin-top: 8px;
  transition: opacity .2s, transform .15s;
}

.btn-submit:hover  { opacity: .88; }
.btn-submit:active { transform: scale(.985); }

.view-link {
  display: block;
  text-align: center;
  margin-top: 20px;
  color: var(--muted);
  text-decoration: none;
  font-size: 13px;
  letter-spacing: .5px;
  transition: color .2s;
}

.view-link:hover { color: var(--gold); }
.view-link::before { content: '→  '; }
</style>
</head>
<body>

<% String msg = request.getParameter("msg"); %>

<div class="page-header">
  <div class="tag">Enrollment Portal</div>
  <h1>Student <span>Registration</span></h1>
  <p>Enter the student details below to save to the database.</p>
</div>

<div class="card">

  <% if ("success".equals(msg)) { %>
    <div class="alert success">&#10003;&nbsp; Student registered successfully!</div>
  <% } else if ("error".equals(msg)) { %>
    <div class="alert error">&#10007;&nbsp; Error saving. Email may already exist.</div>
  <% } %>

  <form action="RegisterServlet" method="post">

    <div class="field">
      <label for="name">Full Name</label>
      <input type="text" id="name" name="name"
             placeholder="e.g. Rahul Sharma" required>
    </div>

    <div class="field">
      <label for="email">Email Address</label>
      <input type="email" id="email" name="email"
             placeholder="rahul@example.com" required>
    </div>

    <div class="field">
      <label for="course">Course</label>
      <select id="course" name="course" required>
        <option value="" disabled selected>Select a course…</option>
        <option>B.Tech Computer Science</option>
        <option>B.Tech Information Technology</option>
        <option>BCA</option>
        <option>MCA</option>
        <option>MBA</option>
        <option>B.Sc Mathematics</option>
        <option>B.Sc Physics</option>
      </select>
    </div>

    <button type="submit" class="btn-submit">Register Student</button>

  </form>

  <a href="ListServlet" class="view-link">View All Students</a>

</div>

</body>
</html>
