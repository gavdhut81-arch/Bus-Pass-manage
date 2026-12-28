CREATE DATABASE IF NOT EXISTS bus_pass_db;
USE bus_pass_db;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    role VARCHAR(20) DEFAULT 'user'
);

CREATE TABLE passes (
    pass_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    source_stop VARCHAR(100) NOT NULL,
    destination_stop VARCHAR(100) NOT NULL,
    pass_type VARCHAR(50) NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    valid_from DATE NOT NULL,
    valid_to DATE NOT NULL,
    status VARCHAR(20) DEFAULT 'Pending',
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

INSERT INTO users (full_name, email, password, role) 
VALUES ('System Admin', 'admin@bus.com', 'admin123', 'admin');
