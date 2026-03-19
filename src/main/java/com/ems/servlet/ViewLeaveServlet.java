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
import java.util.List;

@WebServlet("/ViewLeaveServlet")
public class ViewLeaveServlet extends HttpServlet {
    private LeaveDao leaveDao;

    public void init() {
        leaveDao = new LeaveDao();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        Employee employee = (Employee) session.getAttribute("user");

        if (employee == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        List<LeaveRequest> leaves = leaveDao.getLeavesByEmployee(employee.getId());
        request.setAttribute("leaves", leaves);
        request.getRequestDispatcher("viewLeaves.jsp").forward(request, response);
    }
}
