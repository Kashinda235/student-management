<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Student Management System</title>
</head>
<body>

    <h1>Welcome to Student Management System</h1>

    <p>
        <a href="${pageContext.request.contextPath}/students">
            View Students
        </a>
    </p>

    <p>
        <a href="${pageContext.request.contextPath}/add-student.jsp">
            Add New Student
        </a>
    </p>

</body>
</html>