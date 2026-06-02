/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.todo.servlet;

import com.todo.koneksi.Koneksi;
import com.todo.model.Task;
import com.todo.model.User; 

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession; 

@WebServlet("/tasks")
public class TaskServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("user");

        if (currentUser == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String judul = request.getParameter("judul");
        String deadline = request.getParameter("deadline");
        String status = request.getParameter("status");

        try {

            Connection conn = Koneksi.getConnection();

            String sql =
            "INSERT INTO tasks(judul, deadline, status, user_id) VALUES (?, ?, ?, ?)";

            PreparedStatement pst =
                    conn.prepareStatement(sql);

            pst.setString(1, judul);
            pst.setString(2, deadline);
            pst.setString(3, status);
            pst.setInt(4, currentUser.getId()); 

            int result = pst.executeUpdate();

            if(result > 0){

                request.getSession().setAttribute(
                        "success",
                        "Task berhasil ditambahkan!"
                );

                response.sendRedirect("tasks");

            } else {

                request.getSession().setAttribute(
                        "error",
                        "Task gagal ditambahkan!"
                );

                response.sendRedirect("tambah-task.jsp");
            }

        } catch (Exception e) {

            request.getSession().setAttribute(
                    "error",
                    "Task gagal ditambahkan!"
            );

            e.printStackTrace();

            response.sendRedirect("tambah-task.jsp");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // Cek apakah user sudah login sebelum menampilkan list task
        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("user");

        if (currentUser == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        List<Task> tasks = new ArrayList<>();

        String keyword = request.getParameter("keyword");
        String status = request.getParameter("status");

        try {

            Connection conn = Koneksi.getConnection();

            String sql = "SELECT * FROM tasks WHERE user_id = ?";

            if (keyword != null && !keyword.trim().isEmpty()) {
                sql += " AND judul LIKE ?";
            }

            if (status != null && !status.trim().isEmpty()) {
                sql += " AND status = ?";
            }

            sql += " ORDER BY id DESC";

            PreparedStatement pst =
                    conn.prepareStatement(sql);

            int index = 1;
            
            pst.setInt(index++, currentUser.getId());

            if (keyword != null && !keyword.trim().isEmpty()) {
                pst.setString(index++, "%" + keyword + "%");
            }

            if (status != null && !status.trim().isEmpty()) {
                pst.setString(index++, status);
            }

            ResultSet rs = pst.executeQuery();

            while (rs.next()) {

                Task task = new Task();

                task.setId(rs.getInt("id"));
                task.setJudul(rs.getString("judul"));
                task.setDeadline(rs.getString("deadline"));
                task.setStatus(rs.getString("status"));
                task.setUserId(rs.getInt("user_id")); // Ikut memetakan field user_id baru

                tasks.add(task);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("user", currentUser);

        request.setAttribute("tasks", tasks);

        request.getRequestDispatcher("tasks.jsp")
                .forward(request, response);
    }
}