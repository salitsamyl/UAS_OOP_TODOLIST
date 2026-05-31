<%-- 
    Document   : register
    Created on : May 23, 2026, 8:40:18 PM
    Author     : salit
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register Modern</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            /* Background menggunakan warna Charcoal Soft dan Lavender Grey */
            background-color: #f3f4f9; 
            background: linear-gradient(135deg, #e0e0f8 0%, #cfd9df 100%);
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 20px;
        }

        /* Kotak Utama */
        .box {
            background-color: #ffffff;
            width: 100%;
            max-width: 400px;
            border-radius: 20px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.05);
            overflow: hidden;
            animation: fadeIn 0.8s ease;
        }

        /* Header dengan Ungu Pastel/Soft */
        .box-header {
            background-color: #6c63ff; /* Ungu khas ilustrasi modern, tidak norak */
            padding: 35px 20px;
            text-align: center;
        }

        .box-header h2 {
            color: #ffffff;
            font-size: 22px;
            font-weight: 600;
            letter-spacing: 0.5px;
        }

        .box-body {
            padding: 35px 25px;
        }

        .box-body form {
            display: flex;
            flex-direction: column;
            gap: 18px;
        }

        /* Input Group */
        .input-group {
            position: relative;
        }

        .input-group i {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #a0a0a0;
            font-size: 14px;
            transition: 0.3s;
        }

        /* Input style: Hitamnya sangat soft (Charcoal) */
        .input-group input {
            width: 100%;
            padding: 12px 15px 12px 45px;
            border: 1px solid #e1e1e1;
            border-radius: 10px;
            font-size: 14px;
            background-color: #fcfcfd;
            color: #444; /* Hitam soft */
            outline: none;
            transition: 0.3s;
        }

        .input-group input:focus {
            border-color: #6c63ff;
            background-color: #fff;
            box-shadow: 0 0 0 4px rgba(108, 99, 255, 0.1);
        }

        .input-group input:focus ~ i {
            color: #6c63ff;
        }

        /* Tombol Ungu Soft */
        .btn-register {
            width: 100%;
            padding: 12px;
            background-color: #6c63ff;
            border: none;
            border-radius: 10px;
            color: #ffffff;
            font-size: 15px;
            font-weight: 500;
            cursor: pointer;
            transition: 0.3s;
            margin-top: 10px;
        }

        .btn-register:hover {
            background-color: #574fcf;
            box-shadow: 0 5px 15px rgba(108, 99, 255, 0.3);
        }

        /* Link Login */
        .login-link {
            text-align: center;
            margin-top: 25px;
            font-size: 13px;
            color: #777;
        }

        .login-link a {
            color: #6c63ff;
            text-decoration: none;
            font-weight: 600;
        }

        .login-link a:hover {
            text-decoration: underline;
        }

        /* Error message */
        .email-error {
            color: #ff6b6b;
            font-size: 11px;
            margin-top: -12px;
            margin-left: 5px;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>

<div class="box">
    <div class="box-header">
        <h2>REGISTER</h2>
    </div>

    <div class="box-body">
        <form action="register" method="post">
            <div class="input-group">
                <input type="text" name="name" placeholder="Name" required>
                <i class="fa-regular fa-user"></i>
            </div>

            <div class="input-group">
                <input type="email" name="email" placeholder="Email" required>
                <i class="fa-regular fa-envelope"></i>
            </div>

            <%
            String error = (String) request.getAttribute("error");
            if(error != null){
            %>
            <div class="email-error">
                <%= error %>
            </div>
            <%
            }
            %>

            <div class="input-group">
                <input type="text" name="username" placeholder="Username" required>
                <i class="fa-solid fa-user-gear"></i>
            </div>

            <div class="input-group">
                <input type="password" name="password" placeholder="Password" required>
                <i class="fa-solid fa-lock"></i>
            </div>

            <button type="submit" class="btn-register">Register</button>
        </form>

        <div class="login-link">
            Sudah punya akun? <a href="login.jsp">Login</a>
        </div>
    </div>
</div>

</body>
</html>