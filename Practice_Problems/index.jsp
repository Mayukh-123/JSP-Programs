
<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>My First JSP</title>
</head>
<body>
    <h1>Welcome to JSP!</h1>
    <%
        int a = 10;
        int b = 20;
        int sum = a + b;
    %>
    <h2>Sum = <%= sum %></h2>
</body>
</html>
