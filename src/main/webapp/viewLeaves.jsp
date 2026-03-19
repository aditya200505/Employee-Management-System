<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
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
    <title>My Leaves - Leave Management</title>
    <link rel="stylesheet" href="style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
</head>
<body class="dashboard-body">
    <nav class="navbar">
        <div class="navbar-brand">Leave Manager</div>
        <div class="nav-links">
            <a href="dashboard.jsp">Home</a>
            <a href="applyLeave.jsp">Apply Leave</a>
            <a href="ViewLeaveServlet">View My Leaves</a>
            <a href="login.jsp">Logout</a>
        </div>
    </nav>

    <div class="container">
        <div class="card">
            <h2 style="margin-top: 0;">My Leave History</h2>
            <p style="color: #6b7280; margin-bottom: 2rem;">Track the status of your leave applications.</p>

            <div style="overflow-x: auto;">
                <table>
                    <thead>
                        <tr>
                            <th>From Date</th>
                            <th>To Date</th>
                            <th>Reason</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="leave" items="${leaves}">
                            <tr>
                                <td>${leave.fromDate}</td>
                                <td>${leave.toDate}</td>
                                <td>${leave.reason}</td>
                                <td>
                                    <span class="status-${leave.status.toLowerCase()}">${leave.status}</span>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty leaves}">
                            <tr>
                                <td colspan="4" style="text-align: center; color: #6b7280; padding: 2rem;">No leave requests found.</td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>
