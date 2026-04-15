package com.todo.controller;

import com.todo.model.TaskDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/addTask")
public class AddTaskServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String title = request.getParameter("title");

        if (title != null) {
            title = title.trim();
        }

        if (title != null && !title.isEmpty()) {
            try {
                TaskDAO.addTask(title);
            } catch (SQLException e) {
                throw new ServletException("Error adding task", e);
            }
        }

        response.sendRedirect(request.getContextPath() + "/list.jsp");
    }
}
