package com.todo.servlet;

import com.todo.dao.TaskDAO;
import com.todo.model.Task;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/tasks")
public class TaskServlet extends HttpServlet {

    TaskDAO dao = new TaskDAO();

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String keyword =
        request.getParameter("keyword");

List<Task> tasks;

if(keyword != null && !keyword.isEmpty()){

    tasks = dao.searchTask(keyword);

}else{

    tasks = dao.getAllTasks();
}

        request.setAttribute("tasks", tasks);

        request.getRequestDispatcher("tasks.jsp")
                .forward(request, response);
    }
}