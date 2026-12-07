-- ============================================================================
-- Kairos: Student & Recruiter Part-Time Job & Skill Exchange Portal
-- Normalized Relational Database Schema (3NF) - MySQL 8.0+
-- ============================================================================

DROP DATABASE IF EXISTS kairos_db;
CREATE DATABASE kairos_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE kairos_db;

-- ----------------------------------------------------------------------------
-- 1. USERS (Supertype for EER Disjoint Total Specialization)
-- ----------------------------------------------------------------------------
CREATE TABLE users (
  user_id       BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  full_name     VARCHAR(120) NOT NULL,
  email         VARCHAR(160) NOT NULL,
  password_hash VARCHAR(255) NOT NULL,
  role          ENUM('Student', 'Recruiter') NOT NULL,
  created_at    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT uq_users_email UNIQUE (email)
) ENGINE=InnoDB;

-- ----------------------------------------------------------------------------
-- 2. STUDENTS (Subtype of USERS, 1:1)
-- ----------------------------------------------------------------------------
CREATE TABLE students (
  student_id        BIGINT UNSIGNED PRIMARY KEY,
  college           VARCHAR(160) NOT NULL,
  course            VARCHAR(100) NOT NULL,
  availability      VARCHAR(60)  NOT NULL,
  bio               TEXT NULL,
  resume_label      VARCHAR(200) NULL,
  resume_url        VARCHAR(500) NULL,
  profile_image_url VARCHAR(500) NULL,
  CONSTRAINT fk_students_user
    FOREIGN KEY (student_id) REFERENCES users(user_id)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ----------------------------------------------------------------------------
-- 3. RECRUITERS (Subtype of USERS, 1:1)
-- ----------------------------------------------------------------------------
CREATE TABLE recruiters (
  recruiter_id BIGINT UNSIGNED PRIMARY KEY,
  company_name VARCHAR(150) NOT NULL,
  job_title    VARCHAR(100) NOT NULL,
  industry     VARCHAR(100) NOT NULL,
  CONSTRAINT fk_recruiters_user
    FOREIGN KEY (recruiter_id) REFERENCES users(user_id)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ----------------------------------------------------------------------------
-- 4. COMPANY PROFILES (1:1 with RECRUITERS)
-- ----------------------------------------------------------------------------
CREATE TABLE company_profiles (
  company_id       BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  recruiter_id     BIGINT UNSIGNED NOT NULL,
  company_name     VARCHAR(150) NOT NULL,
  company_address  VARCHAR(255) NOT NULL,
  instagram_handle VARCHAR(80)  NULL,
  company_email    VARCHAR(160) NOT NULL,
  about_text       TEXT NOT NULL,
  submitted_at     TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT uq_company_recruiter UNIQUE (recruiter_id),
  CONSTRAINT fk_company_recruiter
    FOREIGN KEY (recruiter_id) REFERENCES recruiters(recruiter_id)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ----------------------------------------------------------------------------
-- 5. COMPANY MANAGERS (Weak/Child Entity of COMPANY_PROFILES, 1:N)
-- ----------------------------------------------------------------------------
CREATE TABLE company_managers (
  manager_id    BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  company_id    BIGINT UNSIGNED NOT NULL,
  manager_name  VARCHAR(120) NOT NULL,
  manager_email VARCHAR(160) NOT NULL,
  CONSTRAINT uq_company_manager_email UNIQUE (company_id, manager_email),
  CONSTRAINT fk_manager_company
    FOREIGN KEY (company_id) REFERENCES company_profiles(company_id)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ----------------------------------------------------------------------------
-- 6. STUDENT SKILLS (1NF Atomic Multi-Valued Attribute Resolution, 1:N)
-- ----------------------------------------------------------------------------
CREATE TABLE student_skills (
  skill_id   BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  student_id BIGINT UNSIGNED NOT NULL,
  skill_name VARCHAR(80) NOT NULL,
  CONSTRAINT uq_student_skill UNIQUE (student_id, skill_name),
  CONSTRAINT fk_skill_student
    FOREIGN KEY (student_id) REFERENCES students(student_id)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ----------------------------------------------------------------------------
-- 7. STUDENT PROJECTS (1:N with STUDENTS)
-- ----------------------------------------------------------------------------
CREATE TABLE student_projects (
  project_id  BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  student_id  BIGINT UNSIGNED NOT NULL,
  title       VARCHAR(150) NOT NULL,
  stack       VARCHAR(160) NOT NULL,
  description TEXT NOT NULL,
  repo_url    VARCHAR(400) NULL,
  live_url    VARCHAR(400) NULL,
  CONSTRAINT fk_project_student
    FOREIGN KEY (student_id) REFERENCES students(student_id)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ----------------------------------------------------------------------------
-- 8. JOBS (1:N with RECRUITERS)
-- ----------------------------------------------------------------------------
CREATE TABLE jobs (
  job_id         BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  recruiter_id   BIGINT UNSIGNED NOT NULL,
  title          VARCHAR(150) NOT NULL,
  work_type      ENUM('On-site', 'Hybrid', 'Remote') NOT NULL,
  location       VARCHAR(180) NOT NULL,
  hours_per_week VARCHAR(60)  NOT NULL,
  pay_rate       DECIMAL(10, 2) NOT NULL,
  vacancies      INT NOT NULL DEFAULT 1,
  description    TEXT NOT NULL,
  status         ENUM('Active', 'Paused') NOT NULL DEFAULT 'Active',
  created_at     TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT chk_jobs_pay       CHECK (pay_rate > 0),
  CONSTRAINT chk_jobs_vacancies CHECK (vacancies >= 0),
  CONSTRAINT fk_jobs_recruiter
    FOREIGN KEY (recruiter_id) REFERENCES recruiters(recruiter_id)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ----------------------------------------------------------------------------
-- 9. APPLICATIONS (M:N Resolution between JOBS & STUDENTS)
-- ----------------------------------------------------------------------------
CREATE TABLE applications (
  application_id      BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  job_id              BIGINT UNSIGNED NOT NULL,
  student_id          BIGINT UNSIGNED NOT NULL,
  status              ENUM('Applied', 'Accepted', 'Rejected') NOT NULL DEFAULT 'Applied',
  auto_rejected       BOOLEAN NOT NULL DEFAULT FALSE,
  rejected_reason     VARCHAR(255) NULL,
  decision_email_sent BOOLEAN NOT NULL DEFAULT FALSE,
  applied_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT uq_application_pair UNIQUE (job_id, student_id),
  CONSTRAINT fk_app_job
    FOREIGN KEY (job_id) REFERENCES jobs(job_id)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_app_student
    FOREIGN KEY (student_id) REFERENCES students(student_id)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ----------------------------------------------------------------------------
-- 10. SAVED JOBS (M:N Bookmark Table)
-- ----------------------------------------------------------------------------
CREATE TABLE saved_jobs (
  student_id BIGINT UNSIGNED NOT NULL,
  job_id     BIGINT UNSIGNED NOT NULL,
  saved_at   TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (student_id, job_id),
  CONSTRAINT fk_saved_student
    FOREIGN KEY (student_id) REFERENCES students(student_id)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_saved_job
    FOREIGN KEY (job_id) REFERENCES jobs(job_id)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ----------------------------------------------------------------------------
-- 11. RECENTLY VIEWED JOBS (M:N History Table)
-- ----------------------------------------------------------------------------
CREATE TABLE recently_viewed_jobs (
  student_id BIGINT UNSIGNED NOT NULL,
  job_id     BIGINT UNSIGNED NOT NULL,
  viewed_at  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (student_id, job_id),
  CONSTRAINT fk_recent_student
    FOREIGN KEY (student_id) REFERENCES students(student_id)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_recent_job
    FOREIGN KEY (job_id) REFERENCES jobs(job_id)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ----------------------------------------------------------------------------
-- 12. SKILL SESSIONS (Peer-to-Peer Workshops Hosted by Students, 1:N)
-- ----------------------------------------------------------------------------
CREATE TABLE skill_sessions (
  session_id       BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  host_student_id  BIGINT UNSIGNED NOT NULL,
  title            VARCHAR(160) NOT NULL,
  topic            ENUM('Development', 'Design', 'Career') NOT NULL,
  level            ENUM('Beginner', 'Intermediate', 'All levels') NOT NULL,
  schedule_time    VARCHAR(80) NOT NULL,
  duration_minutes INT NOT NULL,
  seats            INT NOT NULL,
  fee_inr          INT NOT NULL DEFAULT 99,
  color_tag        VARCHAR(30) NOT NULL DEFAULT 'teal',
  description      TEXT NOT NULL,
  meeting_link     VARCHAR(500) NULL,
  created_at       TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT chk_session_duration CHECK (duration_minutes BETWEEN 1 AND 720),
  CONSTRAINT chk_session_seats    CHECK (seats BETWEEN 0 AND 20),
  CONSTRAINT chk_session_fee      CHECK (fee_inr BETWEEN 9 AND 299),
  CONSTRAINT fk_session_host
    FOREIGN KEY (host_student_id) REFERENCES students(student_id)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ----------------------------------------------------------------------------
-- 13. SESSION BOOKINGS (Students Booking Skill Sessions, 1:N)
-- ----------------------------------------------------------------------------
CREATE TABLE session_bookings (
  booking_id          BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  session_id          BIGINT UNSIGNED NOT NULL,
  student_id          BIGINT UNSIGNED NOT NULL,
  booking_status      ENUM('Booked', 'Cancelled') NOT NULL DEFAULT 'Booked',
  razorpay_payment_id VARCHAR(100) NULL,
  amount_paid         DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
  booked_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT chk_booking_amount CHECK (amount_paid >= 0),
  CONSTRAINT fk_booking_session
    FOREIGN KEY (session_id) REFERENCES skill_sessions(session_id)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_booking_student
    FOREIGN KEY (student_id) REFERENCES students(student_id)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ----------------------------------------------------------------------------
-- 14. SESSION REFUNDS (1:0..1 with SESSION_BOOKINGS)
-- ----------------------------------------------------------------------------
CREATE TABLE session_refunds (
  refund_id        VARCHAR(40) PRIMARY KEY,
  booking_id       BIGINT UNSIGNED NOT NULL,
  amount           DECIMAL(10, 2) NOT NULL,
  status           ENUM('Processing', 'Completed') NOT NULL DEFAULT 'Processing',
  expected_arrival VARCHAR(80) NOT NULL DEFAULT '2-3 working days',
  created_at       TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT uq_refund_booking UNIQUE (booking_id),
  CONSTRAINT chk_refund_amount CHECK (amount > 0),
  CONSTRAINT fk_refund_booking
    FOREIGN KEY (booking_id) REFERENCES session_bookings(booking_id)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ----------------------------------------------------------------------------
-- 15. NOTIFICATIONS (1:N with USERS Supertype)
-- ----------------------------------------------------------------------------
CREATE TABLE notifications (
  notification_id   BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  recipient_user_id BIGINT UNSIGNED NOT NULL,
  title             VARCHAR(160) NOT NULL,
  body              TEXT NOT NULL,
  type              ENUM('application', 'session', 'portfolio', 'system') NOT NULL DEFAULT 'system',
  is_read           BOOLEAN NOT NULL DEFAULT FALSE,
  created_at        TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_notification_user
    FOREIGN KEY (recipient_user_id) REFERENCES users(user_id)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;
