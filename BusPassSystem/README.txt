Bus Pass Management System - Setup Instructions

1. Extract this ZIP folder.
2. Open MySQL Workbench and run 'database.sql' to create the database and tables.
3. Open 'src/com/buspass/DBConnection.java' and replace 'YOUR_MYSQL_PASSWORD' with your actual MySQL root password.
4. Import the project into Eclipse IDE (File -> Import -> Existing Projects or create a Dynamic Web Project and copy these folders).
5. Add 'mysql-connector-j.jar' into 'WebContent/WEB-INF/lib/'.
6. Run on Apache Tomcat Server.
7. Default Admin Login: admin@bus.com / admin123
