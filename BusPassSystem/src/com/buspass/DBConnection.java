package com.buspass;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {
    public static Connection getConnection() {
        Connection con = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(
                "jdbc:mysql://gateway01.ap-southeast-1.prod.aws.tidbcloud.com:4000/bus_pass_db?sslMode=VERIFY_IDENTITY",
                "45GRs4MGyTYAYBY.root",
                "QZIeG6EsOboJYwn8"
            );
        } catch (Exception e) {
            e.printStackTrace();
        }
        return con;
    }
}
