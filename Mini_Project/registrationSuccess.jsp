<!DOCTYPE html>
<html><head><title>Registration Successful</title><link rel="stylesheet" href="style.css"></head>
<body><div class="layout"><aside class="sidebar"><div class="brand">Student<span>Hub.</span></div><div class="tagline">ACADEMIC MANAGEMENT PORTAL</div><nav class="nav"><a href="index.jsp">Dashboard</a><a href="register.jsp">Student Registration</a><a href="marks.jsp">Marks Management</a><a href="students">Student Records</a></nav></aside>
<main class="main"><header class="topbar"><div><h1>Registration Complete</h1><div class="subtitle">Student record successfully created.</div></div></header>
<section class="panel"><div class="success">? &nbsp; Student successfully registered!</div><h2>Registration Summary</h2>
<p><b>Name:</b> ${requestScope.student.name}</p><p><b>Roll Number:</b> ${requestScope.student.roll}</p><p><b>Email:</b> ${requestScope.student.email}</p><p><b>Department:</b> ${requestScope.student.department}</p>
<div class="actions"><a class="btn" href="marks.jsp">Proceed to Marks Entry ?</a><a class="btn secondary" href="students">View Records</a><a class="btn secondary" href="index.jsp">Dashboard</a></div>
</section></main></div></body></html>
