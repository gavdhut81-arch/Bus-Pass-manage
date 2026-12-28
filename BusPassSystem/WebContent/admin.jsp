<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.buspass.DBConnection" %>
<%
    if (!"admin".equals(session.getAttribute("role"))) {
        response.sendRedirect("index.html");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Panel - Bus Pass System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="navbar">
        <span><strong>Admin Panel</strong> | Bus Pass Management</span>
        <a href="index.html">Logout</a>
    </div>

    <div class="container">
        <h2>Manage Pass Requests</h2>
        <table>
            <tr>
                <th>Pass ID</th>
                <th>Passenger Name</th>
                <th>Route</th>
                <th>Type</th>
                <th>Fee</th>
                <th>Status</th>
                <th>Actions</th>
            </tr>
            <%
                Connection con = DBConnection.getConnection();
                Statement st = con.createStatement();
                ResultSet rs = st.executeQuery(
                    "SELECT p.*, u.full_name FROM passes p JOIN users u ON p.user_id = u.id ORDER BY p.pass_id DESC"
                );
                while(rs.next()) {
                    String status = rs.getString("status");
            %>
            <tr>
                <td>#BP-<%= rs.getInt("pass_id") %></td>
                <td><%= rs.getString("full_name") %></td>
                <td><%= rs.getString("source_stop") %> ➔ <%= rs.getString("destination_stop") %></td>
                <td><%= rs.getString("pass_type") %></td>
                <td>₹<%= rs.getDouble("amount") %></td>
                <td><span class="badge <%= status %>"><%= status %></span></td>
                <td>
                    <% if("Pending".equals(status)) { %>
                        <a href="AdminActionServlet?id=<%= rs.getInt("pass_id") %>&action=Approved" class="btn btn-success">Approve</a>
                        <a href="AdminActionServlet?id=<%= rs.getInt("pass_id") %>&action=Rejected" class="btn btn-danger">Reject</a>
                    <% } else { %> Done <% } %>
                </td>
            </tr>
            <% } con.close(); %>
        </table>
    </div>
</body>
</html>
