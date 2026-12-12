-- ============================================================================
-- Kairos: Student & Recruiter Part-Time Job Portal
-- Normalized Relational Database Schema (3NF / BCNF) - MySQL 8.0+
-- ============================================================================

DROP DATABASE IF EXISTS kairos_db;
CREATE DATABASE kairos_db;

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
);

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
);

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
);

-- ----------------------------------------------------------------------------
-- 4. JOBS (1:N with RECRUITERS)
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
);

-- ----------------------------------------------------------------------------
-- 5. APPLICATIONS (M:N Resolution between JOBS & STUDENTS)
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
);


