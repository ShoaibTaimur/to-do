<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
  <head>
    <meta charset="UTF-8" />
    <title>To-Do App - Add Task</title>
    <style>
      body {
        font-family: Arial, sans-serif;
        background: #f5f5f5;
        margin: 0;
        padding: 40px;
      }

      .container {
        max-width: 500px;
        margin: 0 auto;
        background: #fff;
        padding: 24px;
        border-radius: 8px;
        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
      }

      h2 {
        margin-top: 0;
      }

      input[type="text"] {
        width: 100%;
        padding: 10px;
        margin-bottom: 12px;
        border: 1px solid #ccc;
        border-radius: 4px;
        box-sizing: border-box;
      }

      button {
        padding: 10px 16px;
        border: none;
        background: #2c7be5;
        color: white;
        border-radius: 4px;
        cursor: pointer;
      }

      a {
        margin-left: 12px;
        text-decoration: none;
        color: #2c7be5;
      }
    </style>
  </head>
  <body>
    <div class="container">
      <h2>Add Task</h2>

      <form method="post" action="<%= request.getContextPath() %>/addTask">
        <input
          type="text"
          name="title"
          placeholder="Enter task title"
          required
        />
        <button type="submit">Add Task</button>
        <a href="<%= request.getContextPath() %>/list.jsp">View Tasks</a>
      </form>
    </div>
  </body>
</html>
