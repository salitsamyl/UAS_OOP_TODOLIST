<%-- 
    Document   : tambah-task
    Created on : May 22, 2026
    Author     : Acer
--%>

<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="com.todo.model.User" %>
<%
    // Mengambil session user agar nama di navbar atas menjadi dinamis
    User userSession = (User) session.getAttribute("user");
    String namaUser = (userSession != null) ? userSession.getUsername() : "User";
%>
<!DOCTYPE html>
<html>
<head>
    <style>
    /* --- Footer Center Logout Button --- */
        .btn-logout-block {
            background-color: #ffffff;
            color: #ef4444;
            border: 1px solid #e2e8f0;
            padding: 10px 28px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            transition: all 0.2s;
            box-shadow: 0 2px 4px rgba(0,0,0,0.01);
            cursor: pointer;
        }
        .btn-logout-block:hover {
            background-color: #ef4444;
            color: #ffffff;
            border-color: #ef4444;
        }

        /* --- MODAL POP-UP LOGOUT --- */
        .modal-content-custom {
            border: none;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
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
            background-color: #f1f5f9;
            color: #475569;
            border: none;
            font-weight: 600;
            padding: 10px 24px;
            border-radius: 8px;
            transition: 0.2s;
        }
        .btn-modal-cancel:hover {
            background-color: #e2e8f0;
            color: #334155;
        }
        .btn-modal-confirm {
            background-color: #ef4444;
            color: #ffffff;
            border: none;
            font-weight: 600;
            padding: 10px 24px;
            border-radius: 8px;
            transition: 0.2s;
        }
        .btn-modal-confirm:hover {
            background-color: #dc2626;
            box-shadow: 0 4px 12px rgba(239, 68, 68, 0.2);
        }
</style>
        
    <meta charset="UTF-8">
    <title>Tambah Task</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="css/style.css">
</head>

<body>

<div class="sidebar">

    <div class="logo">
        To-Do List
    </div>

    <a href="dashboard">
        <i class="bi bi-grid"></i>
        Dashboard
    </a>

    <a href="tasks">
        <i class="bi bi-list-check"></i>
        Semua Task
    </a>

    <a href="tambah-task.jsp" class="active-menu">
        <i class="bi bi-plus-circle"></i>
        Tambah Task
    </a>

    <a href="profile">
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

        <h4 class="fw-bold mb-0">Tambah Data Task</h4>

        <a href="profile.jsp" class="profile-link">
            <span>
                <%= namaUser %>
            </span>
            <i class="bi bi-person-circle"></i>
        </a>

    </div>

    <div class="task-container">

        <%
        String error = (String) session.getAttribute("error");

        if(error != null){
        %>

        <div class="alert alert-danger alert-dismissible fade show">

            <%= error %>

            <button type="button"
                    class="btn-close"
                    data-bs-dismiss="alert">
            </button>

        </div>

        <%
            session.removeAttribute("error");
        }
        %>

        <form action="tasks"
              method="post"
              class="needs-validation"
              novalidate>

            <div class="mb-3">

                <label class="form-label">
                    Judul Task
                </label>

                <input type="text"
                       name="judul"
                       class="form-control"
                       placeholder="Masukkan judul task"
                       required>

                <div class="invalid-feedback">
                    Judul task wajib diisi!
                </div>

            </div>

            <div class="mb-3">

                <label class="form-label">
                    Deadline
                </label>

                <input type="date"
                       name="deadline"
                       class="form-control"
                       required>

                <div class="invalid-feedback">
                    Deadline wajib dipilih!
                </div>

            </div>

            <div class="mb-4">

                <label class="form-label">
                    Status
                </label>

                <select name="status"
                        class="form-select"
                        required>

                    <option value="">
                        -- Pilih Status --
                    </option>

                    <option value="Pending">
                        Pending
                    </option>

                    <option value="Selesai">
                        Selesai
                    </option>

                </select>

                <div class="invalid-feedback">
                    Status wajib dipilih!
                </div>

            </div>

            <button type="submit"
                    class="btn btn-ungu">

                <i class="bi bi-save"></i>
                Simpan Task

            </button>

            <a href="tasks"
               class="btn btn-secondary">

                Kembali

            </a>

        </form>

    </div>

</div>

<div class="modal fade" id="logoutModal" tabindex="-1" aria-labelledby="logoutModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-sm" style="max-width: 380px;">
        <div class="modal-content modal-content-custom p-4">
            <div class="modal-body text-center p-0">
                <div class="modal-animated-icon">
                    <i class="bi bi-exclamation-circle-fill"></i>
                </div>
                <h5 class="fw-bold text-dark mb-2" id="logoutModalLabel">Yakin ingin keluar?</h5>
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

<script>
(() => {
    'use strict'

    const forms = document.querySelectorAll('.needs-validation')

    Array.from(forms).forEach(form => {
        form.addEventListener('submit', event => {
            if (!form.checkValidity()) {
                event.preventDefault()
                event.stopPropagation()
            }

            form.classList.add('was-validated')
        }, false)
    })
})()
</script>

</body>
</html>