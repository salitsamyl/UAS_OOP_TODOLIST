/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.todo.servlet;

import com.todo.dao.UserDAO;
import com.todo.model.User;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    UserDAO dao = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String email =
                request.getParameter("email");

        String password =
                request.getParameter("password");

        User user =
                dao.login(email, password);

        // JIKA LOGIN BERHASIL
        if (user != null) {

            HttpSession session =
                    request.getSession();

            session.setAttribute("user", user);

            response.sendRedirect("dashboard");

        } 
        
        // JIKA EMAIL / PASSWORD SALAH
        else {

            request.setAttribute("error",
                    "Email atau password salah");

            request.getRequestDispatcher("login.jsp")
                    .forward(request, response);
        }
    }
}