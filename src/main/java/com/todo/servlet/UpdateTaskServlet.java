/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.todo.servlet;

import com.todo.dao.TaskDAO;
import com.todo.model.Task;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

/**
 *
 * @author Acer
 */
@WebServlet("/updateTask")
public class UpdateTaskServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        int id =
        Integer.parseInt(request.getParameter("id"));

        String judul =
        request.getParameter("judul");

        String deadline =
        request.getParameter("deadline");

        String status =
        request.getParameter("status");

        Task task = new Task();

        task.setId(id);
        task.setJudul(judul);
        task.setDeadline(deadline);
        task.setStatus(status);

        TaskDAO dao = new TaskDAO();

        dao.updateTask(task);

        String source = request.getParameter("source");

        if ("tasks".equals(source)) {
            response.sendRedirect("tasks");
        } else {
            response.sendRedirect("dashboard");
        }
    }
}