package com.studentapp;

import java.io.IOException;
import jakarta.servlet.*;
import jakarta.servlet.http.*;

public class StudentServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String name = request.getParameter("name");
        String roll = request.getParameter("roll");
        String email = request.getParameter("email");
        String department = request.getParameter("department");

        if (name == null || name.trim().isEmpty() ||
            roll == null || roll.trim().isEmpty() ||
            email == null || email.trim().isEmpty()) {
            request.setAttribute("error", "Please complete all fields.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }

        Student s = new Student(name.trim(), roll.trim(),
                                email.trim(), department);

        if (!StudentStore.addStudent(s)) {
            request.setAttribute("error", "Roll number already registered.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }

        request.setAttribute("student", s);
        request.getRequestDispatcher("/registrationSuccess.jsp")
               .forward(request, response);
    }
}
