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
import java.util.List;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    private final StudentDAO studentDAO = new StudentDAO();

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws ServletException, IOException {

        try {
            List<Student> students = studentDAO.findAll();

            long courseCount = students.stream()
                    .map(Student::getCourse)
                    .filter(course -> course != null && !course.isBlank())
                    .map(String::trim)
                    .distinct()
                    .count();

            request.setAttribute("students", students);
            request.setAttribute("totalStudents", students.size());
            request.setAttribute("totalCourses", courseCount);

            request.getRequestDispatcher("/dashboard.jsp")
                    .forward(request, response);

        } catch (SQLException e) {
            throw new ServletException("Unable to load dashboard", e);
        }
    }
}
