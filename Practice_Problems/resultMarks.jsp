<%@ page contentType="text/html;charset=UTF-8" %>

<html>
<body>
    <h2>Student Result</h2>

    <p>Name: ${requestScope.name}</p>
    <p>Total Marks: ${requestScope.total}</p>
    <p>Percentage: ${requestScope.percentage}%</p>
    <p>Result: ${requestScope.result}</p>

</body>
</html>