# Software Requirements Specification (SRS)
## Project: Hostel Bookings (USTED Kumasi Campus)

### 1. Introduction
#### 1.1 Purpose
This document specifies the functional and non-functional requirements for **Hostel Bookings**, a web-based platform designed to help students at USTED Kumasi find, reserve, and pay for verified off-campus accommodation safely.

#### 1.2 Scope
The system connects university students with hostel managers around campus (Tanoso, Apatrapa, and IPT Road). It supports room search and filtering, real-time bed reservation, sandbox payment processing via Paystack, and digital receipt generation.

### 2. User Roles & Characteristics
* **Student:** Browses verified hostels, filters available bed spaces, initiates bookings, completes sandbox payments, and views receipts.
* **Hostel Manager:** Registers hostels, adds rooms and bed capacities, updates pricing, and views confirmed student tenants.
* **System Admin:** Verifies listed hostels to prevent fraud and manages platform users.

### 3. Functional Requirements
* **FR-01 (Authentication):** Users shall register and log in using an email address and password with role-based access control (`student`, `manager`, `admin`).
* **FR-02 (Hostel Search & Filter):** Students shall filter verified hostels by location (e.g., Tanoso, Tanoso-Apatrapa), room capacity (`1-in-a-room`, `2-in-a-room`, `4-in-a-room`), price range, and amenities.
* **FR-03 (Bed Reservation):** Students shall reserve an available bed space, which temporarily decrements `available_beds` and sets booking status to `PENDING`.
* **FR-04 (Payment Integration):** The system shall redirect students to the Paystack Sandbox checkout and update booking status to `CONFIRMED` upon successful payment verification.
* **FR-05 (Booking Management):** Hostel managers shall view tenant rosters; students shall view and print digital booking receipts.

### 4. Non-Functional Requirements
* **NFR-01 (Concurrency & Data Integrity):** MySQL InnoDB transactions shall prevent two students from booking the last remaining bed simultaneously.
* **NFR-02 (Security):** Passwords must be hashed using PHP `password_hash()` (bcrypt), and API keys stored securely outside public version control.
* **NFR-03 (Usability):** The interface must be mobile-responsive so students can book easily on smartphones.
* **NFR-04 (Performance):** Search and filter queries shall return results within 2 seconds under normal load.
