<%-- 
    Document   : dashboard
    Created on : May 23, 2026, 2:10:08 PM
    Author     : Acer
--%>

<%@ page import="java.util.List" %>
<%@ page import="com.todo.model.Task" %>

<!DOCTYPE html>
<html>
<head>

    <title>Dashboard</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <!-- Bootstrap Icons -->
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
        To-Do List
    </div>
    <a href="dashboard" class="active-menu">
        <i class="bi bi-grid"></i>
        Dashboard
    </a>

    <a href="tasks">
        <i class="bi bi-list-check"></i>
        Semua Task
    </a>

    <a href="tambah-tasks.jsp">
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
        <h4 class="fw-bold">Dashboard</h4>
        <a href="profile.jsp" class="profile-link">

    <span>
        <%= session.getAttribute("username") %>
    </span>

    <i class="bi bi-person-circle"></i>

</a>

    </div>

    <!-- CARD DASHBOARD -->

    <div class="row g-4">

        <!-- TOTAL TASK -->

        <div class="col-md-3">
            <div class="dashboard-card card-total">
                <h1>
                    <i class="bi bi-card-checklist"></i>
                </h1>
                <p>Total Task</p>
                <h2>
                    <%= request.getAttribute("totalTask") %>
                </h2>
            </div>

        </div>

        <!-- PENDING -->

        <div class="col-md-3">
            <div class="dashboard-card card-pending">
                <h1>
                    <i class="bi bi-clock-history"></i>
                </h1>
                <p>Pending</p>
                <h2> <%= request.getAttribute("pendingTask") %></h2>
            </div>
        </div>

        <!-- SELESAI -->
        <div class="col-md-3">
            <div class="dashboard-card card-selesai">
                <h1>
                    <i class="bi bi-check-circle"></i>
                </h1>
                <p>Selesai</p>
                <h2><%= request.getAttribute("selesaiTask") %></h2>
            </div>
        </div>

        <!-- DEADLINE -->
        <div class="col-md-3">
            <div class="dashboard-card card-deadline">
                <h1>
                    <i class="bi bi-calendar-event"></i>
                </h1>
                <p>Deadline Hari Ini</p>
                <h2><%= request.getAttribute("deadlineToday") %></h2>
            </div>
        </div>
    </div>

    <!-- TABLE TASK -->

   <div class="task-container mt-4">

    <div class="d-flex justify-content-between align-items-center mb-3">

        <h4 class="fw-bold mb-0">
            Task Terbaru
        </h4>

        <div class="d-flex gap-2">
            <a href="tasks"
               class="btn btn-ungu btn-sm">
                   Lihat Semua
            </a>
            
            <a href="tambah-task.jsp"
               class="btn btn-ungu btn-sm">

                <i class="bi bi-plus-lg"></i>
                Tambah Task

            </a>
        </div>

    </div>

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

</body>
</html>