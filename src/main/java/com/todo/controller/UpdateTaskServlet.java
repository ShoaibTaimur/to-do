package com.todo.controller;

import com.todo.model.TaskDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/updateTask")
public class UpdateTaskServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idParam = request.getParameter("id");

        if (idParam != null) {
            try {
                int id = Integer.parseInt(idParam);
                TaskDAO.markTaskDone(id);
            } catch (NumberFormatException ignored) {
                // Ignore invalid id and just redirect.
            } catch (SQLException e) {
                throw new ServletException("Error updating task", e);
            }
        }

        response.sendRedirect(request.getContextPath() + "/list.jsp");
    }
}
