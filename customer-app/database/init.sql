-- Customer Management Database Schema
-- MariaDB init script (for Docker)

CREATE DATABASE IF NOT EXISTS customer_db;
USE customer_db;

CREATE TABLE IF NOT EXISTS customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(20),
    address TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_email (email),
    INDEX idx_name (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Seed sample data
INSERT INTO customers (name, email, phone, address) VALUES
    ('Budi Santoso', 'budi@example.com', '081234567890', 'Jl. Merdeka No. 1, Jakarta'),
    ('Siti Rahayu', 'siti@example.com', '082345678901', 'Jl. Sudirman No. 10, Bandung'),
    ('Ahmad Wijaya', 'ahmad@example.com', '083456789012', 'Jl. Gatot Subroto No. 5, Surabaya'),
    ('Dewi Lestari', 'dewi@example.com', '084567890123', 'Jl. Diponegoro No. 20, Yogyakarta'),
    ('Rizky Pratama', 'rizky@example.com', '085678901234', 'Jl. Ahmad Yani No. 15, Medan')
ON DUPLICATE KEY UPDATE email=email;
