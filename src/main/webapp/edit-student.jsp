<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Student</title>
</head>
<body>

    <h1>Edit Student</h1>

    <c:if test="${not empty error}">
        <p style="color: red;">
            <c:out value="${error}"/>
        </p>
    </c:if>

    <form action="${pageContext.request.contextPath}/students/edit"
          method="post">

        <input type="hidden" name="id"
               value="<c:out value='${student.id}'/>">

        <p>
            <label>Name:</label><br>
            <input type="text" name="name"
                   value="<c:out value='${student.name}'/>" required>
        </p>

        <p>
            <label>Email:</label><br>
            <input type="email" name="email"
                   value="<c:out value='${student.email}'/>" required>
        </p>

        <p>
            <label>Phone:</label><br>
            <input type="text" name="phone"
                   value="<c:out value='${student.phone}'/>">
        </p>

        <p>
            <label>Course:</label><br>
            <input type="text" name="course"
                   value="<c:out value='${student.course}'/>" required>
        </p>

        <button type="submit">Update Student</button>
    </form>

    <p>
        <a href="${pageContext.request.contextPath}/students">
            Back to Student List
        </a>
    </p>

</body>
</html>
