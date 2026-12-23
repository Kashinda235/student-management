<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Student List</title>
</head>
<body>

    <h1>Student Management System</h1>

    <p>
        <a href="${pageContext.request.contextPath}/add-student.jsp">
            Add New Student
        </a>
    </p>

    <h2>All Students</h2>

    <c:choose>
        <c:when test="${empty students}">
            <p>No students found.</p>
        </c:when>

        <c:otherwise>
            <table border="1" cellpadding="8">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Phone</th>
                        <th>Course</th>
                        <th>Actions</th>
                    </tr>
                </thead>

                <tbody>
                    <c:forEach var="student" items="${students}">
                        <tr>
                            <td><c:out value="${student.id}"/></td>
                            <td><c:out value="${student.name}"/></td>
                            <td><c:out value="${student.email}"/></td>
                            <td><c:out value="${student.phone}"/></td>
                            <td><c:out value="${student.course}"/></td>

                            <td>
                                <a href="${pageContext.request.contextPath}/students/edit?id=${student.id}">
                                    Edit
                                </a>

                                <form action="${pageContext.request.contextPath}/students/delete"
                                    method="post"
                                    style="display: inline;"
                                    onsubmit="return confirm('Are you sure you want to delete this student?');">

                                    <input type="hidden" name="id" value="${student.id}">
                                    <button type="submit">Delete</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </c:otherwise>
    </c:choose>

</body>
</html>
