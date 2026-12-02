<html>
<body>

<jsp:useBean id="student"
    class="com.tcet.Student"
    scope="request" />

<jsp:setProperty name="student"
    property="name"
    value="Mayukh" />

<h2>Student Name:
    <jsp:getProperty name="student" property="name" />
</h2>

</body>
</html>
