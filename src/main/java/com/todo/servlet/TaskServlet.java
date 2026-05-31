package com.todo.servlet;

import com.todo.koneksi.Koneksi;
import com.todo.model.Task;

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

@WebServlet("/tasks")
public class TaskServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String judul = request.getParameter("judul");
        String deadline = request.getParameter("deadline");
        String status = request.getParameter("status");

        try {

            Connection conn = Koneksi.getConnection();

            String sql =
            "INSERT INTO tasks(judul, deadline, status) VALUES (?, ?, ?)";

            PreparedStatement pst =
                    conn.prepareStatement(sql);

            pst.setString(1, judul);
            pst.setString(2, deadline);
            pst.setString(3, status);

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

    List<Task> tasks = new ArrayList<>();

    String keyword = request.getParameter("keyword");
    String status = request.getParameter("status");

    try {

        Connection conn = Koneksi.getConnection();

        String sql = "SELECT * FROM tasks WHERE 1=1";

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

            tasks.add(task);
        }

    } catch (Exception e) {
        e.printStackTrace();
    }

    request.setAttribute("tasks", tasks);

    request.getRequestDispatcher("tasks.jsp")
            .forward(request, response);
}
}