package com.studentapp;

import java.io.IOException;
import jakarta.servlet.*;
import jakarta.servlet.http.*;

public class StudentListServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute("students", StudentStore.getAllStudents());
        request.getRequestDispatcher("/students.jsp").forward(request, response);
    }
}
