/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.todo.servlet;

import com.todo.dao.TaskDAO;
import com.todo.model.Task;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

/**
 *
 * @author Acer
 */


@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    TaskDAO dao = new TaskDAO();

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session =
                request.getSession(false);

        if(session == null ||
                session.getAttribute("user") == null){

            response.sendRedirect("login.jsp");
            return;
        }

        int totalTask =
                dao.getTotalTask();
        
        int pendingTask =
        dao.getPendingTask();

        int selesaiTask =
        dao.getSelesaiTask();

        int deadlineToday =
        dao.getDeadlineToday();

        List<Task> tasks =
                dao.getAllTasks();

        request.setAttribute("totalTask",
                totalTask);
        
        request.setAttribute("pendingTask",
                pendingTask);

        request.setAttribute("selesaiTask",
                selesaiTask);

        request.setAttribute("deadlineToday",
                deadlineToday);

        request.setAttribute("tasks",
                tasks);

        request.getRequestDispatcher("dashboard.jsp")
                .forward(request, response);
    }
}