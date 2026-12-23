<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Add Student | StudentHub</title>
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
                    <h2>Add New Student</h2>
                    <p>Enter the student's information below.</p>
                </div>
            </div>

            <div class="form-card">

                <h3>Student Information</h3>
                <p class="form-description">
                    Fields marked with <span class="required">*</span> are required.
                </p>

                <c:if test="${not empty error}">
                    <div class="alert alert-error">
                        <c:out value="${error}"/>
                    </div>
                </c:if>

                <form action="${pageContext.request.contextPath}/students/add"
                      method="post">

                    <div class="form-grid">

                        <div class="form-group">
                            <label>
                                Full Name <span class="required">*</span>
                            </label>

                            <input class="form-control"
                                   type="text"
                                   name="name"
                                   value="<c:out value='${param.name}'/>"
                                   placeholder="e.g. Rahul Sharma"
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
                                   value="<c:out value='${param.email}'/>"
                                   placeholder="name@example.com"
                                   maxlength="150"
                                   required>
                        </div>

                        <div class="form-group">
                            <label>Phone Number</label>

                            <input class="form-control"
                                   type="tel"
                                   name="phone"
                                   value="<c:out value='${param.phone}'/>"
                                   placeholder="Enter phone number"
                                   maxlength="15">
                        </div>

                        <div class="form-group">
                            <label>
                                Course <span class="required">*</span>
                            </label>

                            <input class="form-control"
                                   type="text"
                                   name="course"
                                   value="<c:out value='${param.course}'/>"
                                   placeholder="e.g. Computer Science"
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
                            Save Student
                        </button>

                    </div>

                </form>

            </div>

        </section>
    </main>
</div>

</body>
</html>