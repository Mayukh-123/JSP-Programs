<%@ page import="com.studentapp.Student,java.util.List" %>
<!DOCTYPE html>
<html><head><title>Student Records</title><link rel="stylesheet" href="style.css"></head>
<body><div class="layout"><aside class="sidebar"><div class="brand">Student<span>Hub.</span></div><div class="tagline">ACADEMIC MANAGEMENT PORTAL</div><nav class="nav"><a href="index.jsp">Dashboard</a><a href="register.jsp">Student Registration</a><a href="marks.jsp">Marks Management</a><a class="active" href="students">Student Records</a></nav></aside>
<main class="main"><header class="topbar"><div><h1>Student Records</h1><div class="subtitle">All registered students and academic results.</div></div></header>
<section class="panel"><h2>All Registered Students</h2><div style="overflow-x:auto"><table>
<tr><th>NAME</th><th>ROLL NUMBER</th><th>DEPARTMENT</th><th>TOTAL</th><th>PERCENTAGE</th><th>RESULT</th></tr>
<%
List<Student> students = (List<Student>) request.getAttribute("students");
if (students != null && !students.isEmpty()) {
    for (Student s : students) {
%>
<tr>
<td><%= s.getName() %></td><td><%= s.getRoll() %></td><td><%= s.getDepartment() %></td>
<td><%= s.isMarksEntered() ? s.getTotal() + "/300" : "Pending" %></td>
<td><%= s.isMarksEntered() ? String.format("%.2f%%", s.getPercentage()) : "Pending" %></td>
<td><% if (s.isMarksEntered()) { %><span class="status <%= s.getResult().equals("PASS") ? "pass" : "fail" %>"><%= s.getResult() %></span><% } else { %><span class="status pending">PENDING</span><% } %></td>
</tr>
<% } } else { %><tr><td colspan="6">No students registered yet. Add your first student.</td></tr><% } %>
</table></div><div class="actions"><a class="btn" href="register.jsp">+ Add Student</a><a class="btn secondary" href="index.jsp">Dashboard</a></div>
</section></main></div></body></html>
