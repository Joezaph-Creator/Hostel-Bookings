CREATE DATABASE IF NOT EXISTS hostel_bookings;
USE hostel_bookings;

-- 1. USERS TABLE
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    phone VARCHAR(20) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role ENUM('student', 'manager', 'admin') NOT NULL DEFAULT 'student',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 2. HOSTELS TABLE
CREATE TABLE hostels (
    hostel_id INT AUTO_INCREMENT PRIMARY KEY,
    manager_id INT NOT NULL,
    name VARCHAR(120) NOT NULL,
    location VARCHAR(100) NOT NULL,
    description TEXT,
    amenities TEXT,
    is_verified TINYINT(1) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (manager_id) REFERENCES users(user_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 3. ROOMS TABLE
CREATE TABLE rooms (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    hostel_id INT NOT NULL,
    room_number VARCHAR(20) NOT NULL,
    room_type VARCHAR(30) NOT NULL,
    price_per_bed DECIMAL(10, 2) NOT NULL,
    total_beds INT NOT NULL,
    available_beds INT NOT NULL,
    FOREIGN KEY (hostel_id) REFERENCES hostels(hostel_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 4. BOOKINGS TABLE
CREATE TABLE bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    room_id INT NOT NULL,
    academic_year VARCHAR(20) NOT NULL,
    status ENUM('PENDING', 'CONFIRMED', 'CANCELLED') NOT NULL DEFAULT 'PENDING',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (room_id) REFERENCES rooms(room_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 5. PAYMENTS TABLE
CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    booking_id INT UNIQUE NOT NULL,
    paystack_reference VARCHAR(100) UNIQUE NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    status ENUM('PENDING', 'SUCCESS', 'FAILED') NOT NULL DEFAULT 'PENDING',
    paid_at TIMESTAMP NULL,
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- SAMPLE SEED DATA (USTED KUMASI - TANOSO / APATRAPA)
INSERT INTO users (full_name, email, phone, password_hash, role) VALUES
('Kwame Mensah', 'kwame.student@usted.edu.gh', '0244000001', '$2y$10$examplehashstudent1234567890', 'student'),
('Abena Osei', 'abena.manager@tanosohostels.com', '0200000002', '$2y$10$examplehashmanager1234567890', 'manager'),
('System Admin', 'admin@usted.edu.gh', '0550000003', '$2y$10$examplehashadmin123456789012', 'admin');

INSERT INTO hostels (manager_id, name, location, description, amenities, is_verified) VALUES
(2, 'Stress Free Hostel', 'Tanoso', 'Popular private student residence right within the USTED Tanoso campus perimeter with self-contained rooms.', 'Private Washroom, In-Room Kitchen, Borehole, Gated Compound', 1),
(2, 'Maame Serwaa Hostel', 'Tanoso', 'Co-ed private residence just a 5-minute walk from the USTED Kumasi main campus gate.', '24/7 Security, Study Area, Water Storage, Wi-Fi', 1),
(2, 'Blessing Hostel', 'Tanoso-Apatrapa', 'Quiet, verified student accommodation located along Harry Osei Lane near campus.', 'Gated House, Shared Kitchen, Reliable Water, Prepaid Meter', 1);

INSERT INTO rooms (hostel_id, room_number, room_type, price_per_bed, total_beds, available_beds) VALUES
(1, 'SF-101', '2-in-a-room', 4500.00, 2, 2),
(1, 'SF-102', '1-in-a-room', 7000.00, 1, 1),
(2, 'MS-204', '2-in-a-room', 4200.00, 2, 1),
(2, 'MS-205', '4-in-a-room', 2700.00, 4, 3),
(3, 'BH-03', '2-in-a-room', 3800.00, 2, 2);



