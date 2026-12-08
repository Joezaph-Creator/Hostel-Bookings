# Sprint Plans — Hostel Bookings (8-Week Schedule)

## Sprint 1 (Weeks 1–2): Planning, SRS, UML & Database Design
- **Goal:** Establish repository, finalize requirements, design MySQL schema, and draft UML diagrams.
- **Tasks:**
  - [x] Initialize `Hostel-Bookings` GitHub repo and invite all members.
  - [x] Write and test `database/schema.sql` with USTED Kumasi (Tanoso/Apatrapa) seed data.
  - [ ] Finalize `docs/SRS.md` with functional and non-functional requirements.
  - [ ] Complete Use Case, Class, and Sequence diagrams in `docs/UML_Diagrams.md`.
  - [ ] Complete architecture and ERD in `docs/Design_Document.md`.

## Sprint 2 (Weeks 3–4): Database Connection, Auth & Core Booking Features
- **Goal:** Build working registration/login, hostel search, and concurrency-safe bed reservation in PHP.
- **Tasks:**
  - [ ] Set up local XAMPP/Laragon environment and connect PHP PDO to MySQL (`config/db.php`).
  - [ ] Implement Student, Hostel Manager, and Admin registration & login (`register.php`, `login.php`).
  - [ ] Build hostel & room search/filtering page (`index.php`, `hostel_details.php`).
  - [ ] Build bed reservation logic with InnoDB row locking (`book_bed.php`).

## Sprint 3 (Weeks 5–6): Paystack Sandbox Integration & Testing
- **Goal:** Integrate Paystack test payments, generate receipts, and fix UI/logic bugs.
- **Tasks:**
  - [ ] Connect Paystack Sandbox checkout and transaction verification (`verify_payment.php`).
  - [ ] Generate digital booking receipts on `student_dashboard.php`.
  - [ ] Execute manual test cases in `docs/Test_Plan.md` and fix UI/validation bugs.

## Sprint 4 (Weeks 7–8): Automated Tests, Final Docs & Demo
- **Goal:** Complete automated test suite, polish documentation, and prepare 10-minute presentation.
- **Tasks:**
  - [ ] Write and run automated PHP unit/integration tests in `tests/`.
  - [ ] Finalize `SRS.md`, `Risk_Register.md`, and `Test_Plan.md` with test results.
  - [ ] Rehearse 10-minute live demo and submit individual one-page reflections.
