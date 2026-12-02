<!DOCTYPE html>
<html><head><title>Registration | StudentHub</title><link rel="stylesheet" href="style.css"></head>
<body><div class="layout"><aside class="sidebar"><div class="brand">Student<span>Hub.</span></div><div class="tagline">ACADEMIC MANAGEMENT PORTAL</div><nav class="nav"><a href="index.jsp">? &nbsp; Dashboard</a><a class="active" href="register.jsp">+ &nbsp; Student Registration</a><a href="marks.jsp">? &nbsp; Marks Management</a><a href="students">? &nbsp; Student Records</a></nav></aside>
<main class="main"><header class="topbar"><div><h1>Student Registration</h1><div class="subtitle">Add a new student to the academic system.</div></div><div class="user-chip">? &nbsp; Administrator</div></header>
<section class="panel"><h2>Personal &amp; Academic Details</h2>
<div class="error">${requestScope.error}</div>
<form action="register" method="post">
<div class="field"><label>FULL NAME</label><input name="name" placeholder="Enter full name" required></div>
<div class="field"><label>ROLL NUMBER</label><input name="roll" placeholder="e.g. 2026CO101" required></div>
<div class="field"><label>EMAIL ADDRESS</label><input type="email" name="email" placeholder="student@example.com" required></div>
<div class="field"><label>DEPARTMENT</label><select name="department"><option>Computer Engineering</option><option>Information Technology</option><option>AI &amp; Data Science</option><option>Electronics</option></select></div>
<button class="btn" type="submit">Complete Registration ?</button> <a class="btn secondary" href="index.jsp">Cancel</a>
</form></section></main></div></body></html>
