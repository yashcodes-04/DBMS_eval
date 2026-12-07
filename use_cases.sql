-- ============================================================================
-- Kairos Procedural SQL & Analytical Use Cases (24CSE0209 Rubric - 15 Marks)
-- Covers: Stored Procedures, Stored Functions, Triggers, Cursors,
--         Exception Handling (SIGNAL / EXIT HANDLER), Control Structures, Joins
-- Run AFTER database/schema.sql and database/seed.sql
-- ============================================================================

USE kairos_db;

-- Clean up existing routines/triggers for idempotent re-runs
DROP TRIGGER IF EXISTS trg_jobs_zero_vacancy_autopause;
DROP TRIGGER IF EXISTS trg_before_booking_validate;
DROP PROCEDURE IF EXISTS sp_accept_application;
DROP PROCEDURE IF EXISTS sp_book_skill_session;
DROP PROCEDURE IF EXISTS sp_cancel_skill_booking;
DROP PROCEDURE IF EXISTS sp_recruiter_hiring_report;
DROP FUNCTION IF EXISTS fn_net_host_earnings;
DROP FUNCTION IF EXISTS fn_student_acceptance_rate;

DELIMITER $$

-- ============================================================================
-- USE CASE 1: Trigger — Auto-Pause Job & Auto-Reject Remaining Applicants
-- Concept: AFTER UPDATE Trigger + IF/ELSE Control Structure
-- Problem Statement: When a job's vacancies drop to 0, automatically pause the
-- listing and auto-reject any remaining 'Applied' applications with a reason.
-- ============================================================================
CREATE TRIGGER trg_jobs_zero_vacancy_autopause
AFTER UPDATE ON jobs
FOR EACH ROW
BEGIN
  IF NEW.vacancies = 0 AND OLD.vacancies > 0 THEN
    UPDATE applications
    SET status = 'Rejected',
        auto_rejected = TRUE,
        rejected_reason = 'All vacancies filled'
    WHERE job_id = NEW.job_id
      AND status = 'Applied';
  END IF;
END$$

-- ============================================================================
-- USE CASE 2: Trigger — Validate Seat Availability & Prevent Self-Booking
-- Concept: BEFORE INSERT Trigger + SIGNAL SQLSTATE Exception Handling
-- Problem Statement: Before inserting a skill session booking, ensure the
-- session exists, has available seats > 0, and the learner is not the host.
-- ============================================================================
CREATE TRIGGER trg_before_booking_validate
BEFORE INSERT ON session_bookings
FOR EACH ROW
BEGIN
  DECLARE v_host_id BIGINT UNSIGNED;
  DECLARE v_seats   INT;

  SELECT host_student_id, seats
    INTO v_host_id, v_seats
  FROM skill_sessions
  WHERE session_id = NEW.session_id;

  IF v_host_id IS NULL THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Skill session does not exist.';
  ELSEIF v_host_id = NEW.student_id THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'You cannot book your own skill session.';
  ELSEIF NEW.booking_status = 'Booked' AND v_seats <= 0 THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'No seats left for this skill session.';
  END IF;
END$$

-- ============================================================================
-- USE CASE 3: Stored Procedure — Accept Candidate with Transaction & Error Handling
-- Concept: Stored Procedure + Transaction + EXIT HANDLER + IF/ELSE + SIGNAL
-- Problem Statement: Allow an authorized recruiter to accept a pending
-- application, atomically decrement job vacancies, pause the job if vacancies
-- reach 0 (triggering auto-rejections), and notify the student.
-- ============================================================================
CREATE PROCEDURE sp_accept_application(
  IN p_application_id BIGINT UNSIGNED,
  IN p_recruiter_id   BIGINT UNSIGNED
)
BEGIN
  DECLARE v_job_id       BIGINT UNSIGNED;
  DECLARE v_student_id   BIGINT UNSIGNED;
  DECLARE v_owner_id     BIGINT UNSIGNED;
  DECLARE v_app_status   VARCHAR(20);
  DECLARE v_vacancies    INT;
  DECLARE v_job_title    VARCHAR(150);

  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    RESIGNAL;
  END;

  START TRANSACTION;

  SELECT a.job_id, a.student_id, a.status, j.recruiter_id, j.vacancies, j.title
    INTO v_job_id, v_student_id, v_app_status, v_owner_id, v_vacancies, v_job_title
  FROM applications a
  INNER JOIN jobs j ON j.job_id = a.job_id
  WHERE a.application_id = p_application_id
  FOR UPDATE;

  IF v_job_id IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Application not found.';
  ELSEIF v_owner_id <> p_recruiter_id THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Unauthorized recruiter for this job.';
  ELSEIF v_app_status <> 'Applied' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Decision is final and already recorded.';
  ELSEIF v_vacancies <= 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'All vacancies for this role are already filled.';
  END IF;

  UPDATE applications
  SET status = 'Accepted'
  WHERE application_id = p_application_id;

  UPDATE jobs
  SET vacancies = vacancies - 1,
      status = IF(vacancies - 1 = 0, 'Paused', status)
  WHERE job_id = v_job_id;

  INSERT INTO notifications (recipient_user_id, title, body, type)
  VALUES (
    v_student_id,
    'Application accepted',
    CONCAT('Your application for ', v_job_title, ' was accepted.'),
    'application'
  );

  COMMIT;

  SELECT application_id, job_id, student_id, status
  FROM applications
  WHERE application_id = p_application_id;
END$$

-- ============================================================================
-- USE CASE 4: Stored Procedure — Book Paid Skill Session (Rebooking Safe)
-- Concept: Stored Procedure + Transaction + Duplicate Active Check + Exception
-- Problem Statement: Book a paid skill session with Razorpay payment_id,
-- allowing students who previously cancelled to rebook without being blocked
-- by historical 'Cancelled' records, while preventing duplicate active bookings.
-- ============================================================================
CREATE PROCEDURE sp_book_skill_session(
  IN p_student_id BIGINT UNSIGNED,
  IN p_session_id BIGINT UNSIGNED,
  IN p_payment_id VARCHAR(100),
  IN p_amount     DECIMAL(10, 2)
)
BEGIN
  DECLARE v_fee         INT;
  DECLARE v_title       VARCHAR(160);
  DECLARE v_active_cnt  INT DEFAULT 0;

  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    RESIGNAL;
  END;

  START TRANSACTION;

  SELECT fee_inr, title
    INTO v_fee, v_title
  FROM skill_sessions
  WHERE session_id = p_session_id
  FOR UPDATE;

  IF v_fee IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Skill session not found.';
  END IF;

  SELECT COUNT(*)
    INTO v_active_cnt
  FROM session_bookings
  WHERE student_id = p_student_id
    AND session_id = p_session_id
    AND booking_status <> 'Cancelled';

  IF v_active_cnt > 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'This session is already actively booked.';
  ELSEIF p_payment_id IS NULL OR LENGTH(TRIM(p_payment_id)) = 0 OR p_amount <> v_fee THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Completed payment matching session fee is required.';
  END IF;

  INSERT INTO session_bookings (session_id, student_id, booking_status, razorpay_payment_id, amount_paid)
  VALUES (p_session_id, p_student_id, 'Booked', p_payment_id, p_amount);

  UPDATE skill_sessions
  SET seats = seats - 1
  WHERE session_id = p_session_id;

  INSERT INTO notifications (recipient_user_id, title, body, type)
  VALUES (
    p_student_id,
    'Session booked',
    CONCAT('Payment successful — ₹', v_fee, ' paid for ', v_title, '.'),
    'session'
  );

  COMMIT;
END$$

-- ============================================================================
-- USE CASE 5: Stored Procedure — Cancel Booking & Initiate Refund
-- Concept: Stored Procedure + Meeting Link Lock Check + Refund Generation
-- Problem Statement: Allow a learner to cancel an active booking only if the
-- host has not provided a meeting link yet; restore 1 seat and create a refund.
-- ============================================================================
CREATE PROCEDURE sp_cancel_skill_booking(
  IN p_student_id BIGINT UNSIGNED,
  IN p_session_id BIGINT UNSIGNED
)
BEGIN
  DECLARE v_booking_id   BIGINT UNSIGNED;
  DECLARE v_amount_paid  DECIMAL(10, 2);
  DECLARE v_meeting_link VARCHAR(500);
  DECLARE v_refund_id    VARCHAR(40);

  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    RESIGNAL;
  END;

  START TRANSACTION;

  SELECT b.booking_id, b.amount_paid, s.meeting_link
    INTO v_booking_id, v_amount_paid, v_meeting_link
  FROM session_bookings b
  INNER JOIN skill_sessions s ON s.session_id = b.session_id
  WHERE b.student_id = p_student_id
    AND b.session_id = p_session_id
    AND b.booking_status = 'Booked'
  FOR UPDATE;

  IF v_booking_id IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Active booking not found.';
  ELSEIF v_meeting_link IS NOT NULL AND LENGTH(TRIM(v_meeting_link)) > 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Cannot cancel: meeting link has already been provided.';
  END IF;

  UPDATE session_bookings
  SET booking_status = 'Cancelled'
  WHERE booking_id = v_booking_id;

  UPDATE skill_sessions
  SET seats = seats + 1
  WHERE session_id = p_session_id;

  IF v_amount_paid > 0 THEN
    SET v_refund_id = CONCAT('rfnd_', SUBSTRING(REPLACE(UUID(), '-', ''), 1, 10));
    INSERT INTO session_refunds (refund_id, booking_id, amount, status, expected_arrival)
    VALUES (v_refund_id, v_booking_id, v_amount_paid, 'Processing', '2-3 working days');
  END IF;

  COMMIT;

  SELECT v_booking_id AS booking_id, v_refund_id AS refund_id, v_amount_paid AS refund_amount, '2-3 working days' AS expected_arrival;
END$$

-- ============================================================================
-- USE CASE 6: Stored Functions — Host Net Earnings & Student Acceptance Rate
-- Concept: Deterministic SQL Stored Functions
-- ============================================================================
CREATE FUNCTION fn_net_host_earnings(p_host_student_id BIGINT UNSIGNED)
RETURNS DECIMAL(10, 2)
DETERMINISTIC
READS SQL DATA
BEGIN
  DECLARE v_net DECIMAL(10, 2) DEFAULT 0.00;

  SELECT COALESCE(SUM(
    CASE
      WHEN b.booking_status = 'Booked' THEN b.amount_paid
      ELSE 0.00
    END
  ), 0.00)
  INTO v_net
  FROM skill_sessions s
  LEFT JOIN session_bookings b ON b.session_id = s.session_id
  WHERE s.host_student_id = p_host_student_id;

  RETURN v_net;
END$$

CREATE FUNCTION fn_student_acceptance_rate(p_student_id BIGINT UNSIGNED)
RETURNS DECIMAL(5, 2)
DETERMINISTIC
READS SQL DATA
BEGIN
  DECLARE v_total    INT DEFAULT 0;
  DECLARE v_accepted INT DEFAULT 0;

  SELECT COUNT(*),
         SUM(CASE WHEN status = 'Accepted' THEN 1 ELSE 0 END)
    INTO v_total, v_accepted
  FROM applications
  WHERE student_id = p_student_id;

  IF v_total = 0 THEN
    RETURN 0.00;
  END IF;

  RETURN ROUND((v_accepted / v_total) * 100, 2);
END$$

-- ============================================================================
-- USE CASE 7: Cursor — Generate Recruiter Hiring Summary Report
-- Concept: Explicit CURSOR, CONTINUE HANDLER FOR NOT FOUND, LOOP, Temp Table
-- Problem Statement: Iterate over every job posted by a given recruiter using
-- a cursor and compute total applicants, accepted hires, and remaining openings.
-- ============================================================================
CREATE PROCEDURE sp_recruiter_hiring_report(IN p_recruiter_id BIGINT UNSIGNED)
BEGIN
  DECLARE v_done       BOOLEAN DEFAULT FALSE;
  DECLARE v_job_id     BIGINT UNSIGNED;
  DECLARE v_title      VARCHAR(150);
  DECLARE v_status     VARCHAR(20);
  DECLARE v_vacancies  INT;
  DECLARE v_total_apps INT;
  DECLARE v_accepted   INT;

  DECLARE cur_jobs CURSOR FOR
    SELECT job_id, title, status, vacancies
    FROM jobs
    WHERE recruiter_id = p_recruiter_id
    ORDER BY job_id;

  DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_done = TRUE;

  DROP TEMPORARY TABLE IF EXISTS tmp_hiring_report;
  CREATE TEMPORARY TABLE tmp_hiring_report (
    job_id          BIGINT UNSIGNED,
    job_title       VARCHAR(150),
    listing_status  VARCHAR(20),
    vacancies_left  INT,
    total_applicants INT,
    accepted_hires  INT
  );

  OPEN cur_jobs;
  read_loop: LOOP
    FETCH cur_jobs INTO v_job_id, v_title, v_status, v_vacancies;
    IF v_done THEN
      LEAVE read_loop;
    END IF;

    SELECT COUNT(*),
           COALESCE(SUM(CASE WHEN status = 'Accepted' THEN 1 ELSE 0 END), 0)
      INTO v_total_apps, v_accepted
    FROM applications
    WHERE job_id = v_job_id;

    INSERT INTO tmp_hiring_report
    VALUES (v_job_id, v_title, v_status, v_vacancies, v_total_apps, v_accepted);
  END LOOP;
  CLOSE cur_jobs;

  SELECT * FROM tmp_hiring_report;
  DROP TEMPORARY TABLE IF EXISTS tmp_hiring_report;
END$$

DELIMITER ;

-- ============================================================================
-- USE CASE 8: Analytical Queries & Verification Calls (Run in MySQL Workbench)
-- ============================================================================

-- 8A. Verify 20+ demo records across core tables
SELECT 'users'            AS table_name, COUNT(*) AS row_count FROM users
UNION ALL SELECT 'students',             COUNT(*) FROM students
UNION ALL SELECT 'recruiters',           COUNT(*) FROM recruiters
UNION ALL SELECT 'jobs',                 COUNT(*) FROM jobs
UNION ALL SELECT 'applications',         COUNT(*) FROM applications
UNION ALL SELECT 'skill_sessions',       COUNT(*) FROM skill_sessions
UNION ALL SELECT 'session_bookings',     COUNT(*) FROM session_bookings
UNION ALL SELECT 'notifications',        COUNT(*) FROM notifications;

-- 8B. Active jobs with company profile & applicant count (INNER + LEFT JOIN + GROUP BY)
SELECT j.job_id, j.title, r.company_name, j.work_type, j.pay_rate, j.vacancies,
       COUNT(a.application_id) AS applicant_count
FROM jobs j
INNER JOIN recruiters r ON r.recruiter_id = j.recruiter_id
LEFT JOIN applications a ON a.job_id = j.job_id
WHERE j.status = 'Active'
GROUP BY j.job_id, j.title, r.company_name, j.work_type, j.pay_rate, j.vacancies
ORDER BY applicant_count DESC, j.job_id;

-- 8C. Test Stored Functions (Host Net Earnings & Student Acceptance Rate)
SELECT u.user_id, u.full_name,
       fn_net_host_earnings(u.user_id)       AS net_session_earnings_inr,
       fn_student_acceptance_rate(u.user_id) AS job_acceptance_rate_pct
FROM users u
WHERE u.role = 'Student'
ORDER BY net_session_earnings_inr DESC
LIMIT 10;

-- 8D. Test Cursor Stored Procedure (Recruiter #21 = Gurpreet Singh / Spy Tech)
CALL sp_recruiter_hiring_report(21);

-- 8E. Test Stored Procedure + Auto-Pause Trigger (Accept Rahul Sharma on Job #1)
-- CALL sp_accept_application(1, 21);

-- 8F. Test Paid Booking & Cancellation Refund Procedures
-- CALL sp_book_skill_session(4, 101, 'pay_live_test_999', 99.00);
-- CALL sp_cancel_skill_booking(4, 101);
