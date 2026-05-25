<%-- 
    Document   : tasks
    Created on : May 22, 2026, 10:35:26 AM
    Author     : Acer
--%>

<%@ page import="java.util.List" %>
<%@ page import="com.todo.model.Task" %>

<!DOCTYPE html>
<html>
<head>

    <title>Semua Task</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <!-- Bootstrap Icon -->
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <!-- CSS -->
    <link rel="stylesheet"
          href="css/style.css">

</head>

<body>

<!-- SIDEBAR -->

<div class="sidebar">

    <div class="logo">
        To-Do <span>List</span>
    </div>

    <a href="dashboard">
        <i class="bi bi-grid"></i>
        Dashboard
    </a>

    <a href="tasks" class="active-menu">
        <i class="bi bi-list-check"></i>
        Semua Task
    </a>

    <a href="tambah-task.jsp">
        <i class="bi bi-plus-circle"></i>
        Tambah Task
    </a>

    <a href="#">
        <i class="bi bi-person"></i>
        Profile
    </a>

    <a href="#" class="logout-menu">
        <i class="bi bi-box-arrow-right"></i>
        Logout
    </a>

</div>

<!-- MAIN CONTENT -->

<div class="main-content">

    <!-- NAVBAR -->

    <div class="top-navbar">
        <div class="d-flex align-items-center gap-3">
        
        <h4 class="fw-bold">
            Semua Task
        </h4>
        </div>
        
        <a href="profile.jsp"
           class="profile-link">

            <span>
                <%= session.getAttribute("username") %>
            </span>

            <i class="bi bi-person-circle"></i>

        </a>

    </div>

    <!-- TASK CONTAINER -->

    <div class="task-container">

        <!-- TOP ACTION -->

        <div class="d-flex justify-content-between align-items-center mb-4">

            <!-- SEARCH -->

            <form action="tasks" method="get" class="d-flex gap-2">
                <input type="text"
                       name="keyword"
                       class="form-control"
                       placeholder="Cari task..."
                       style="width:250px;">
                <button type="submit" class="btn btn-ungu btn-sm">Cari</button>

            </form>
            <!-- BUTTON -->

            <a href="tambah-task.jsp"
               class="btn btn-ungu btn-sm">

                <i class="bi bi-plus-lg"></i>
                Tambah Task

            </a>

        </div>

        <!-- TABLE -->

        <table class="table table-hover align-middle text-center custom-table">

            <thead class="table-header">

                <tr>

                    <th>No</th>
                    <th>Judul Task</th>
                    <th>Deadline</th>
                    <th>Status</th>
                    <th>Aksi</th>

                </tr>

            </thead>

            <tbody>

            <%
                List<Task> tasks =
                        (List<Task>) request.getAttribute("tasks");

                if(tasks != null){
                    int no = 1;
                    for(Task task : tasks){
            %>

            <tr>

                <td>
                     <%= no++ %>
                </td>

                <td>
                    <%= task.getJudul() %>
                </td>

                <td>
                    <%= task.getDeadline() %>
                </td>

                <td>

                <%
                    if(task.getStatus().equals("Pending")){
                %>

                    <span class="badge-pending">
                        Pending
                    </span>

                <%
                    } else {
                %>

                    <span class="badge-selesai">
                        Selesai
                    </span>

                <%
                    }
                %>

                </td>

                <td>

                    <a href="edit-task.jsp?id=<%= task.getId() %>"
                       class="btn btn-primary btn-sm">

                        <i class="bi bi-pencil-square"></i>

                    </a>

                    <a href="deleteTask?id=<%= task.getId() %>"
                       class="btn btn-danger btn-sm"
                       onclick="return confirm('Yakin ingin menghapus task ini?')">

                        <i class="bi bi-trash"></i>

                    </a>

                </td>

            </tr>

            <%
                    }
                }
            %>

            </tbody>

        </table>

  

        </div>

    </div>

</div>

</body>
</html>