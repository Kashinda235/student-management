<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Student | StudentHub</title>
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
                    <h2>Edit Student</h2>
                    <p>Update the student's information.</p>
                </div>
            </div>

            <div class="form-card">

                <h3>Student Information</h3>
                <p class="form-description">
                    Editing student ID:
                    <strong><c:out value="${student.id}"/></strong>
                </p>

                <c:if test="${not empty error}">
                    <div class="alert alert-error">
                        <c:out value="${error}"/>
                    </div>
                </c:if>

                <form action="${pageContext.request.contextPath}/students/edit"
                      method="post">

                    <input type="hidden"
                           name="id"
                           value="<c:out value='${student.id}'/>">

                    <div class="form-grid">

                        <div class="form-group">
                            <label>
                                Full Name <span class="required">*</span>
                            </label>

                            <input class="form-control"
                                   type="text"
                                   name="name"
                                   value="<c:out value='${student.name}'/>"
                                   maxlength="100"
                                   required>
                        </div>

                        <div class="form-group">
                            <label>
                                Email Address <span class="required">*</span>
                            </label>

                            <input class="form-control"
                                   type="email"
                                   name="email"
                                   value="<c:out value='${student.email}'/>"
                                   maxlength="150"
                                   required>
                        </div>

                        <div class="form-group">
                            <label>Phone Number</label>

                            <input class="form-control"
                                   type="tel"
                                   name="phone"
                                   value="<c:out value='${student.phone}'/>"
                                   maxlength="15">
                        </div>

                        <div class="form-group">
                            <label>
                                Course <span class="required">*</span>
                            </label>

                            <input class="form-control"
                                   type="text"
                                   name="course"
                                   value="<c:out value='${student.course}'/>"
                                   maxlength="100"
                                   required>
                        </div>

                    </div>

                    <div class="form-actions">

                        <a class="btn btn-secondary"
                           href="${pageContext.request.contextPath}/students">
                            Cancel
                        </a>

                        <button class="btn btn-primary" type="submit">
                            Update Student
                        </button>

                    </div>

                </form>

            </div>

        </section>
    </main>
</div>

</body>
</html>