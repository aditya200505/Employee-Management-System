package com.ems.servlet;

import com.ems.dao.LeaveDao;
import com.ems.model.Employee;
import com.ems.model.LeaveRequest;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/ApplyLeaveServlet")
public class ApplyLeaveServlet extends HttpServlet {
    private LeaveDao leaveDao;

    public void init() {
        leaveDao = new LeaveDao();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        Employee employee = (Employee) session.getAttribute("user");

        if (employee == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String fromDate = request.getParameter("fromDate");
        String toDate = request.getParameter("toDate");
        String reason = request.getParameter("reason");

        LeaveRequest leaveRequest = new LeaveRequest(employee.getId(), fromDate, toDate, reason, "Pending");
        leaveDao.saveLeaveRequest(leaveRequest);

        response.sendRedirect("dashboard.jsp");
    }
}
