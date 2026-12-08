# UML Diagrams — Hostel Bookings

## 1. Use Case Diagram
```mermaid
flowchart LR
    Student([Student])
    Manager([Hostel Manager])
    Admin([System Admin])
    Paystack([Paystack Sandbox API])

    subgraph Hostel Bookings System
        UC1(Register & Login)
        UC2(Search & Filter Hostels)
        UC3(Reserve Bed Space)
        UC4(Make Sandbox Payment)
        UC5(View Digital Receipt)
        UC6(Manage Hostels & Rooms)
        UC7(Verify Hostel Listings)
    end

    Student --> UC1
    Student --> UC2
    Student --> UC3
    Student --> UC4
    Student --> UC5

    Manager --> UC1
    Manager --> UC6

    Admin --> UC1
    Admin --> UC7

    UC4 <--> Paystack
```

## 2. Class Diagram
```mermaid
classDiagram
    class User {
        +int user_id
        +string full_name
        +string email
        +string phone
        +string password_hash
        +string role
        +register()
        +login()
    }

    class Hostel {
        +int hostel_id
        +int manager_id
        +string name
        +string location
        +string amenities
        +boolean is_verified
        +addRoom()
    }

    class Room {
        +int room_id
        +int hostel_id
        +string room_number
        +string room_type
        +decimal price_per_bed
        +int total_beds
        +int available_beds
        +checkAvailability()
    }

    class Booking {
        +int booking_id
        +int student_id
        +int room_id
        +string academic_year
        +string status
        +datetime created_at
        +confirmBooking()
        +cancelBooking()
    }

    class Payment {
        +int payment_id
        +int booking_id
        +string paystack_reference
        +decimal amount
        +string status
        +datetime paid_at
        +verifyTransaction()
    }

    User "1" --> "0..*" Hostel : manages
    User "1" --> "0..*" Booking : makes
    Hostel "1" *-- "1..*" Room : contains
    Room "1" --> "0..*" Booking : reserved_in
    Booking "1" --> "0..1" Payment : paid_via
```

## 3. Sequence Diagram (Booking & Paystack Flow)
```mermaid
sequenceDiagram
    actor Student
    participant PHPApp as PHP Web App
    participant MySQL as MySQL Database
    participant Paystack as Paystack Sandbox API

    Student->>PHPApp: Select Room & Click "Book Bed"
    PHPApp->>MySQL: START TRANSACTION: Check available_beds > 0
    MySQL-->>PHPApp: Available (Decrement available_beds, Status = PENDING)
    PHPApp->>Paystack: Initialize Transaction (Amount, Email, Callback URL)
    Paystack-->>Student: Display Sandbox Payment Modal (MoMo / Card)
    Student->>Paystack: Approve Test Payment
    Paystack-->>PHPApp: Redirect to verify_payment.php?reference=...
    PHPApp->>Paystack: GET /transaction/verify/{reference}
    Paystack-->>PHPApp: Status: "success"
    PHPApp->>MySQL: Update Booking = CONFIRMED & Insert Payment Record
    PHPApp-->>Student: Display Booking Receipt
```
