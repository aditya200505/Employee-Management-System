package com.ems.servlet;

import com.ems.dao.LeaveDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/ApproveLeaveServlet")
public class ApproveLeaveServlet extends HttpServlet {
    private LeaveDao leaveDao;

    public void init() {
        leaveDao = new LeaveDao();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int leaveId = Integer.parseInt(request.getParameter("id"));
        leaveDao.updateLeaveStatus(leaveId, "Approved");
        response.sendRedirect("adminPanel.jsp");
    }
}
