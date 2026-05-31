<%-- 
    Document   : login
    Created on : May 23, 2026
    Author     : salit
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login</title>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            /* Background Soft Lavender Grey (Sama dengan Register) */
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

        /* Header dengan Ungu Soft (Sama dengan Register) */
        .box-header {
            background-color: #6c63ff; 
            padding: 35px 20px;
            text-align: center;
        }

        .box-header h2 {
            color: #ffffff;
            font-size: 22px;
            font-weight: 600;
            letter-spacing: 0.5px;
            text-transform: uppercase;
        }

        .box-body {
            padding: 35px 25px;
        }

        .box-body form {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }

        /* Input Group */
        .input-group {
            position: relative;
            display: flex;
            align-items: center;
        }

        .input-group i {
            position: absolute;
            left: 15px;
            color: #a0a0a0;
            font-size: 14px;
            transition: 0.3s;
        }

        /* Input style: Charcoal Soft */
        .input-group input {
            width: 100%;
            padding: 12px 15px 12px 45px;
            border: 1px solid #e1e1e1;
            border-radius: 10px;
            font-size: 14px;
            background-color: #fcfcfd;
            color: #444; 
            outline: none;
            transition: 0.3s;
        }

        .input-group input:focus {
            border-color: #6c63ff;
            background-color: #ffffff;
            box-shadow: 0 0 0 4px rgba(108, 99, 255, 0.1);
        }

        .input-group input:focus ~ i {
            color: #6c63ff;
        }

        /* Tombol Login Ungu Soft */
        .btn-login {
            width: 100%;
            padding: 14px;
            background-color: #6c63ff;
            border: none;
            border-radius: 10px;
            color: #ffffff;
            font-size: 15px;
            font-weight: 500;
            cursor: pointer;
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 8px;
            transition: 0.3s;
            margin-top: 5px;
        }

        .btn-login:hover {
            background-color: #574fcf;
            box-shadow: 0 5px 15px rgba(108, 99, 255, 0.3);
            transform: translateY(-1px);
        }

        /* Link Register di bawah */
        .register-link {
            text-align: center;
            margin-top: 25px;
            font-size: 13px;
            color: #777;
        }

        .register-link a {
            color: #6c63ff;
            text-decoration: none;
            font-weight: 600;
            transition: 0.3s;
        }

        .register-link a:hover {
            text-decoration: underline;
        }

        /* Pesan Error Login */
        .login-error {
            color: #ff6b6b;
            font-size: 12px;
            margin-top: -12px;
            margin-left: 5px;
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
    </style>
</head>
<body>

<div class="box">

    <div class="box-header">
        <h2>LOGIN</h2>
    </div>

    <div class="box-body">

        <form action="login" method="post">

            <div class="input-group">
                <input type="email"
                       name="email"
                       placeholder="Email"
                       required>
                <i class="fa-regular fa-envelope"></i>
            </div>

            <div class="input-group">
                <input type="password"
                       name="password"
                       placeholder="Password"
                       required>
                <i class="fa-solid fa-lock"></i>
            </div>

            <%
            String error = (String) request.getAttribute("error");
            if(error != null){
            %>
            <div class="login-error">
                <%= error %>
            </div>
            <%
            }
            %>

            <button type="submit" class="btn-login">
                <i class="fa-solid fa-right-to-bracket"></i>
                Login
            </button>

        </form>

        <div class="register-link">
            Belum punya akun?
            <a href="register.jsp">REGISTER</a>
        </div>

    </div>

</div>

</body>
</html>