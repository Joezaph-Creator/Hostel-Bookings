# System Design Document — Hostel Bookings

## 1. System Architecture
The application uses a **3-Tier Client-Server Architecture** built with **PHP 8+ and MySQL (InnoDB)**:
* **Presentation Tier:** Responsive HTML5, CSS3, and JavaScript interfaces for Students, Hostel Managers, and Admins.
* **Application Tier:** Core PHP scripts using PDO prepared statements for authentication, role-based access, transaction locking, and Paystack API cURL calls.
* **Data Tier:** MySQL relational database (`hostel_bookings`) enforcing foreign key constraints and ACID transactions.

## 2. Entity-Relationship Diagram (ERD)
```mermaid
erDiagram
    USERS ||--o{ HOSTELS : manages
    USERS ||--o{ BOOKINGS : places
    HOSTELS ||--|{ ROOMS : contains
    ROOMS ||--o{ BOOKINGS : assigned_to
    BOOKINGS ||--o| PAYMENTS : settled_by

    USERS {
        int user_id PK
        string full_name
        string email
        string phone
        string password_hash
        enum role
    }
    HOSTELS {
        int hostel_id PK
        int manager_id FK
        string name
        string location
        string amenities
        tinyint is_verified
    }
    ROOMS {
        int room_id PK
        int hostel_id FK
        string room_number
        string room_type
        decimal price_per_bed
        int total_beds
        int available_beds
    }
    BOOKINGS {
        int booking_id PK
        int student_id FK
        int room_id FK
        string academic_year
        enum status
    }
    PAYMENTS {
        int payment_id PK
        int booking_id FK
        string paystack_reference
        decimal amount
        enum status
    }
```

## 3. Screen Wireframes & User Flow
1. **Landing & Hostel Search (`index.php`):** Search bar + filter dropdowns (Location: Tanoso, Tanoso-Apatrapa; Room Type; Max Price) displaying verified hostel cards.
2. **Hostel Details & Room List (`hostel_details.php`):** Shows room cards (e.g., `SF-101 - 2-in-a-room - GHS 4,500`) with remaining bed badges and a **"Book Bed"** button.
3. **Paystack Checkout (`book_bed.php`):** Locks the bed space and launches the Paystack Sandbox checkout modal.
4. **Student Dashboard & Receipt (`student_dashboard.php`):** Displays booking status (`CONFIRMED`), Paystack reference, and a printable digital receipt.
5. **Manager Dashboard (`manager_dashboard.php`):** Allows hostel managers to add hostels/rooms and view booked students.

## 4. Concurrency & Security Controls
* **Double-Booking Prevention:** Bed reservation executes inside `START TRANSACTION` with `SELECT available_beds FROM rooms WHERE room_id = ? FOR UPDATE` so concurrent requests wait until the first transaction commits.
* **SQL Injection Protection:** All database queries use PDO prepared statements.
