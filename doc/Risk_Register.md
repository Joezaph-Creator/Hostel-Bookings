# Risk Register — Hostel Bookings

| ID | Risk Description | Category | Likelihood | Impact | Mitigation Strategy | Owner | Status |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| R-01 | Two students book the last bed in a room simultaneously | Technical | Medium | High | Wrap bed reservation in a MySQL InnoDB transaction (`FOR UPDATE`) and decrement `available_beds` immediately. | Lead Dev | Open |
| R-02 | Paystack sandbox API downtime or callback error | External API | Medium | High | Add a manual "Verify Payment" fallback button calling Paystack's `/transaction/verify/{reference}` endpoint. | Lead Dev | Open |
| R-03 | Uneven GitHub commit history across team members | Process | High | High | Require feature branches (`feat/...`, `docs/...`) and Pull Requests for every task; review commit logs weekly. | Project Manager | Open |
| R-04 | Knowledge loss during 3-week role rotations | Team | Medium | Medium | Hold a 20-minute handoff meeting at the end of Week 3 and Week 6; keep `README.md` setup steps current. | Doc Lead | Open |
| R-05 | Scope creep delaying testing before Week 6 | Schedule | Medium | Medium | Lock core features at 4 items (Auth, Search, Bed Reservation, Paystack Checkout) until tests pass. | Project Manager | Open |
