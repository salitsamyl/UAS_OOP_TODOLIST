<%-- 
    Document   : dashboard
    Created on : May 23, 2026, 2:10:08 PM
    Author     : Acer
--%>

<%@ page import="java.util.List" %>
<%@ page import="com.todo.model.Task" %>
<%@ page import="com.todo.model.User" %>

<%
    User user = (User) session.getAttribute("user");
%>

<!DOCTYPE html>
<html>
<head>

    <title>Dashboard</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <link rel="stylesheet"
          href="css/style.css">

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

        /* --- MODAL DELETE TASK --- */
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

        /* --- KODE CSS MODAL LOGOUT DIJADIKAN SATU DI SINI --- */
        .modal-content-custom {
            border: none !important;
            border-radius: 16px !important;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1) !important;
        }
        .modal-animated-icon {
            font-size: 56px;
            color: #ef4444;
            animation: pulseIcon 1.5s infinite;
            display: inline-block;
            margin-bottom: 12px;
        }
        @keyframes pulseIcon {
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
        .btn-modal-confirm {
            background-color: #ef4444 !important;
            color: #ffffff !important;
            border: none !important;
            font-weight: 600 !important;
            padding: 10px 24px !important;
            border-radius: 8px !important;
            transition: 0.2s !important;
            text-decoration: none !important;
        }
        .btn-modal-confirm:hover {
            background-color: #dc2626 !important;
            box-shadow: 0 4px 12px rgba(239, 68, 68, 0.2) !important;
            color: #ffffff !important;
        }

        /* --- SINKRONISASI TOMBOL KELAS BAWAAN --- */
        .btn-modal-delete {
            background-color: #dc2626;
            color: #ffffff;
            border: none;
            font-weight: 600;
            padding: 10px 24px;
            border-radius: 8px;
            transition: 0.2s;
            text-decoration: none;
        }
        .btn-modal-delete:hover {
            background-color: #b91c1c;
            color: #ffffff;
            box-shadow: 0 4px 12px rgba(220, 38, 38, 0.2);
        }
    </style>

</head>

<body>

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

    <a href="tambah-task.jsp">
        <i class="bi bi-plus-circle"></i>
        Tambah Task
    </a>

    <a href="profile.jsp">
        <i class="bi bi-person"></i>
        Profile
    </a>

     <a href="#"
        class="logout-menu"
        data-bs-toggle="modal"
        data-bs-target="#logoutModal">
         <i class="bi bi-box-arrow-right"></i>
         Logout
     </a>

</div>

<div class="main-content">

    <div class="top-navbar">
        <h4 class="fw-bold">Dashboard</h4>
        <a href="profile.jsp" class="profile-link">
            <span><%= user.getUsername() %></span>
            <i class="bi bi-person-circle"></i>
        </a>
    </div>

    <div class="row g-4">
        <div class="col-md-3">
            <div class="dashboard-card card-total">
                <h1><i class="bi bi-card-checklist"></i></h1>
                <p>Total Task</p>
                <h2><%= request.getAttribute("totalTask") %></h2>
            </div>
        </div>

        <div class="col-md-3">
            <div class="dashboard-card card-pending">
                <h1><i class="bi bi-clock-history"></i></h1>
                <p>Pending</p>
                <h2><%= request.getAttribute("pendingTask") %></h2>
            </div>
        </div>

        <div class="col-md-3">
            <div class="dashboard-card card-selesai">
                <h1><i class="bi bi-check-circle"></i></h1>
                <p>Selesai</p>
                <h2><%= request.getAttribute("selesaiTask") %></h2>
            </div>
        </div>

        <div class="col-md-3">
            <div class="dashboard-card card-deadline">
                <h1><i class="bi bi-calendar-event"></i></h1>
                <p>Deadline Hari Ini</p>
                <h2><%= request.getAttribute("deadlineToday") %></h2>
            </div>
        </div>
    </div>

    <div class="task-container mt-4">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h4 class="fw-bold mb-0">Task Terbaru</h4>
            <div class="d-flex gap-2">
                <a href="tasks" class="btn btn-ungu btn-sm">Lihat Semua</a>
                <a href="tambah-task.jsp" class="btn btn-ungu btn-sm">
                    <i class="bi bi-plus-lg"></i> Tambah Task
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
                List<Task> tasks = (List<Task>) request.getAttribute("tasks");
                if(tasks != null){
                    int no = 1;
                    for(Task task : tasks){
            %>
            <tr>
                <td><%= no++ %></td>
                <td><%= task.getJudul() %></td>
                <td><%= task.getDeadline() %></td>
                <td>
                <% if(task.getStatus().equals("Pending")){ %>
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
                } 
            %>
            </tbody>
        </table>
    </div>
</div>

<div class="modal fade" id="logoutModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-sm" style="max-width: 380px;">
        <div class="modal-content modal-content-custom p-4">
            <div class="modal-body text-center p-0">
                <div class="modal-animated-icon">
                    <i class="bi bi-exclamation-circle-fill"></i>
                </div>
                <h5 class="fw-bold text-dark mb-2">Yakin ingin keluar?</h5>
                <p class="text-muted small px-3 mb-4">Anda harus memasukkan kembali akun Anda jika ingin mengelola daftar tugas nanti.</p>
                <div class="d-flex justify-content-center gap-2 w-100">
                    <button type="button" class="btn btn-modal-cancel flex-grow-1" data-bs-dismiss="modal">Batal</button>
                    <a href="logout" class="btn btn-modal-confirm flex-grow-1 d-flex align-items-center justify-content-center">Ya, Keluar</a>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>