package com.buspass;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/AdminActionServlet")
public class AdminActionServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        int passId = Integer.parseInt(request.getParameter("id"));
        String action = request.getParameter("action");

        try (Connection con = DBConnection.getConnection()) {
            PreparedStatement ps = con.prepareStatement("UPDATE passes SET status=? WHERE pass_id=?");
            ps.setString(1, action);
            ps.setInt(2, passId);
            ps.executeUpdate();
            response.sendRedirect("admin.jsp");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
