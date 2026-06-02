/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.todo.servlet;

import com.todo.dao.TaskDAO;
import com.todo.model.Task;
import com.todo.model.User; 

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

        User currentUser = (User) session.getAttribute("user");
        int userId = currentUser.getId();

        int totalTask =
                dao.getTotalTask(userId);
        
        int pendingTask =
        dao.getPendingTask(userId);

        int selesaiTask =
        dao.getSelesaiTask(userId);

        int deadlineToday =
        dao.getDeadlineToday(userId);

        // Menggunakan method baru yang sudah kita filter per user ID
        List<Task> tasks =
                dao.getTasksByUserId(userId);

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