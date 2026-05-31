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

/**
 *
 * @author salit
 */
@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    UserDAO dao = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String username =
                request.getParameter("username");

        String password =
                request.getParameter("password");

        String name =
                request.getParameter("name");

        String email =
                request.getParameter("email");

        User user =
                new User(username, password, name, email);

        String result =
                dao.register(user);

        if (result.equals("SUCCESS")) {

            response.sendRedirect("login.jsp");

        } else if (result.equals("EMAIL_EXISTS")) {

            request.setAttribute("error",
                    "Email sudah digunakan!");

            request.getRequestDispatcher("register.jsp")
                    .forward(request, response);

        } else {

            request.setAttribute("error",
                    "Register gagal!");

            request.getRequestDispatcher("register.jsp")
                    .forward(request, response);
        }
    }
}