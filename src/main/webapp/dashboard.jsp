<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.ems.model.Employee" %>
<%
    Employee user = (Employee) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard - Leave Management</title>
    <link rel="stylesheet" href="style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
</head>
<body class="dashboard-body">
    <nav class="navbar">
        <div class="navbar-brand">Leave Manager</div>
        <div class="nav-links">
            <a href="dashboard.jsp">Home</a>
            <% if ("ADMIN".equals(user.getRole())) { %>
                <a href="adminPanel.jsp">Admin Panel</a>
            <% } else { %>
                <a href="applyLeave.jsp">Apply Leave</a>
                <a href="ViewLeaveServlet">View My Leaves</a>
            <% } %>
            <a href="login.jsp">Logout</a>
        </div>
    </nav>

    <div class="container">
        <div class="card">
            <h2>Welcome, <%= user.getName() %>!</h2>
            <p>Role: <strong><%= user.getRole() %></strong></p>
            <p>Manage your leave requests easily from here.</p>
        </div>

        <div class="grid" style="display: grid; grid-template-columns: repeat(auto-fit, minmax(280px, 1fr)); gap: 1.5rem;">
            <% if (!"ADMIN".equals(user.getRole())) { %>
                <div class="card" style="text-align: center;">
                    <h3>Ready for a break?</h3>
                    <p style="color: #6b7280; margin-bottom: 1.5rem;">Submit a new leave request for approval.</p>
                    <a href="applyLeave.jsp" class="btn" style="text-decoration: none; display: inline-block;">Apply Now</a>
                </div>
                <div class="card" style="text-align: center;">
                    <h3>Check Status</h3>
                    <p style="color: #6b7280; margin-bottom: 1.5rem;">View the status of your previous requests.</p>
                    <a href="ViewLeaveServlet" class="btn" style="text-decoration: none; display: inline-block;">View History</a>
                </div>
            <% } else { %>
                <div class="card" style="text-align: center;">
                    <h3>Manage Requests</h3>
                    <p style="color: #6b7280; margin-bottom: 1.5rem;">Approve or reject pending leave applications.</p>
                    <a href="adminPanel.jsp" class="btn" style="text-decoration: none; display: inline-block;">Go to Admin Panel</a>
                </div>
            <% } %>
        </div>
    </div>
</body>
</html>
