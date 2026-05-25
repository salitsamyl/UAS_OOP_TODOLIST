<%-- 
    Document   : edit-task.jsp
    Created on : May 24, 2026, 12:07:36 AM
    Author     : Acer
--%>

<%@ page import="com.todo.dao.TaskDAO" %>
<%@ page import="com.todo.model.Task" %>

<%
    int id =
    Integer.parseInt(request.getParameter("id"));

    TaskDAO dao = new TaskDAO();

    Task task = dao.getTaskById(id);
%>

<!DOCTYPE html>
<html>
<head>

    <title>Edit Task</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

</head>

<body class="container mt-5">

<h2 class="mb-4">Edit Task</h2>

<form action="updateTask" method="post">

    <input type="hidden"
           name="id"
           value="<%= task.getId() %>">

    <div class="mb-3">

        <label>Judul Task</label>

        <input type="text"
               name="judul"
               class="form-control"
               value="<%= task.getJudul() %>">

    </div>

    <div class="mb-3">

        <label>Deadline</label>

        <input type="date"
               name="deadline"
               class="form-control"
               value="<%= task.getDeadline() %>">

    </div>

    <div class="mb-3">

        <label>Status</label>

        <select name="status"
                class="form-control">

            <option value="Pending">
                Pending
            </option>

            <option value="Selesai">
                Selesai
            </option>

        </select>

    </div>

    <button type="submit"
            class="btn btn-primary">

        Update Task

    </button>

</form>

</body>
</html>