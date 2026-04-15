# Simple JSP + Servlet + JDBC To-Do App

A beginner-friendly Java web application for managing tasks. The project uses JSP for the UI, Servlets for request handling, JDBC for database operations, and Oracle Database for storing tasks.

## Project Showcase

### Features
- Add a new task.
- View all tasks in a table.
- Mark pending tasks as completed.
- Delete tasks.
- Show completed tasks with line-through styling.
- Reset task IDs back to `1` when all tasks are deleted.

### Tech Stack
- Java
- JSP
- Jakarta Servlets
- JDBC
- Oracle Database
- Apache Tomcat
- Docker

### Screenshots

#### Add Task Page
![Add Task Page](Screenshots/Add_Task.png)

#### Task List Page
![Task List Page](Screenshots/Task_list.png)

#### Task Added in List
![Task Added in List](Screenshots/Task_added_list.png)

## Project Structure

```text
.
├── Dockerfile
├── docker-compose.yml
├── run-docker.sh
├── ojdbc17.jar
├── sql
│   └── oracle_tasks.sql
├── src
│   └── main
│       ├── java
│       │   └── com
│       │       └── todo
│       │           ├── controller
│       │           │   ├── AddTaskServlet.java
│       │           │   ├── DeleteTaskServlet.java
│       │           │   └── UpdateTaskServlet.java
│       │           ├── model
│       │           │   ├── Task.java
│       │           │   └── TaskDAO.java
│       │           └── util
│       │               └── DBConnection.java
│       └── webapp
│           ├── index.jsp
│           ├── list.jsp
│           └── WEB-INF
│               └── web.xml
└── Screenshots
    ├── Add_Task.png
    ├── Task_added_list.png
    └── Task_list.png
```

## What Each File Does

### `sql/oracle_tasks.sql`
Creates and prepares the Oracle database table used by the app.

It creates the `tasks` table with:
- `id`: identity primary key
- `title`: task title
- `status`: task state, either `pending` or `done`

It also inserts sample data when the table is empty.

### `src/main/java/com/todo/util/DBConnection.java`
Handles the database connection.

This file:
- Loads the Oracle JDBC driver.
- Reads database connection values from environment variables.
- Provides the `getConnection()` method.

Other Java files use this class when they need to connect to Oracle.

### `src/main/java/com/todo/model/Task.java`
Represents a single task as a Java object.

It contains:
- `id`
- `title`
- `status`
- Constructors
- Getter and setter methods

Each row from the `tasks` database table can be converted into a `Task` object.

### `src/main/java/com/todo/model/TaskDAO.java`
Contains all database operations for tasks.

DAO means Data Access Object. This file keeps SQL code separate from servlet and JSP code.

It handles:
- Adding a task
- Reading all tasks
- Marking a task as done
- Deleting a task
- Resetting the identity counter when the table becomes empty

### `src/main/java/com/todo/controller/AddTaskServlet.java`
Handles the add-task form submission.

It:
- Listens on `/addTask`
- Reads the task title from `index.jsp`
- Calls `TaskDAO.addTask(title)`
- Redirects the user to `list.jsp`

### `src/main/java/com/todo/controller/UpdateTaskServlet.java`
Handles marking a task as completed.

It:
- Listens on `/updateTask`
- Reads the task ID from `list.jsp`
- Calls `TaskDAO.markTaskDone(id)`
- Redirects the user back to `list.jsp`

### `src/main/java/com/todo/controller/DeleteTaskServlet.java`
Handles deleting a task.

It:
- Listens on `/deleteTask`
- Reads the task ID from `list.jsp`
- Calls `TaskDAO.deleteTask(id)`
- Redirects the user back to `list.jsp`

### `src/main/webapp/index.jsp`
The page used to add a new task.

It contains:
- A text input for the task title
- An Add Task button
- A link to view all tasks

The form submits data to `/addTask`.

### `src/main/webapp/list.jsp`
The page used to display all tasks.

It:
- Loads tasks using `TaskDAO.getAllTasks()`
- Displays tasks in a table
- Shows task ID, title, and status
- Adds line-through styling for completed tasks
- Provides buttons to mark tasks complete or delete them

### `src/main/webapp/WEB-INF/web.xml`
The web application configuration file.

It:
- Defines the app as a Jakarta web application.
- Sets `index.jsp` as the welcome page.

### `Dockerfile`
Builds the Tomcat application image.

It:
- Uses Tomcat with JDK
- Copies JSP files into Tomcat
- Copies Java source files
- Copies the Oracle JDBC jar
- Compiles the Java classes
- Starts Tomcat

### `docker-compose.yml`
Defines the Oracle and app services for Docker Compose.

It describes:
- Oracle database container
- Database initialization step
- Tomcat app container
- Environment variables used by the app

### `run-docker.sh`
Runs the full project using plain Docker commands.

It:
- Creates the Docker network
- Starts Oracle
- Runs the SQL setup script
- Builds the app image
- Starts the Tomcat container

