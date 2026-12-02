<!DOCTYPE html>
<html><head><title>Academic Result</title><link rel="stylesheet" href="style.css"></head>
<body><div class="layout"><aside class="sidebar"><div class="brand">Student<span>Hub.</span></div><div class="tagline">ACADEMIC MANAGEMENT PORTAL</div><nav class="nav"><a href="index.jsp">Dashboard</a><a href="register.jsp">Student Registration</a><a href="marks.jsp">Marks Management</a><a href="students">Student Records</a></nav></aside>
<main class="main"><header class="topbar"><div><h1>Academic Result</h1><div class="subtitle">Student performance report.</div></div></header>
<section class="panel"><div class="success">? &nbsp; Marks calculated successfully.</div>
<h2>Student Information</h2><p><b>Name:</b> ${requestScope.student.name}</p><p><b>Roll Number:</b> ${requestScope.student.roll}</p><p><b>Department:</b> ${requestScope.student.department}</p>
<h2>Marks Summary</h2><div class="cards">
<div class="card"><div class="label">SUBJECT 1</div><div class="number">${requestScope.student.m1}</div></div>
<div class="card"><div class="label">SUBJECT 2</div><div class="number">${requestScope.student.m2}</div></div>
<div class="card"><div class="label">SUBJECT 3</div><div class="number">${requestScope.student.m3}</div></div>
</div>
<div class="card"><div class="label">TOTAL MARKS</div><div class="result-number">${requestScope.student.total} / 300</div><p>Percentage: ${requestScope.student.percentage}%</p></div>
<h2 style="margin-top:25px">Final Result: ${requestScope.student.result}</h2>
<div class="actions"><a class="btn" href="marks.jsp">Enter More Marks</a><a class="btn secondary" href="students">View Records</a><a class="btn secondary" href="index.jsp">Dashboard</a></div>
</section></main></div></body></html>
