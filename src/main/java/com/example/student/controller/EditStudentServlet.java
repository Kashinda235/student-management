package com.example.student.controller;

import com.example.student.dao.StudentDAO;
import com.example.student.model.Student;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/students/edit")
public class EditStudentServlet extends HttpServlet {

    private final StudentDAO studentDAO = new StudentDAO();

    // Display the existing student details
    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws ServletException, IOException {

        String idValue = request.getParameter("id");

        try {
            long id = Long.parseLong(idValue);

            Student student = studentDAO.findById(id);

            if (student == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND,
                        "Student not found");
                return;
            }

            request.setAttribute("student", student);

            request.getRequestDispatcher("/edit-student.jsp")
                    .forward(request, response);

        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "Invalid student ID");
        } catch (SQLException e) {
            throw new ServletException("Unable to load student", e);
        }
    }

    // Process the updated details
    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        try {
            long id = Long.parseLong(request.getParameter("id"));

            String name = request.getParameter("name");
            String email = request.getParameter("email");
            String phone = request.getParameter("phone");
            String course = request.getParameter("course");

            if (name == null || name.isBlank()
                    || email == null || email.isBlank()
                    || course == null || course.isBlank()) {

                request.setAttribute("error",
                        "Name, email, and course are required.");

                Student student = studentDAO.findById(id);

                if (student == null) {
                    response.sendError(HttpServletResponse.SC_NOT_FOUND);
                    return;
                }

                student.setName(name == null ? "" : name.trim());
                student.setEmail(email == null ? "" : email.trim());
                student.setPhone(phone == null ? "" : phone.trim());
                student.setCourse(course == null ? "" : course.trim());

                request.setAttribute("student", student);
                request.getRequestDispatcher("/edit-student.jsp")
                        .forward(request, response);
                return;
            }

            Student student = new Student();
            student.setId(id);
            student.setName(name.trim());
            student.setEmail(email.trim());
            student.setPhone(phone == null ? "" : phone.trim());
            student.setCourse(course.trim());

            // Check that the student still exists
            if (studentDAO.findById(id) == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND,
                        "Student not found");
                return;
            }

            studentDAO.update(student);

            response.sendRedirect(request.getContextPath() + "/students");

        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "Invalid student ID");
        } catch (SQLException e) {
            request.setAttribute("error",
                    "Could not update student. The email may already be in use.");

            Student student = new Student();
            student.setId(parseIdOrZero(request.getParameter("id")));
            student.setName(request.getParameter("name"));
            student.setEmail(request.getParameter("email"));
            student.setPhone(request.getParameter("phone"));
            student.setCourse(request.getParameter("course"));

            request.setAttribute("student", student);
            request.getRequestDispatcher("/edit-student.jsp")
                    .forward(request, response);
        }
    }

    private long parseIdOrZero(String value) {
        try {
            return Long.parseLong(value);
        } catch (NumberFormatException e) {
            return 0;
        }
    }
}
