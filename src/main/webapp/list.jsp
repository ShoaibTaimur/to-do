<%@ page import="java.util.List" %>
<%@ page import="com.todo.model.Task" %>
<%@ page import="com.todo.model.TaskDAO" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    List<Task> tasks = TaskDAO.getAllTasks();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>To-Do App - Task List</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f5f5f5;
            margin: 0;
            padding: 40px;
        }

        .container {
            max-width: 800px;
            margin: 0 auto;
            background: #fff;
            padding: 24px;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 16px;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 10px;
            text-align: left;
        }

        th {
            background: #f0f0f0;
        }

        .done {
            text-decoration: line-through;
            color: #777;
        }

        .actions form {
            display: inline;
            margin-right: 6px;
        }

        button {
            border: none;
            border-radius: 4px;
            padding: 6px 10px;
            cursor: pointer;
            color: #fff;
        }

        .complete-btn {
            background: #28a745;
        }

        .delete-btn {
            background: #dc3545;
        }

        .top-links {
            margin-bottom: 10px;
        }

        .top-links a {
            text-decoration: none;
            color: #2c7be5;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>Task List</h2>

    <div class="top-links">
        <a href="<%= request.getContextPath() %>/index.jsp">+ Add New Task</a>
    </div>

    <table>
        <thead>
        <tr>
            <th>ID</th>
            <th>Title</th>
            <th>Status</th>
            <th>Action</th>
        </tr>
        </thead>
        <tbody>
        <% if (tasks.isEmpty()) { %>
            <tr>
                <td colspan="4">No tasks found.</td>
            </tr>
        <% } else { %>
            <% for (Task task : tasks) { %>
                <tr>
                    <td><%= task.getId() %></td>
                    <td class="<%= "done".equals(task.getStatus()) ? "done" : "" %>">
                        <%= task.getTitle() %>
                    </td>
                    <td><%= task.getStatus() %></td>
                    <td class="actions">
                        <% if (!"done".equals(task.getStatus())) { %>
                            <form method="post" action="<%= request.getContextPath() %>/updateTask">
                                <input type="hidden" name="id" value="<%= task.getId() %>">
                                <button class="complete-btn" type="submit">Mark Complete</button>
                            </form>
                        <% } %>

                        <form method="post" action="<%= request.getContextPath() %>/deleteTask">
                            <input type="hidden" name="id" value="<%= task.getId() %>">
                            <button class="delete-btn" type="submit">Delete</button>
                        </form>
                    </td>
                </tr>
            <% } %>
        <% } %>
        </tbody>
    </table>
</div>
</body>
</html>
