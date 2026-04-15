# Simple JSP + Servlet + JDBC To-Do App (Oracle)

This is a beginner-friendly Java web application using:
- JSP (View)
- Servlets (Controller)
- JDBC (Database access)
- Oracle Database

## Features
- Add a task (title only)
- View all tasks in a table
- Mark task as completed
- Delete a task
- Completed tasks shown with line-through styling

## Screenshots

### Add Task Page
![Add Task Page](Screenshots/Add_Task.png)

### Task List Page
![Task List Page](Screenshots/Task_list.png)

### Task Added in List
![Task Added in List](Screenshots/Task_added_list.png)

## Project Structure
- `src/main/webapp/index.jsp`
- `src/main/webapp/list.jsp`
- `src/main/java/com/todo/controller/AddTaskServlet.java`
- `src/main/java/com/todo/controller/UpdateTaskServlet.java`
- `src/main/java/com/todo/controller/DeleteTaskServlet.java`
- `src/main/java/com/todo/util/DBConnection.java`
- `src/main/java/com/todo/model/Task.java`
- `src/main/java/com/todo/model/TaskDAO.java`
- `sql/oracle_tasks.sql`

## File-by-File Explanation

### `sql/oracle_tasks.sql`
This file prepares the Oracle database table used by the app.

What it does:
- Creates the `tasks` table if it does not already exist.
- Adds an `id` column as an Oracle identity primary key.
- Adds a `title` column to store the task name.
- Adds a `status` column to store whether the task is `pending` or `done`.
- Adds a check constraint so only `pending` or `done` can be stored in `status`.
- Inserts two sample tasks only when the table is empty.
- Uses `COMMIT` so the table/data changes are saved.

Role in the app:
- This is the database setup file.
- Without this table, the Java code cannot add, read, update, or delete tasks.

### `src/main/java/com/todo/util/DBConnection.java`
This file is responsible for connecting the Java app to Oracle.

What it does:
- Loads the Oracle JDBC driver.
- Stores the database URL, username, and password.
- Reads database settings from environment variables when available:
  - `TODO_DB_URL`
  - `TODO_DB_USERNAME`
  - `TODO_DB_PASSWORD`
- Provides a reusable `getConnection()` method.

Role in the app:
- It is the shared database connection helper.
- `TaskDAO.java` calls this class whenever it needs to talk to Oracle.

### `src/main/java/com/todo/model/Task.java`
This file represents one task as a Java object.

What it contains:
- `id`
- `title`
- `status`
- Constructors
- Getter and setter methods

Role in the app:
- It is the model class for task data.
- When tasks are loaded from Oracle, each row becomes a `Task` object.
- `list.jsp` uses these `Task` objects to display task information in the table.

### `src/main/java/com/todo/model/TaskDAO.java`
This file contains the database logic for tasks.

DAO means Data Access Object. Its job is to keep SQL/database code in one place.

What it does:
- `addTask(String title)`
  - Inserts a new task into the `tasks` table with status `pending`.
- `getAllTasks()`
  - Reads all tasks from Oracle.
  - Converts each database row into a `Task` object.
  - Returns a `List<Task>` for the JSP page to display.
- `markTaskDone(int id)`
  - Updates a task status from `pending` to `done`.
- `deleteTask(int id)`
  - Deletes one task by ID.
  - If the table becomes empty, resets the identity counter so the next task starts from ID `1`.

Role in the app:
- It is the bridge between Java code and the Oracle database.
- Servlets and JSP pages should not write SQL directly when this DAO can handle it.

### `src/main/java/com/todo/controller/AddTaskServlet.java`
This servlet handles adding a new task.

What it does:
- Listens at the URL path `/addTask`.
- Receives the form submission from `index.jsp`.
- Reads the `title` input from the request.
- Trims extra spaces.
- If the title is not empty, calls `TaskDAO.addTask(title)`.
- Redirects the user to `list.jsp`.

Role in the app:
- It is the controller for the "Add Task" action.
- It connects the add-task form to the database insert logic.

### `src/main/java/com/todo/controller/UpdateTaskServlet.java`
This servlet handles marking a task as completed.

What it does:
- Listens at the URL path `/updateTask`.
- Receives the task `id` from the form in `list.jsp`.
- Converts the `id` from text to an integer.
- Calls `TaskDAO.markTaskDone(id)`.
- Redirects the user back to `list.jsp`.
- Ignores invalid IDs safely instead of crashing.

Role in the app:
- It is the controller for the "Mark Complete" action.
- It changes a task status from `pending` to `done`.

### `src/main/java/com/todo/controller/DeleteTaskServlet.java`
This servlet handles deleting a task.

What it does:
- Listens at the URL path `/deleteTask`.
- Receives the task `id` from the form in `list.jsp`.
- Converts the `id` from text to an integer.
- Calls `TaskDAO.deleteTask(id)`.
- Redirects the user back to `list.jsp`.
- Ignores invalid IDs safely instead of crashing.

Role in the app:
- It is the controller for the "Delete" action.
- It removes the selected task from the database.

### `src/main/webapp/index.jsp`
This is the first page of the web app.

What it does:
- Shows a simple form where the user can type a task title.
- Sends the form using `POST` to `/addTask`.
- Provides a "View Tasks" link to `list.jsp`.
- Uses `request.getContextPath()` so links work even if the app context path changes.

Role in the app:
- It is the add-task view.
- The user starts here when creating a new task.

### `src/main/webapp/list.jsp`
This page displays all tasks.

What it does:
- Imports `Task` and `TaskDAO`.
- Calls `TaskDAO.getAllTasks()` to load tasks from Oracle.
- Displays the tasks in an HTML table.
- Shows each task's ID, title, and status.
- Adds line-through styling when a task status is `done`.
- Shows a "Mark Complete" button only for pending tasks.
- Shows a "Delete" button for every task.
- Sends update requests to `/updateTask`.
- Sends delete requests to `/deleteTask`.

Role in the app:
- It is the task-list view.
- It shows database data to the user and provides buttons for update/delete actions.

### `src/main/webapp/WEB-INF/web.xml`
This is the web application configuration file.

What it does:
- Defines the app as a Jakarta web application.
- Sets `index.jsp` as the welcome page.

Role in the app:
- It tells Tomcat which page to open first when the user visits the app root.

### `Dockerfile`
This file builds the Tomcat web app image.

What it does:
- Uses Tomcat 10 with JDK 21.
- Copies JSP files into Tomcat.
- Copies Java source files into the image.
- Copies `ojdbc17.jar` into `WEB-INF/lib`.
- Compiles the Java servlet/model classes into `WEB-INF/classes`.
- Starts Tomcat.

Role in the app:
- It makes the project runnable in Docker without manually installing Tomcat.

### `docker-compose.yml`
This file describes the Oracle and app containers for Docker Compose.

What it does:
- Defines an Oracle XE service.
- Defines a one-time Oracle init service to run `oracle_tasks.sql`.
- Defines the Tomcat app service.
- Connects the app to Oracle using environment variables.

Role in the app:
- It is useful if Docker Compose is installed.
- On this machine, `run-docker.sh` is the working startup method because Docker Compose is not installed.

### `run-docker.sh`
This script starts the full project using plain Docker commands.

What it does:
- Creates a Docker network named `todo-net`.
- Starts the Oracle container.
- Waits until Oracle is ready.
- Runs `sql/oracle_tasks.sql`.
- Builds the Tomcat app image.
- Starts the app container.
- Prints the final app URL.

Role in the app:
- It is the easiest way to run the full project on this machine.

## Request Flow

### Add Task Flow
1. User opens `index.jsp`.
2. User submits the task form.
3. Form sends a `POST` request to `/addTask`.
4. `AddTaskServlet.java` receives the title.
5. `AddTaskServlet.java` calls `TaskDAO.addTask(title)`.
6. `TaskDAO.java` uses `DBConnection.java` to connect to Oracle.
7. Oracle inserts the new row into the `tasks` table.
8. User is redirected to `list.jsp`.

### View Tasks Flow
1. User opens `list.jsp`.
2. `list.jsp` calls `TaskDAO.getAllTasks()`.
3. `TaskDAO.java` reads all rows from the `tasks` table.
4. Each row becomes a `Task` object.
5. `list.jsp` loops through the list and displays the tasks in a table.

### Mark Complete Flow
1. User clicks "Mark Complete" on `list.jsp`.
2. Form sends a `POST` request to `/updateTask`.
3. `UpdateTaskServlet.java` receives the task ID.
4. `UpdateTaskServlet.java` calls `TaskDAO.markTaskDone(id)`.
5. Oracle updates the task status to `done`.
6. User is redirected back to `list.jsp`.

### Delete Task Flow
1. User clicks "Delete" on `list.jsp`.
2. Form sends a `POST` request to `/deleteTask`.
3. `DeleteTaskServlet.java` receives the task ID.
4. `DeleteTaskServlet.java` calls `TaskDAO.deleteTask(id)`.
5. Oracle deletes the task row.
6. If the table is empty, the identity counter is reset to start again from `1`.
7. User is redirected back to `list.jsp`.

## Step-by-Step Setup (Install to Run)

## Quick Docker Run
This project can run without installing Maven or Tomcat locally.

Prerequisites:
- Docker is installed and running.
- Port `8080` is free for Tomcat.
- Port `1521` is free for Oracle.
- `ojdbc17.jar` exists in the project root.

Start everything:

```bash
./run-docker.sh
```

Open:

```text
http://localhost:8080/todo-app/
```

What the script does:
- Creates a Docker network named `todo-net`
- Starts Oracle XE in a container named `todo-oracle`
- Creates/uses Oracle user `todo_user` with password `todo_password`
- Runs `sql/oracle_tasks.sql`
- Builds the Tomcat image `todo-app:local`
- Starts the web app container named `todo-app`

Useful commands:

```bash
docker ps
docker logs todo-app
docker logs todo-oracle
docker stop todo-app todo-oracle
docker start todo-oracle todo-app
```

To reset the database completely:

```bash
docker rm -f todo-app todo-oracle
docker volume rm todo-oracle-data
./run-docker.sh
```

### 1. Install Required Software
Install the following tools:
1. Java JDK 17 (or JDK 11+)
2. Apache Tomcat 10.1.x
3. Oracle Database (Oracle XE is fine for practice)
4. Oracle SQL Developer (for running SQL scripts)
5. IDE:
   - IntelliJ IDEA Ultimate, or
   - Eclipse IDE for Enterprise Java

Important:
- This project uses `jakarta.servlet.*` imports, so use Tomcat 10+.

### 2. Create/Import the Web Project
Create a Dynamic Web Project named `todo-app`.

Copy the files from this repository into your project using the same package/folder structure:
- Java files under `src/main/java/com/todo/...`
- JSP files under `src/main/webapp/`
- SQL file under `sql/`

### 3. Setup Oracle Database
1. Open Oracle SQL Developer.
2. Connect to your Oracle database.
3. Run the SQL script:
   - `sql/oracle_tasks.sql`
4. Verify table:
   - `SELECT * FROM tasks;`

### 4. Configure Database Connection
Open:
- `src/main/java/com/todo/util/DBConnection.java`

Update:
- `URL` (example: `jdbc:oracle:thin:@localhost:1521:XE`)
- `USERNAME`
- `PASSWORD`

### 5. Add Oracle JDBC Driver
You must add Oracle JDBC jar (`ojdbc8.jar` or compatible).

Options:
1. Eclipse Dynamic Web Project:
   - Put the jar inside `WEB-INF/lib`
2. IntelliJ:
   - Add jar as project/module dependency

### 6. Configure Tomcat in IDE
1. Add Tomcat 10 server in your IDE.
2. Deploy the `todo-app` project to Tomcat.
3. Start Tomcat.

### 7. Open the Live Website
In browser open:
- `http://localhost:8080/todo-app/index.jsp`

If your context path is different, replace `todo-app` with your project context name.

### 8. Test All Functions
1. Add a task from `index.jsp`.
2. Click "View Tasks" to open `list.jsp`.
3. Click "Mark Complete" for any pending task.
4. Confirm completed task title has line-through style.
5. Click "Delete" to remove a task.

## Troubleshooting
1. `ClassNotFoundException: oracle.jdbc...`
   - Oracle JDBC jar is missing from classpath.
2. Database connection error
   - Check URL, username, password, and Oracle service/port.
3. HTTP 404
   - Check app context path and URL.
4. Servlet mapping not working
   - Confirm servlet paths in forms:
     - `/addTask`
     - `/updateTask`
     - `/deleteTask`

## Oracle SQL (Included)
The script is already provided at:
- `sql/oracle_tasks.sql`

It creates:
- `tasks` table with:
  - `id` (identity primary key)
  - `title` (varchar2)
  - `status` (`pending` / `done`)

## Notes
- No login/authentication included.
- No AJAX or advanced JavaScript used.
- UI uses simple HTML + CSS only.
