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

## **Kairos: Student & Recruiter Part-Time Job Portal**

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

1. [Entity-Relationship Diagram (ERD)](#1-entity-relationship-diagram-erd)
2. [Database Schema](#2-database-schema)
3. [Use Case Implementation](#3-use-case-implementation)

---

## 1. Entity-Relationship Diagram (ERD)

### a. Entities
- **`USERS` (Supertype)**: Common authentication attributes for all portal users (`Student` and `Recruiter`).
- **`STUDENTS` (Subtype)**: Academic profile and resume details for student applicants.
- **`RECRUITERS` (Subtype)**: Employer profile details for hiring representatives.
- **`JOBS`**: Part-time job listings posted by recruiters.
- **`APPLICATIONS`**: Application records submitted by students for specific jobs.

### b. Attributes
- **`USERS`**: `user_id` (PK), `full_name`, `email` (UNIQUE), `password_hash`, `role`, `created_at`
- **`STUDENTS`**: `student_id` (PK/FK), `college`, `course`, `availability`, `bio`, `resume_label`, `resume_url`, `profile_image_url`
- **`RECRUITERS`**: `recruiter_id` (PK/FK), `company_name`, `job_title`, `industry`
- **`JOBS`**: `job_id` (PK), `recruiter_id` (FK), `title`, `work_type`, `location`, `hours_per_week`, `pay_rate`, `vacancies`, `description`, `status`, `created_at`
- **`APPLICATIONS`**: `application_id` (PK), `job_id` (FK), `student_id` (FK), `status`, `auto_rejected`, `rejected_reason`, `decision_email_sent`, `applied_at`

### c. Relationships & d. Cardinality
- **`USERS` → `STUDENTS` / `RECRUITERS` (`1:1`, Disjoint Total Specialization)**: Every user is either a `Student` or a `Recruiter`, never both.
- **`RECRUITERS` → `JOBS` (`1:N`)**: One recruiter can post multiple jobs, while each job is posted by exactly one recruiter.
- **`STUDENTS` ↔ `JOBS` via `APPLICATIONS` (`M:N`)**: A student can apply to multiple jobs and a job can receive multiple applications, with `UNIQUE(job_id, student_id)` preventing duplicate applications for the same role.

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
<p align="center"><em>Figure 1: Enhanced Entity-Relationship (EER) Disjoint Total Specialization Diagram</em></p>

```mermaid
erDiagram
    USERS ||--o| STUDENTS : "specializes (1:1)"
    USERS ||--o| RECRUITERS : "specializes (1:1)"
    RECRUITERS ||--o{ JOBS : "posts (1:N)"
    STUDENTS ||--o{ APPLICATIONS : "submits (1:N)"
    JOBS ||--o{ APPLICATIONS : "receives (1:N)"
```
<p align="center"><em>Figure 2: Entity-Relationship Diagram (ERD) of the Kairos Database</em></p>

---

## 2. Database Schema

The normalized relational schema is implemented in [`schema.sql`](./schema.sql) and populated with demo records in [`seed.sql`](./seed.sql).

### a. Tables, b. Columns & Constraints, and c. Relationships

| Table Name | Primary Key | Foreign Key(s) & Referential Action | Key Columns & Constraints |
| :--- | :--- | :--- | :--- |
| `users` | `user_id` | — | `full_name`, `email` (`UNIQUE`), `password_hash`, `role` (`ENUM('Student','Recruiter')`), `created_at` |
| `students` | `student_id` | `student_id → users(user_id)` `ON DELETE CASCADE` | `college`, `course`, `availability` (`NOT NULL`), `bio`, `resume_label`, `resume_url`, `profile_image_url` |
| `recruiters` | `recruiter_id` | `recruiter_id → users(user_id)` `ON DELETE CASCADE` | `company_name`, `job_title`, `industry` (`NOT NULL`) |
| `jobs` | `job_id` | `recruiter_id → recruiters(recruiter_id)` `ON DELETE CASCADE` | `title`, `work_type` (`ENUM`), `location`, `hours_per_week`, `pay_rate` (`CHECK > 0`), `vacancies` (`CHECK >= 0`), `status` (`ENUM('Active','Paused')`) |
| `applications` | `application_id` | `job_id → jobs(job_id)`, `student_id → students(student_id)` `ON DELETE CASCADE` | `UNIQUE(job_id, student_id)`, `status` (`ENUM('Applied','Accepted','Rejected')`), `auto_rejected`, `rejected_reason`, `decision_email_sent`, `applied_at` |

<p align="center"><em>Table 1: Normalized Relational Schema (3NF / BCNF)</em></p>

### Normalization Summary (1NF → 2NF → 3NF → BCNF)
- **1NF**: All attributes store atomic values; no repeating groups exist.
- **2NF**: Every table has a single-column primary key, eliminating partial dependencies.
- **3NF / BCNF**: Every non-key attribute depends only on the superkey of its table (`user_id`, `student_id`, `recruiter_id`, `job_id`, `application_id`), eliminating transitive dependencies (e.g., `company_name` and `industry` live in `recruiters` rather than repeating per job).

---

## 3. Use Case Implementation

All 5 easy Procedural SQL use cases (one for each required technique: **Stored Procedure**, **Stored Function**, **Cursor**, **Trigger**, and **Exception Handling & Control Structures**) are implemented in [`use_cases.sql`](./use_cases.sql).

### Use Case 1: Stored Procedure — Filter Active Jobs by Work Type
- **Statement**: Display all active jobs matching a given work type (`'Remote'`, `'Hybrid'`, or `'On-site'`), sorted by pay rate.
- **Object**: `sp_get_jobs_by_work_type(IN p_work_type)`
- **Purpose & Working**: Accepts an `IN` parameter (`p_work_type`) and reuses a parameterized `SELECT` query so users can filter active jobs without rewriting SQL.
- **Test Case**: `CALL sp_get_jobs_by_work_type('Remote');`

### Use Case 2: Stored Function — Count Student Applications
- **Statement**: Return the total number of job applications submitted by a given student.
- **Object**: `fn_count_student_apps(p_student_id)` (`RETURNS INT`)
- **Purpose & Working**: Counts matching rows in `applications` for `p_student_id` and returns a single integer value that can be called directly inside any `SELECT` statement.
- **Test Case**: `SELECT u.user_id, u.full_name, fn_count_student_apps(u.user_id) AS total_applications FROM users u WHERE u.role = 'Student' LIMIT 5;`

### Use Case 3: Cursor — List Active Job Titles
- **Statement**: Loop through active jobs one row at a time using a cursor and combine their titles into a single comma-separated list.
- **Object**: `sp_list_active_job_titles()`
- **Purpose & Working**: Declares `cur_titles CURSOR` and a `CONTINUE HANDLER FOR NOT FOUND` to set `v_done = TRUE`. Inside `LOOP`, `FETCH` reads each title, appends it to `v_list`, and exits cleanly when all rows are processed.
- **Test Case**: `CALL sp_list_active_job_titles();`

### Use Case 4: Trigger — Auto-Fill Default Rejection Reason
- **Statement**: Whenever an application's status is updated to `'Rejected'` without a reason, automatically set `rejected_reason` to `'Not selected'`.
- **Object**: `trg_set_default_reject_reason` (`BEFORE UPDATE ON applications`)
- **Purpose & Working**: Runs automatically before any `UPDATE` on `applications`. If `NEW.status = 'Rejected' AND NEW.rejected_reason IS NULL`, it assigns `'Not selected'` before the row is saved.
- **Test Case**: `UPDATE applications SET status = 'Rejected' WHERE application_id = 3;` followed by `SELECT application_id, status, rejected_reason FROM applications WHERE application_id = 3;`

### Use Case 5: Exception Handling & Control Structures — Classify Job Pay
- **Statement**: Classify a job's pay rate into `'High Pay'`, `'Standard Pay'`, or `'Entry Pay'`, and handle missing job IDs gracefully without crashing.
- **Object**: `sp_check_job_pay(IN p_job_id)`
- **Purpose & Working**: Uses `IF / ELSEIF / ELSE` control flow to categorize `pay_rate`, and `DECLARE EXIT HANDLER FOR NOT FOUND` to catch missing `job_id` lookups and return `'Error: Job ID not found.'`.
- **Test Cases**: `CALL sp_check_job_pay(1);` *(returns `'High Pay'`)* and `CALL sp_check_job_pay(999);` *(returns `'Error: Job ID not found.'`)*.
