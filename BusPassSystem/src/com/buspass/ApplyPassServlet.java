package com.buspass;

import java.io.IOException;
import java.sql.*;
import java.time.LocalDate;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/ApplyPassServlet")
public class ApplyPassServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("user_id");
        if (userId == null) {
            response.sendRedirect("index.html");
            return;
        }

        String source = request.getParameter("source");
        String destination = request.getParameter("destination");
        String passType = request.getParameter("pass_type");
        double amount = Double.parseDouble(request.getParameter("amount"));

        LocalDate validFrom = LocalDate.now();
        LocalDate validTo = "Quarterly".equals(passType) ? validFrom.plusMonths(3) : validFrom.plusMonths(1);

        try (Connection con = DBConnection.getConnection()) {
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO passes(user_id, source_stop, destination_stop, pass_type, amount, valid_from, valid_to) VALUES(?, ?, ?, ?, ?, ?, ?)"
            );
            ps.setInt(1, userId);
            ps.setString(2, source);
            ps.setString(3, destination);
            ps.setString(4, passType);
            ps.setDouble(5, amount);
            ps.setDate(6, Date.valueOf(validFrom));
            ps.setDate(7, Date.valueOf(validTo));
            ps.executeUpdate();

            response.sendRedirect("dashboard.jsp?msg=applied");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
