package com.studentapp;

import java.io.IOException;
import jakarta.servlet.*;
import jakarta.servlet.http.*;

public class MarksServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String roll = request.getParameter("roll");
        Student s = StudentStore.getStudent(roll);

        if (s == null) {
            request.setAttribute("error", "Student not found. Register first.");
            request.getRequestDispatcher("/marks.jsp").forward(request, response);
            return;
        }

        try {
            int a = Integer.parseInt(request.getParameter("m1"));
            int b = Integer.parseInt(request.getParameter("m2"));
            int c = Integer.parseInt(request.getParameter("m3"));

            if (a < 0 || a > 100 || b < 0 || b > 100 ||
                c < 0 || c > 100) {
                throw new IllegalArgumentException();
            }

            s.setMarks(a, b, c);
            request.setAttribute("student", s);
            request.getRequestDispatcher("/result.jsp").forward(request, response);

        } catch (IllegalArgumentException ex) {
            request.setAttribute("error", "Enter valid marks between 0 and 100.");
            request.getRequestDispatcher("/marks.jsp").forward(request, response);
        }
    }
}
