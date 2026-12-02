<!DOCTYPE html>
<html><head><title>Marks Management</title><link rel="stylesheet" href="style.css"></head>
<body><div class="layout"><aside class="sidebar"><div class="brand">Student<span>Hub.</span></div><div class="tagline">ACADEMIC MANAGEMENT PORTAL</div><nav class="nav"><a href="index.jsp">Dashboard</a><a href="register.jsp">Student Registration</a><a class="active" href="marks.jsp">Marks Management</a><a href="students">Student Records</a></nav></aside>
<main class="main"><header class="topbar"><div><h1>Marks Management</h1><div class="subtitle">Enter subject marks and calculate the result.</div></div><div class="user-chip">? &nbsp; Administrator</div></header>
<section class="panel"><h2>Assessment Details</h2><div class="error">${requestScope.error}</div>
<form action="marks" method="post">
<div class="field"><label>STUDENT ROLL NUMBER</label><input name="roll" placeholder="Enter registered roll number" required></div>
<div class="field"><label>SUBJECT 1 MARKS</label><input type="number" name="m1" min="0" max="100" required></div>
<div class="field"><label>SUBJECT 2 MARKS</label><input type="number" name="m2" min="0" max="100" required></div>
<div class="field"><label>SUBJECT 3 MARKS</label><input type="number" name="m3" min="0" max="100" required></div>
<button class="btn" type="submit">Calculate Academic Result ?</button> <a class="btn secondary" href="index.jsp">Cancel</a>
</form></section></main></div></body></html>
