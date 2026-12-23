<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Dashboard | StudentHub</title>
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
                    <h2>Dashboard</h2>
                    <p>Welcome to your student management workspace.</p>
                </div>

                <a class="btn btn-primary"
                   href="${pageContext.request.contextPath}/add-student.jsp">
                    + Add Student
                </a>
            </div>

            <div class="stats-grid">

                <div class="stat-card">
                    <p>Total Students</p>
                    <h3><c:out value="${totalStudents}"/></h3>
                </div>

                <div class="stat-card">
                    <p>Total Courses</p>
                    <h3><c:out value="${totalCourses}"/></h3>
                </div>

                <div class="stat-card">
                    <p>System Status</p>
                    <h3>Active</h3>
                </div>

            </div>

            <div class="panel">

                <div class="panel-heading">
                    <h3>Recently Added Students</h3>

                    <a class="btn btn-secondary"
                       href="${pageContext.request.contextPath}/students">
                        View All
                    </a>
                </div>

                <c:choose>
                    <c:when test="${empty students}">
                        <div class="empty-state">
                            <p>No students have been added yet.</p>
                            <a class="btn btn-primary"
                               href="${pageContext.request.contextPath}/add-student.jsp">
                                Add Your First Student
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
                                        <th>Course</th>
                                    </tr>
                                </thead>

                                <tbody>
                                    <c:forEach var="student"
                                               items="${students}"
                                               begin="0"
                                               end="4">
                                        <tr>
                                            <td><c:out value="${student.id}"/></td>
                                            <td><c:out value="${student.name}"/></td>
                                            <td><c:out value="${student.email}"/></td>
                                            <td><c:out value="${student.course}"/></td>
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
