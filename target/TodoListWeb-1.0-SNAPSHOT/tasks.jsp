<%-- 
    Document   : tasks
    Created on : May 22, 2026, 10:35:26 AM
    Author     : Acer
--%>

<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.todo.model.Task" %>
<%@ page import="com.todo.model.User" %>

<%
    User user = (User) session.getAttribute("user");
%>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Semua Task</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="css/style.css">

    <style>
        /* --- SIDEBAR CONFIG --- */
        .sidebar {
            display: flex;
            flex-direction: column;
            height: 100vh; 
        }
        
        .sidebar .logout-menu {
            margin-top: auto; 
            margin-bottom: 20px; 
        }

        /* --- MODAL DELETE TASK & CONFIG LOGOUT WARNA MERAH --- */
        .modal-content-delete {
            border: none;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }
        .delete-animated-icon {
            font-size: 56px;
            color: #dc2626;
            animation: pulseDeleteIcon 1.5s infinite;
            display: inline-block;
            margin-bottom: 12px;
        }
        @keyframes pulseDeleteIcon {
            0% { transform: scale(1); }
            50% { transform: scale(1.12); }
            100% { transform: scale(1); }
        }
        .btn-modal-cancel {
            background-color: #f1f5f9 !important;
            color: #475569 !important;
            border: none !important;
            font-weight: 600 !important;
            padding: 10px 24px !important;
            border-radius: 8px !important;
            transition: 0.2s !important;
        }
        .btn-modal-cancel:hover {
            background-color: #e2e8f0 !important;
            color: #334155 !important;
        }
        .btn-modal-delete {
            background-color: #dc2626 !important;
            color: #ffffff !important;
            border: none !important;
            font-weight: 600 !important;
            padding: 10px 24px !important;
            border-radius: 8px !important;
            transition: 0.2s !important;
            text-decoration: none !important;
        }
        .btn-modal-delete:hover {
            background-color: #b91c1c !important;
            color: #ffffff !important;
            box-shadow: 0 4px 12px rgba(220, 38, 38, 0.2) !important;
        }

        /* --- INTEGRASI CSS POP-UP LOGOUT MERAH --- */
        .modal-content-custom {
            border: none !important;
            border-radius: 16px !important;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1) !important;
        }
        .modal-animated-icon-red {
            font-size: 56px;
            color: #ef4444;
            animation: pulseIconRed 1.5s infinite;
            display: inline-block;
            margin-bottom: 12px;
        }
        @keyframes pulseIconRed {
            0% { transform: scale(1); }
            50% { transform: scale(1.12); }
            100% { transform: scale(1); }
        }
    </style>
</head>

<body>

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

    <a href="profile.jsp">
        <i class="bi bi-person"></i>
        Profile
    </a>

    <a href="#" class="logout-menu" data-bs-toggle="modal" data-bs-target="#logoutModal">
        <i class="bi bi-box-arrow-right"></i>
        Logout
    </a>
</div>

<div class="main-content">
    <div class="top-navbar">
        <div class="d-flex align-items-center gap-3">
            <h4 class="fw-bold mb-0">Semua Task</h4>
        </div>

        <a href="profile.jsp" class="profile-link">
            <span>
                <%= user.getUsername() %>
            </span>
            <i class="bi bi-person-circle"></i>
        </a>
    </div>

    <div class="task-container">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <form action="tasks" method="get" class="d-flex gap-2">

                <input type="text"
                       name="keyword"
                       class="form-control"
                       placeholder="Cari task..."
                       style="width:220px;"
                       value="<%= request.getParameter("keyword") != null ? request.getParameter("keyword") : "" %>">

                <select name="status" class="form-select" style="width:160px;">
                    <option value="" <%= request.getParameter("status") == null || request.getParameter("status").equals("") ? "selected" : "" %>>
                        Semua Status
                    </option>
                    <option value="Pending" <%= "Pending".equals(request.getParameter("status")) ? "selected" : "" %>>
                        Pending
                    </option>
                    <option value="Selesai" <%= "Selesai".equals(request.getParameter("status")) ? "selected" : "" %>>
                        Selesai
                    </option>
                </select>

                <button type="submit" class="btn btn-ungu btn-sm">Cari</button>
            </form>

            <a href="tambah-task.jsp" class="btn btn-ungu btn-sm">
                <i class="bi bi-plus-lg"></i> Tambah Task
            </a>
        </div>

        <div class="table-responsive">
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
                    List<Task> tasks = (List<Task>) request.getAttribute("tasks");
                    if(tasks != null && !tasks.isEmpty()){
                        int no = 1;
                        for(Task task : tasks){
                %>
                <tr>
                    <td><%= no++ %></td>
                    <td><%= task.getJudul() %></td>
                    <td><%= task.getDeadline() %></td>
                    <td>
                    <% if("Pending".equalsIgnoreCase(task.getStatus())){ %>
                        <span class="badge-pending">Pending</span>
                    <% } else { %>
                        <span class="badge-selesai">Selesai</span>
                    <% } %>
                    </td>
                    <td>
                        <button type="button"
                                class="btn btn-primary btn-sm"
                                data-bs-toggle="modal"
                                data-bs-target="#editModal<%= task.getId() %>">
                            <i class="bi bi-pencil-square"></i>
                        </button>
                        <button type="button"
                                class="btn btn-danger btn-sm"
                                data-bs-toggle="modal"
                                data-bs-target="#deleteModal<%= task.getId() %>">
                            <i class="bi bi-trash"></i>
                        </button>
                    </td>
                </tr>

                <div class="modal fade" id="editModal<%= task.getId() %>" tabindex="-1" aria-hidden="true">
                    <div class="modal-dialog modal-dialog-centered">
                        <div class="modal-content custom-modal">
                            <div class="modal-header" style="background:#eef2ff; border-bottom:1px solid #dbeafe; padding:18px 24px;">
                                <h5 class="modal-title" style="font-size:22px; font-weight:700;">Edit Task</h5>
                                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                            </div>
                            <form action="updateTask" method="post">
                                <div class="modal-body">
                                     <input type="hidden" name="source" value="tasks">
                                     <input type="hidden" name="id" value="<%= task.getId() %>">
                                    <div class="mb-3">
                                        <label class="form-label">Judul Task</label>
                                        <input type="text" name="judul" class="form-control" value="<%= task.getJudul() %>" required>
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Deadline</label>
                                        <input type="date" name="deadline" class="form-control" value="<%= task.getDeadline() %>" required>
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Status</label>
                                        <select name="status" class="form-select">
                                            <option value="Pending" <%= task.getStatus().equals("Pending") ? "selected" : "" %>>Pending</option>
                                            <option value="Selesai" <%= task.getStatus().equals("Selesai") ? "selected" : "" %>>Selesai</option>
                                        </select>
                                    </div>
                                </div>
                                <div class="modal-footer">
                                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Batal</button>
                                    <button type="submit" class="btn btn-primary">Simpan</button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>

                <div class="modal fade" id="deleteModal<%= task.getId() %>" tabindex="-1" aria-hidden="true">
                    <div class="modal-dialog modal-dialog-centered" style="max-width: 380px;">
                        <div class="modal-content modal-content-delete p-4">
                            <div class="modal-body text-center p-0">
                                <div class="delete-animated-icon">
                                    <i class="bi bi-trash3-fill"></i>
                                </div>
                                <h5 class="fw-bold text-dark mb-2">Hapus Task Ini?</h5>
                                <p class="text-muted small px-2 mb-4">Apakah Anda yakin ingin menghapus task <strong>"<%= task.getJudul() %>"</strong>?</p>
                                <div class="d-flex justify-content-center gap-2 w-100">
                                    <button type="button" class="btn btn-modal-cancel flex-grow-1" data-bs-dismiss="modal">Batal</button>
                                    <a href="deleteTask?id=<%= task.getId() %>" class="btn btn-modal-delete flex-grow-1 d-flex align-items-center justify-content-center">Ya, Hapus</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <% 
                        }
                    } else { 
                %>
                <tr>
                    <td colspan="5" class="text-muted py-4">Tidak ada data task ditemukan.</td>
                </tr>
                <% } %>
                </tbody>
            </table>
        </div>
    </div>
</div>

<%
    String success = (String) session.getAttribute("success");
    if(success != null) {
%>
<div class="modal fade" id="successModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static" data-bs-keyboard="false">
    <div class="modal-dialog modal-dialog-centered" style="max-width: 380px;">
        <div class="modal-content p-4 text-center" style="border: none !important; border-radius: 16px !important; background-color: #ffffff !important;">
            <div class="modal-body p-0">
                <div class="mb-3" style="animation: scaleInSuccess 0.5s cubic-bezier(0.175, 0.885, 0.32, 1.275);">
                    <i class="bi bi-check-circle-fill" style="font-size: 64px !important; color: #22c55e !important; display: inline-block;"></i>
                </div>
                <h5 class="fw-bold text-dark mb-2">Berhasil!</h5>
                <p class="text-muted small px-2 mb-4"><%= success %></p>
                <div class="w-100">
                    <button type="button" data-bs-dismiss="modal" 
                            style="display: block !important; width: 100% !important; background: linear-gradient(95deg, #6d5dfc, #7c6cff) !important; color: #ffffff !important; border: none !important; font-weight: 600 !important; padding: 12px 24px !important; border-radius: 12px !important; font-size: 15px !important; box-shadow: 0 6px 16px rgba(109, 93, 252, 0.25) !important; cursor: pointer !important;">
                        Oke
                    </button>
                </div>
            </div>
        </div>
    </div>
</div>
<%
        session.removeAttribute("success");
    }
%>

<div class="modal fade" id="logoutModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered" style="max-width: 380px;">
        <div class="modal-content modal-content-custom p-4 text-center">
            <div class="modal-body p-0">
                <div class="modal-animated-icon-red">
                    <i class="bi bi-exclamation-circle-fill"></i>
                </div>
                <h5 class="fw-bold text-dark mb-2">Yakin ingin keluar?</h5>
                <p class="text-muted small px-3 mb-4">Sesi Anda akan berakhir dan Anda harus masuk kembali untuk mengelola task.</p>
                <div class="d-flex justify-content-center gap-2 w-100">
                    <button type="button" class="btn btn-modal-cancel flex-grow-1" data-bs-dismiss="modal">Batal</button>
                    <a href="logout" class="btn btn-modal-delete flex-grow-1 d-flex align-items-center justify-content-center">Ya, Keluar</a>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
    document.addEventListener("DOMContentLoaded", function() {
        var successModalEl = document.getElementById('successModal');
        if(successModalEl) {
            var modalInstance = new bootstrap.Modal(successModalEl);
            modalInstance.show();
        }
    });
</script>

</body>
</html>