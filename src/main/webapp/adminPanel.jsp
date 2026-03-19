<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.ems.model.Employee, com.ems.model.LeaveRequest, com.ems.dao.LeaveDao, java.util.List" %>
<%
    Employee user = (Employee) session.getAttribute("user");
    if (user == null || !"ADMIN".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    LeaveDao leaveDao = new LeaveDao();
    List<LeaveRequest> allLeaves = leaveDao.getAllLeaves();
%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Panel - Leave Management</title>
    <link rel="stylesheet" href="style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
</head>
<body class="dashboard-body">
    <nav class="navbar">
        <div class="navbar-brand">Leave Manager Admin</div>
        <div class="nav-links">
            <a href="dashboard.jsp">Home</a>
            <a href="adminPanel.jsp">Admin Panel</a>
            <a href="login.jsp">Logout</a>
        </div>
    </nav>

    <div class="container">
        <div class="card">
            <h2 style="margin-top: 0;">Employee Leave Requests</h2>
            <p style="color: #6b7280; margin-bottom: 2rem;">Review and manage pending leave applications.</p>

            <div style="overflow-x: auto;">
                <table>
                    <thead>
                        <tr>
                            <th>EMP ID</th>
                            <th>From Date</th>
                            <th>To Date</th>
                            <th>Reason</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (LeaveRequest leave : allLeaves) { %>
                            <tr>
                                <td><%= leave.getEmployeeId() %></td>
                                <td><%= leave.getFromDate() %></td>
                                <td><%= leave.getToDate() %></td>
                                <td><%= leave.getReason() %></td>
                                <td>
                                    <span class="status-<%= leave.getStatus().toLowerCase() %>"><%= leave.getStatus() %></span>
                                </td>
                                <td>
                                    <% if ("Pending".equals(leave.getStatus())) { %>
                                        <a href="ApproveLeaveServlet?id=<%= leave.getLeaveId() %>" class="action-btn btn-approve">Approve</a>
                                        <a href="RejectLeaveServlet?id=<%= leave.getLeaveId() %>" class="action-btn btn-reject">Reject</a>
                                    <% } else { %>
                                        <span style="color: #9ca3af; font-size: 0.8125rem;">Finalized</span>
                                    <% } %>
                                </td>
                            </tr>
                        <% } %>
                        <% if (allLeaves.isEmpty()) { %>
                                <tr>
                                    <td colspan="6" style="text-align: center; color: #6b7280; padding: 2rem;">No leave requests found in the system.</td>
                                </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>
