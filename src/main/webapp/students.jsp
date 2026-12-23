<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Students | StudentHub</title>
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>

<div class="app-layout">

    <jsp:include page="/WEB-INF/sidebar.jspf"/>

    <main class="main-content">

        <jsp:include page="/WEB-INF/topbar.jspf"/>

        <section class="page-content">

            <div class="page-heading">
                <div>
                    <h2>Students</h2>
                    <p>Manage all registered students.</p>
                </div>

                <a class="btn btn-primary"
                   href="${pageContext.request.contextPath}/add-student.jsp">
                    + Add Student
                </a>
            </div>

            <div class="panel">

                <div class="panel-heading">
                    <h3>All Students</h3>
                    <small>
                        Total: <c:out value="${students.size()}"/>
                    </small>
                </div>

                <c:choose>
                    <c:when test="${empty students}">
                        <div class="empty-state">
                            <p>No students found.</p>
                            <a class="btn btn-primary"
                               href="${pageContext.request.contextPath}/add-student.jsp">
                                Add Student
                            </a>
                        </div>
                    </c:when>

                    <c:otherwise>
                        <div class="table-wrapper">
                            <table>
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
                                                <div class="action-group">

                                                    <a class="btn btn-secondary btn-small"
                                                       href="${pageContext.request.contextPath}/students/edit?id=${student.id}">
                                                        Edit
                                                    </a>

                                                    <form action="${pageContext.request.contextPath}/students/delete"
                                                          method="post"
                                                          onsubmit="return confirm('Delete this student?');">

                                                        <input type="hidden"
                                                               name="id"
                                                               value="${student.id}">

                                                        <button class="btn btn-danger btn-small"
                                                                type="submit">
                                                            Delete
                                                        </button>
                                                    </form>

                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </c:otherwise>
                </c:choose>

            </div>

        </section>
    </main>
</div>

</body>
</html>