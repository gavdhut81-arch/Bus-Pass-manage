<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.buspass.DBConnection" %>
<%
    int passId = Integer.parseInt(request.getParameter("id"));
    Connection con = DBConnection.getConnection();
    PreparedStatement ps = con.prepareStatement(
        "SELECT p.*, u.full_name, u.email FROM passes p JOIN users u ON p.user_id = u.id WHERE p.pass_id=?"
    );
    ps.setInt(1, passId);
    ResultSet rs = ps.executeQuery();
    if(rs.next()) {
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Digital Bus Pass</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="pass-card">
        <h2 style="text-align:center; border-bottom:1px solid #1e3a8a; padding-bottom:10px;">
            STATE TRANSPORT E-BUS PASS
        </h2>
        <p><strong>Pass Number:</strong> #BP-<%= rs.getInt("pass_id") %></p>
        <p><strong>Passenger Name:</strong> <%= rs.getString("full_name") %></p>
        <p><strong>Route:</strong> <%= rs.getString("source_stop") %> To <%= rs.getString("destination_stop") %></p>
        <p><strong>Pass Category:</strong> <%= rs.getString("pass_type") %></p>
        <p><strong>Valid From:</strong> <%= rs.getDate("valid_from") %></p>
        <p><strong>Valid Until:</strong> <%= rs.getDate("valid_to") %></p>
        <p><strong>Status:</strong> <span class="badge Approved">VERIFIED & ACTIVE</span></p>
        <div style="text-align:center; margin-top:20px;">
            <button onclick="window.print()">Print Bus Pass</button>
            <a href="dashboard.jsp" class="btn">Back</a>
        </div>
    </div>
</body>
</html>
<% } con.close(); %>
