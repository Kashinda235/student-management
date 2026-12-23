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

@WebServlet("/students/add")
public class AddStudentServlet extends HttpServlet {

    private final StudentDAO studentDAO = new StudentDAO();

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String course = request.getParameter("course");

        // Basic validation
        if (name == null || name.isBlank()
                || email == null || email.isBlank()
                || course == null || course.isBlank()) {

            request.setAttribute("error", "Name, email, and course are required.");
            request.getRequestDispatcher("/add-student.jsp")
                    .forward(request, response);
            return;
        }

        Student student = new Student();
        student.setName(name.trim());
        student.setEmail(email.trim());
        student.setPhone(phone == null ? "" : phone.trim());
        student.setCourse(course.trim());

        try {
            studentDAO.save(student);

            // Redirect after successful submission
            response.sendRedirect(request.getContextPath() + "/students");

        } catch (SQLException e) {
            // For example, the email may already exist.
            request.setAttribute(
                    "error",
                    "Could not save student. Please check whether the email already exists."
            );

            request.getRequestDispatcher("/add-student.jsp")
                    .forward(request, response);
        }
    }
}
