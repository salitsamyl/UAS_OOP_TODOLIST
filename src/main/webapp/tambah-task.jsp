<%-- 
    Document   : tambah-task
    Created on : May 23, 2026, 5:14:28 PM
    Author     : Acer
--%>

<!DOCTYPE html>
<html>
<head>

    <title>Tambah Task</title>

    <!-- Bootstrap -->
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

    <a href="#">
        <i class="bi bi-person"></i>
        Profile
    </a>

</div>

<!-- MAIN CONTENT -->

<div class="main-content">

    <!-- NAVBAR -->

    <div class="top-navbar">

        <h4>Tambah Task</h4>

        <div>

            <i class="bi bi-person-circle"></i>
            User

        </div>

    </div>

    <!-- FORM -->

    <div class="task-container">

        <h4 class="mb-4">
            Form Tambah Task
        </h4>

        <form action="tambahTask"
              method="post">

            <!-- JUDUL -->

            <div class="mb-3">

                <label class="form-label">
                    Judul Task
                </label>

                <input type="text"
                       name="judul"
                       class="form-control"
                       placeholder="Masukkan judul task"
                       required>

            </div>

            <!-- DEADLINE -->

            <div class="mb-3">

                <label class="form-label">
                    Deadline
                </label>

                <input type="date"
                       name="deadline"
                       class="form-control"
                       required>

            </div>

            <!-- STATUS -->

            <div class="mb-4">

                <label class="form-label">
                    Status
                </label>

                <select name="status"
                        class="form-select">

                    <option value="Pending">
                        Pending
                    </option>

                    <option value="Selesai">
                        Selesai
                    </option>

                </select>

            </div>

            <!-- BUTTON -->

            <button type="submit"
                    class="btn btn-ungu">

                <i class="bi bi-save"></i>

                Simpan Task

            </button>

        </form>

    </div>

</div>

</body>
</html>
