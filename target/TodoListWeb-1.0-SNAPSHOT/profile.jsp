<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="com.todo.dao.TaskDAO" %>
<%
    // 1. Validasi Sesi User
    HttpSession sesi = request.getSession(false);
    if (sesi == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    com.todo.model.User user = (com.todo.model.User) sesi.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // 2. Ambil ID User yang sedang aktif
    int userId = user.getId();

    // 3. Panggil TaskDAO dengan menyertakan userId agar tidak error 500 lagi
    TaskDAO dao = new TaskDAO();
    
    int totalTask = dao.getTotalTask(userId);
    int pendingTask = dao.getPendingTask(userId);
    int selesaiTask = dao.getSelesaiTask(userId);
%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profile - To-Do List</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link rel="stylesheet" href="css/style.css">
    
    <style>
        /* --- Base & Layout Fix --- */
        body {
            background-color: #f3f4f9;
            font-family: 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;
            margin: 0;
            padding: 0;
            display: flex; 
            min-height: 100vh;
        }

        /* --- Main Content Area Fix --- */
        .main-content {
            flex-grow: 1; 
            padding: 32px 40px;
            overflow-x: hidden;
        }

        /* --- Top Navbar --- */
        .top-navbar {
            background-color: #ffffff;
            border-radius: 12px;
            padding: 14px 24px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 24px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.01);
        }
        .top-navbar h4 {
            margin: 0;
            font-weight: 600;
            color: #1e293b;
        }
        
        /* --- Profile Card Custom Banner --- */
        .profile-card-custom {
            background-color: #ffffff;
            border-radius: 16px;
            overflow: hidden;
            box-shadow: 0 4px 16px rgba(0, 0, 0, 0.02);
            position: relative;
        }
        
        .profile-banner-bg {
            height: 180px;
            background: linear-gradient(135deg, #a29bfe, #6c5ce7);
            position: relative;
            overflow: hidden;
        }
        
        .profile-banner-bg svg {
            position: absolute;
            bottom: -1px;
            left: 0;
            width: 100%;
            height: 80px;
            display: block;
        }

        .profile-body-content {
            padding: 0 40px 32px 40px;
            position: relative;
        }
        .profile-avatar-wrapper {
            margin-top: -60px;
            position: relative;
            z-index: 5;
            display: inline-block;
        }
        .profile-avatar-wrapper img {
            width: 115px;
            height: 115px;
            border-radius: 50%;
            border: 5px solid #ffffff;
            background-color: #ffffff;
            box-shadow: 0 6px 12px rgba(0,0,0,0.08);
        }
        .profile-text-meta {
            margin-top: 12px;
        }
        .profile-text-meta h2 {
            font-size: 24px;
            font-weight: 700;
            color: #1e293b;
            margin: 0 0 4px 0;
        }
        .profile-text-meta p {
            font-size: 14px;
            color: #64748b;
            margin: 0;
        }

        /* --- Stats Row Cards --- */
        .stats-card-box {
            background-color: #ffffff;
            border-radius: 12px;
            padding: 20px 24px;
            display: flex;
            align-items: center;
            gap: 16px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.01);
            border: 1px solid #f1f5f9;
        }
        .stats-icon-square {
            width: 48px;
            height: 48px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
        }
        .purple-theme { background-color: #f0edff; color: #5e4bb6; }
        .green-theme { background-color: #e6f9f0; color: #10b981; }
        .orange-theme { background-color: #fff7ed; color: #f97316; }

        .stats-detail h3 {
            font-size: 24px;
            font-weight: 700;
            color: #1e293b;
            margin: 0;
            line-height: 1.2;
        }
        .stats-detail p {
            font-size: 13px;
            color: #64748b;
            margin: 0;
        }

        /* --- Account Information List --- */
        .info-section-card {
            background-color: #ffffff;
            border-radius: 14px;
            padding: 28px 32px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.01);
            border: 1px solid #f1f5f9;
        }
        .info-section-title {
            font-size: 15px;
            font-weight: 700;
            color: #1e293b;
            margin-bottom: 20px;
        }
        .info-item-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 14px 0;
            border-bottom: 1px solid #f1f5f9;
        }
        .info-item-row:last-child {
            border-bottom: none;
        }
        .info-item-left {
            display: flex;
            align-items: center;
            gap: 16px;
        }
        .info-item-icon {
            font-size: 16px;
            color: #5e4bb6;
            background-color: #f0edff;
            width: 32px;
            height: 32px;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .info-item-label {
            font-size: 14px;
            color: #475569;
            font-weight: 500;
        }
        .info-item-value {
            font-size: 14px;
            color: #1e293b;
            font-weight: 500;
        }
        
        .password-flex-value {
            display: flex;
            align-items: center;
            gap: 16px;
        }
        .btn-action-show {
            background-color: #f0edff;
            border: none;
            color: #5e4bb6;
            padding: 4px 12px;
            border-radius: 6px;
            font-size: 12px;
            font-weight: 600;
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 6px;
            transition: all 0.2s;
        }
        .btn-action-show:hover {
            background-color: #5e4bb6;
            color: #ffffff;
        }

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
    <a href="tambah-task.jsp">
        <i class="bi bi-plus-circle"></i>
        Tambah Task
    </a>
    <a href="profile.jsp" class="active-menu">
        <i class="bi bi-person"></i>
        Profile
    </a>
    <a href="#" class="logout-menu" data-bs-toggle="modal" data-bs-target="#logoutModal">
        <i class="bi bi-box-arrow-right"></i>
        Logout
    </a>
</div>

<div class="main-content">
    
    
    <div class="profile-card-custom">
        <div class="profile-banner-bg">
            <svg viewBox="0 0 1440 320" xmlns="http://www.w3.org/2000/svg" preserveAspectRatio="none">
                <path fill="#ffffff" fill-opacity="1" d="M0,224L48,213.3C96,203,192,181,288,181.3C384,181,480,203,576,224C672,245,768,267,864,250.7C960,235,1056,181,1152,165.3C1248,149,1344,171,1392,181.3L1440,192L1440,320L1392,320C1344,320,1248,320,1152,320C1056,320,960,320,864,320C768,320,672,320,576,320C480,320,384,320,288,320C192,320,96,320,48,320L0,320Z"></path>
            </svg>
        </div>
        <div class="profile-body-content">
            <div class="profile-avatar-wrapper">
                <img src="https://cdn-icons-png.flaticon.com/512/847/847969.png" alt="User Avatar">
            </div>
            <div class="profile-text-meta">
                <h2>Hallo, <%= user.getUsername() %>!</h2>
                <p><%= user.getEmail() %></p>
            </div>
        </div>
    </div>

    <div class="row g-3 mt-3">
        <div class="col-md-4">
            <div class="stats-card-box">
                <div class="stats-icon-square purple-theme">
                    <i class="bi bi-file-earmark-text"></i>
                </div>
                <div class="stats-detail">
                    <h3><%= totalTask %></h3>
                    <p>Total Task</p>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="stats-card-box">
                <div class="stats-icon-square green-theme">
                    <i class="bi bi-check-circle"></i>
                </div>
                <div class="stats-detail">
                    <h3><%= selesaiTask %></h3>
                    <p>Selesai</p>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="stats-card-box">
                <div class="stats-icon-square orange-theme">
                    <i class="bi bi-clock"></i>
                </div>
                <div class="stats-detail">
                    <h3><%= pendingTask %></h3>
                    <p>Pending</p>
                </div>
            </div>
        </div>
    </div>

    <div class="info-section-card mt-4">
        <div class="info-section-title">Informasi Akun</div>
        
        <div class="info-item-row">
            <div class="info-item-left">
                <div class="info-item-icon"><i class="bi bi-person"></i></div>
                <span class="info-item-label">Username</span>
            </div>
            <div class="info-item-value"><%= user.getUsername() %></div>
        </div>

        <div class="info-item-row">
            <div class="info-item-left">
                <div class="info-item-icon"><i class="bi bi-envelope"></i></div>
                <span class="info-item-label">Email</span>
            </div>
            <div class="info-item-value"><%= user.getEmail() %></div>
        </div>

        <div class="info-item-row">
            <div class="info-item-left">
                <div class="info-item-icon"><i class="bi bi-lock"></i></div>
                <span class="info-item-label">Password</span>
            </div>
            <div class="password-flex-value">
                <span id="passwordText" class="info-item-value">*********</span>
                <button class="btn-action-show" onclick="togglePassword()">
                    <i class="bi bi-eye" id="eyeIcon"></i> Show
                </button>
            </div>
        </div>
    </div>

    <div class="text-center mt-4 mb-5">
        <button class="btn-logout-block" data-bs-toggle="modal" data-bs-target="#logoutModal">
            <i class="bi bi-box-arrow-right"></i> Logout
        </button>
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
let isPasswordVisible = false;
function togglePassword(){
    const passwordText = document.getElementById("passwordText");
    const button = document.querySelector(".btn-action-show");
    
    if(!isPasswordVisible){
        passwordText.innerText = "<%= user.getPassword() %>";
        button.innerHTML = '<i class="bi bi-eye-slash" id="eyeIcon"></i> Hide';
        isPasswordVisible = true;
    } else {
        passwordText.innerText = "*********";
        button.innerHTML = '<i class="bi bi-eye" id="eyeIcon"></i> Show';
        isPasswordVisible = false;
    }
}
</script>

</body>
</html>