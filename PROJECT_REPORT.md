<!-- ========================================================================
     TITLE PAGE (Format per 24CSE0209 Guidelines - Page 3 & Page 4)
     Export Guidelines:
     - Font: Times New Roman
     - Heading: 16pt Bold, Align Left
     - Subheading: 14pt Bold, Align Left
     - Paragraph: 12pt Normal, Justify, Line Spacing: 1.5
     - Table/Figure Captions: 10pt Normal, Align Center
     ======================================================================== -->

<div align="center">

# Database Management System (24CSE0209)
### Semester-III (Batch-2025)

## **Kairos: Student & Recruiter Part-Time Job & Skill Exchange Portal**

---

**Supervised By:**  
*[Faculty Name]*  

**Submitted By:**  
*[Student Name(s), Roll Number(s), Group]*  

**Department of Computer Science and Engineering**  
Chitkara University Institute of Engineering & Technology,  
Chitkara University, Punjab

</div>

---

## Table of Contents

1. [Introduction & Case Study](#1-introduction--case-study)
2. [E-R & EER (EAR) Diagrams](#2-e-r--eer-ear-diagrams)
3. [Database Schema & Normalization](#3-database-schema--normalization)
4. [Use Cases (Problem Statements, Procedural SQL & Outputs)](#4-use-cases-problem-statements-procedural-sql--outputs)

---

## 1. Introduction & Case Study

**Kairos** is a dual-role campus opportunity platform designed to connect college students looking for flexible part-time employment and peer-to-peer skill workshops with verified local recruiters.

### Problem Statement
College students often struggle to find flexible, verified part-time roles tailored to their class schedules, while local startups and businesses lack a structured pipeline to evaluate student portfolios. Additionally, peer skill workshops need seat-capacity management, payment tracking, and cancellation/refund rules.

### Identified Entities & System Requirements
- **Users (`users`)**: Unified authentication supertype for both roles (`Student`, `Recruiter`) and notification delivery.
- **Students (`students`)**: Stores academic profile, bio, resume metadata, and profile photo, along with multi-valued **Skills (`student_skills`)** and **Projects (`student_projects`)**.
- **Recruiters (`recruiters`)** & **Company Profiles (`company_profiles`, `company_managers`)**: Stores employer details, public "About Us" descriptions, and authorized hiring managers.
- **Jobs (`jobs`)** & **Applications (`applications`)**: Manages part-time listings, vacancy limits, and application statuses (`Applied`, `Accepted`, `Rejected`). When vacancies reach `0`, the listing automatically pauses and remaining pending applications are auto-rejected.
- **Saved & Recently Viewed Jobs (`saved_jobs`, `recently_viewed_jobs`)**: Tracks student bookmarks and browsing history.
- **Skill Exchange (`skill_sessions`, `session_bookings`, `session_refunds`)**: Allows students to host paid micro-workshops (`₹9–₹299`), book seats with Razorpay payment IDs, share private meeting links, and process refunds (`rfnd_...`) on eligible cancellations.
- **Notifications (`notifications`)**: Delivers status updates to users.

---

## 2. E-R & EER (EAR) Diagrams

```mermaid
flowchart TD
    Users["USER (Supertype)
    PK: user_id | email (UNIQUE) | full_name | password_hash | role"]
    Circle(("d"))
    Students["STUDENT (Subtype)
    PK/FK: student_id -> users.user_id
    college | course | availability | bio | resume_label"]
    Recruiters["RECRUITER (Subtype)
    PK/FK: recruiter_id -> users.user_id
    company_name | job_title | industry"]

    Users === Circle
    Circle -->|"role = 'Student'"| Students
    Circle -->|"role = 'Recruiter'"| Recruiters
```
<p align="center"><em>Figure 1: Enhanced Entity-Relationship (EAR) Disjoint Total Specialization Diagram for Users</em></p>

```mermaid
erDiagram
    USERS ||--o| STUDENTS : "specializes (1:1)"
    USERS ||--o| RECRUITERS : "specializes (1:1)"
    USERS ||--o{ NOTIFICATIONS : "receives (1:N)"

    RECRUITERS ||--o| COMPANY_PROFILES : "owns (1:1)"
    COMPANY_PROFILES ||--|{ COMPANY_MANAGERS : "has weak entity (1:N)"
    RECRUITERS ||--o{ JOBS : "posts (1:N)"

    STUDENTS ||--o{ STUDENT_SKILLS : "lists (1:N)"
    STUDENTS ||--o{ STUDENT_PROJECTS : "builds (1:N)"
    STUDENTS ||--o{ APPLICATIONS : "submits (1:N)"
    JOBS ||--o{ APPLICATIONS : "receives (1:N)"

    STUDENTS ||--o{ SAVED_JOBS : "bookmarks (M:N)"
    JOBS ||--o{ SAVED_JOBS : "bookmarked by (M:N)"

    STUDENTS ||--o{ RECENTLY_VIEWED_JOBS : "views (M:N)"
    JOBS ||--o{ RECENTLY_VIEWED_JOBS : "viewed by (M:N)"

    STUDENTS ||--o{ SKILL_SESSIONS : "hosts (1:N)"
    SKILL_SESSIONS ||--o{ SESSION_BOOKINGS : "has (1:N)"
    STUDENTS ||--o{ SESSION_BOOKINGS : "books (1:N)"
    SESSION_BOOKINGS ||--o| SESSION_REFUNDS : "triggers on cancel (1:0..1)"
```
<p align="center"><em>Figure 2: Complete Entity-Relationship (ER) Diagram of the Kairos Database</em></p>

---

## 3. Database Schema & Normalization

Full DDL is implemented in [`database/schema.sql`](./schema.sql) and populated with **20+ demo records per core table** in [`database/seed.sql`](./seed.sql).

### Relational Mapping Summary

| Table Name | Primary Key | Foreign Key(s) & Referential Action | Key Constraints |
| :--- | :--- | :--- | :--- |
| `users` | `user_id` | — | `UNIQUE(email)`, `ENUM('Student','Recruiter')` |
| `students` | `student_id` | `student_id → users(user_id)` `ON DELETE CASCADE` | `NOT NULL` academic fields |
| `recruiters` | `recruiter_id` | `recruiter_id → users(user_id)` `ON DELETE CASCADE` | `NOT NULL` company fields |
| `company_profiles` | `company_id` | `recruiter_id → recruiters(recruiter_id)` `ON DELETE CASCADE` | `UNIQUE(recruiter_id)` |
| `company_managers` | `manager_id` | `company_id → company_profiles(company_id)` `ON DELETE CASCADE` | `UNIQUE(company_id, manager_email)` |
| `student_skills` | `skill_id` | `student_id → students(student_id)` `ON DELETE CASCADE` | `UNIQUE(student_id, skill_name)` |
| `student_projects` | `project_id` | `student_id → students(student_id)` `ON DELETE CASCADE` | Project details |
| `jobs` | `job_id` | `recruiter_id → recruiters(recruiter_id)` `ON DELETE CASCADE` | `CHECK(pay_rate > 0)`, `CHECK(vacancies >= 0)` |
| `applications` | `application_id` | `job_id → jobs(job_id)`, `student_id → students(student_id)` | `UNIQUE(job_id, student_id)` |
| `saved_jobs` | `(student_id, job_id)` | `student_id → students`, `job_id → jobs` `ON DELETE CASCADE` | Composite PK |
| `recently_viewed_jobs` | `(student_id, job_id)` | `student_id → students`, `job_id → jobs` `ON DELETE CASCADE` | Composite PK |
| `skill_sessions` | `session_id` | `host_student_id → students(student_id)` `ON DELETE CASCADE` | `CHECK(fee_inr BETWEEN 9 AND 299)` |
| `session_bookings` | `booking_id` | `session_id → skill_sessions`, `student_id → students` | `CHECK(amount_paid >= 0)` |
| `session_refunds` | `refund_id` | `booking_id → session_bookings(booking_id)` `ON DELETE CASCADE` | `UNIQUE(booking_id)`, `CHECK(amount > 0)` |
| `notifications` | `notification_id` | `recipient_user_id → users(user_id)` `ON DELETE CASCADE` | `is_read` boolean |

<p align="center"><em>Table 1: ER-to-Relational Model Mapping with Foreign Key Constraints</em></p>

### Normalization Justification (1NF → 2NF → 3NF)
1. **First Normal Form (1NF)**: All attributes are atomic. Multi-valued attributes from the prototype—such as a student's `skills[]` list, `projects[]` list, and a company's `managers[]` list—were extracted into separate tables (`student_skills`, `student_projects`, `company_managers`).
2. **Second Normal Form (2NF)**: Every non-key attribute in composite-key tables (`saved_jobs`, `recently_viewed_jobs`) depends on the entire composite primary key `(student_id, job_id)`, eliminating partial dependencies.
3. **Third Normal Form (3NF)**: Transitive dependencies are eliminated:
   - `company_address`, `instagram_handle`, and `about_text` depend on `company_id` (`company_profiles`) rather than repeating per job in `jobs`.
   - `refund_id`, `amount`, and `expected_arrival` live in `session_refunds` keyed by `booking_id` rather than creating nullable refund columns on active bookings.
   - `full_name` and `email` live once in `users` instead of being duplicated in `applications` or `skill_sessions`.

---

## 4. Use Cases (Problem Statements, Procedural SQL & Outputs)

All procedural SQL implementations are located in [`database/use_cases.sql`](./use_cases.sql).

### Use Case 1: Auto-Pause Job & Auto-Reject Remaining Applications (`Trigger`)
- **Problem Statement**: When a recruiter accepts the final open vacancy of a job (`vacancies` drops from `> 0` to `0`), automatically reject all remaining `'Applied'` applications with reason `'All vacancies filled'`.
- **SQL Implementation**: `trg_jobs_zero_vacancy_autopause` (`AFTER UPDATE ON jobs` with `IF NEW.vacancies = 0 AND OLD.vacancies > 0`).
- **Screenshot / Output**:  
  *[Run `CALL sp_accept_application(1, 21);` then `SELECT * FROM applications WHERE job_id = 1;` and insert screenshot here]*

### Use Case 2: Seat Availability & Self-Booking Guard (`Trigger + Exception Handling`)
- **Problem Statement**: Prevent a student from booking their own hosted session or booking a session with `0` seats left.
- **SQL Implementation**: `trg_before_booking_validate` (`BEFORE INSERT ON session_bookings` using `SIGNAL SQLSTATE '45000'`).
- **Screenshot / Output**:  
  *[Attempt booking your own session and insert error output screenshot here]*

### Use Case 3: Accept Candidate Atomically (`Stored Procedure + Transaction + Exception Handler`)
- **Problem Statement**: Ensure only the owning recruiter can accept a pending application, decrement `vacancies`, pause the job at `0`, and insert a notification inside an atomic transaction.
- **SQL Implementation**: `sp_accept_application(p_application_id, p_recruiter_id)` with `START TRANSACTION`, `FOR UPDATE`, `EXIT HANDLER FOR SQLEXCEPTION`, `ROLLBACK`, and `COMMIT`.
- **Screenshot / Output**:  
  *[Run `CALL sp_accept_application(3, 21);` and insert screenshot here]*

### Use Case 4: Paid Skill Session Booking (`Stored Procedure + Active Duplicate Check`)
- **Problem Statement**: Validate Razorpay payment amount against `fee_inr`, allow rebooking if a previous booking was `'Cancelled'`, block duplicate active bookings, decrement seats, and notify the student.
- **SQL Implementation**: `sp_book_skill_session(p_student_id, p_session_id, p_payment_id, p_amount)`.
- **Screenshot / Output**:  
  *[Run `CALL sp_book_skill_session(4, 101, 'pay_live_999', 99.00);` and insert screenshot here]*

### Use Case 5: Cancel Booking & Initiate Refund (`Stored Procedure + Control Structures`)
- **Problem Statement**: Lock cancellation once a host publishes a `meeting_link`; otherwise mark booking `'Cancelled'`, restore 1 seat, and insert a `rfnd_...` record in `session_refunds`.
- **SQL Implementation**: `sp_cancel_skill_booking(p_student_id, p_session_id)`.
- **Screenshot / Output**:  
  *[Run `CALL sp_cancel_skill_booking(4, 101);` and insert screenshot here]*

### Use Case 6: Net Host Earnings & Student Acceptance Rate (`Stored Functions`)
- **Problem Statement**: Compute a host's net earnings from active paid bookings and each student's job acceptance percentage safely (handling `0` applications).
- **SQL Implementation**: `fn_net_host_earnings(p_host_student_id)` and `fn_student_acceptance_rate(p_student_id)`.
- **Screenshot / Output**:  
  *[Run Section 8C query in `use_cases.sql` and insert screenshot here]*

### Use Case 7: Recruiter Hiring Summary Report (`Explicit Cursor + Loop`)
- **Problem Statement**: Iterate through every job posted by a recruiter using a database cursor to compile total applicants, accepted hires, and remaining vacancies per role.
- **SQL Implementation**: `sp_recruiter_hiring_report(p_recruiter_id)` using `DECLARE cur_jobs CURSOR`, `DECLARE CONTINUE HANDLER FOR NOT FOUND`, `OPEN`, `LOOP`/`FETCH`, and `CLOSE`.
- **Screenshot / Output**:  
  *[Run `CALL sp_recruiter_hiring_report(21);` and insert screenshot here]*

### Use Case 8: Active Jobs & Seed Row Count Verification (`Joins & Aggregations`)
- **Problem Statement**: Display all active jobs with company names and total applicant counts, and verify 20+ demo records across core tables.
- **SQL Implementation**: Sections 8A & 8B in `use_cases.sql`.
- **Screenshot / Output**:  
  *[Run Sections 8A & 8B in `use_cases.sql` and insert screenshot here]*
