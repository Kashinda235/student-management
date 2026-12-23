<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add Student</title>
</head>
<body>

    <h1>Add New Student</h1>

    <% if (request.getAttribute("error") != null) { %>
        <p style="color: red;">
            <%= request.getAttribute("error") %>
        </p>
    <% } %>

    <form action="${pageContext.request.contextPath}/students/add"
          method="post">

        <p>
            <label>Name:</label><br>
            <input type="text" name="name" required>
        </p>

        <p>
            <label>Email:</label><br>
            <input type="email" name="email" required>
        </p>

        <p>
            <label>Phone:</label><br>
            <input type="text" name="phone">
        </p>

        <p>
            <label>Course:</label><br>
            <input type="text" name="course" required>
        </p>

        <button type="submit">Save Student</button>
    </form>

    <p>
        <a href="${pageContext.request.contextPath}/students">
            View All Students
        </a>
    </p>

</body>
</html>

