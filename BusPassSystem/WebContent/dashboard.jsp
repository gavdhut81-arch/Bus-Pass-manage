<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.buspass.DBConnection" %>
<%
    Integer userId = (Integer) session.getAttribute("user_id");
    if (userId == null) { response.sendRedirect("index.html"); return; }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Dashboard</title>
    <link rel="stylesheet" href="css/style.css">
    <script>
        function calculateFee() {
            const type = document.getElementById("pass_type").value;
            let fee = 500;
            if (type === "Student") fee = 250;
            else if (type === "Quarterly") fee = 1350;
            document.getElementById("amount").value = fee;
        }
    </script>
</head>
<body onload="calculateFee()">
    <div class="navbar">
        <span><strong>Bus Pass System</strong> | Welcome, <%= session.getAttribute("user_name") %></span>
        <a href="index.html">Logout</a>
    </div>

    <div class="container">
        <h2>Apply for New Bus Pass</h2>
        <form action="ApplyPassServlet" method="post">
            <label>Source Stop</label>
            <input type="text" name="source" placeholder="e.g. Karad Stand" required>

            <label>Destination Stop</label>
            <input type="text" name="destination" placeholder="e.g. Satara" required>

            <label>Pass Type</label>
            <select name="pass_type" id="pass_type" onchange="calculateFee()">
                <option value="Monthly">Monthly Pass (₹500)</option>
                <option value="Student">Student Pass (₹250)</option>
                <option value="Quarterly">Quarterly Pass - 3 Months (₹1350)</option>
            </select>

            <label>Total Amount (₹)</label>
            <input type="number" name="amount" id="amount" readonly>

            <button type="submit">Submit Application</button>
        </form>

        <h2 style="margin-top:40px;">My Pass Applications</h2>
        <table>
            <tr>
                <th>Pass ID</th>
                <th>Route</th>
                <th>Type</th>
                <th>Amount</th>
                <th>Validity</th>
                <th>Status</th>
                <th>Action</th>
            </tr>
            <%
                Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement("SELECT * FROM passes WHERE user_id=? ORDER BY pass_id DESC");
                ps.setInt(1, userId);
                ResultSet rs = ps.executeQuery();
                while(rs.next()) {
                    String status = rs.getString("status");
            %>
            <tr>
                <td>#BP-<%= rs.getInt("pass_id") %></td>
                <td><%= rs.getString("source_stop") %> ➔ <%= rs.getString("destination_stop") %></td>
                <td><%= rs.getString("pass_type") %></td>
                <td>₹<%= rs.getDouble("amount") %></td>
                <td><%= rs.getDate("valid_from") %> to <%= rs.getDate("valid_to") %></td>
                <td><span class="badge <%= status %>"><%= status %></span></td>
                <td>
                    <% if("Approved".equals(status)) { %>
                        <a href="view_pass.jsp?id=<%= rs.getInt("pass_id") %>" class="btn btn-success">View E-Pass</a>
                    <% } else { %> - <% } %>
                </td>
            </tr>
            <% } con.close(); %>
        </table>
    </div>
</body>
</html>
