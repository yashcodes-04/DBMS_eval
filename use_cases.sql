-- ============================================================================
-- Kairos Easy Procedural SQL Use Cases (24CSE0209 Rubric)
-- 1 Simple Example each for: Procedure, Function, Cursor, Trigger,
--                            Exception Handling & Control Structures
-- Run AFTER schema.sql and seed.sql
-- ============================================================================

USE kairos_db;

DROP TRIGGER IF EXISTS trg_set_default_reject_reason;
DROP PROCEDURE IF EXISTS sp_get_jobs_by_work_type;
DROP PROCEDURE IF EXISTS sp_list_active_job_titles;
DROP PROCEDURE IF EXISTS sp_check_job_pay;
DROP FUNCTION IF EXISTS fn_count_student_apps;

DELIMITER $$

-- ============================================================================
-- USE CASE 1: Stored Procedure — Filter Active Jobs by Work Type
-- Statement: Display all active jobs matching a given work type
--            ('Remote', 'Hybrid', or 'On-site').
-- ============================================================================
CREATE PROCEDURE sp_get_jobs_by_work_type(IN p_work_type VARCHAR(20))
BEGIN
  SELECT job_id, title, location, pay_rate, vacancies
  FROM jobs
  WHERE status = 'Active'
    AND work_type = p_work_type
  ORDER BY pay_rate DESC;
END$$

-- ============================================================================
-- USE CASE 2: Stored Function — Count Applications of a Student
-- Statement: Return the total number of job applications submitted by a student.
-- ============================================================================
CREATE FUNCTION fn_count_student_apps(p_student_id BIGINT UNSIGNED)
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
  DECLARE v_count INT DEFAULT 0;

  SELECT COUNT(*) INTO v_count
  FROM applications
  WHERE student_id = p_student_id;

  RETURN v_count;
END$$

-- ============================================================================
-- USE CASE 3: Cursor — List Active Job Titles
-- Statement: Loop through active jobs using a cursor and combine their titles
--            into a single comma-separated summary list.
-- ============================================================================
CREATE PROCEDURE sp_list_active_job_titles()
BEGIN
  DECLARE v_done  BOOLEAN DEFAULT FALSE;
  DECLARE v_title VARCHAR(150);
  DECLARE v_list  TEXT DEFAULT '';

  DECLARE cur_titles CURSOR FOR
    SELECT title FROM jobs WHERE status = 'Active' LIMIT 5;

  DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_done = TRUE;

  OPEN cur_titles;
  read_loop: LOOP
    FETCH cur_titles INTO v_title;
    IF v_done THEN
      LEAVE read_loop;
    END IF;
    SET v_list = IF(v_list = '', v_title, CONCAT(v_list, ', ', v_title));
  END LOOP;
  CLOSE cur_titles;

  SELECT v_list AS active_job_titles;
END$$

-- ============================================================================
-- USE CASE 4: Trigger — Auto-Fill Default Rejection Reason
-- Statement: Whenever an application is updated to 'Rejected' without a
--            reason, automatically set rejected_reason to 'Not selected'.
-- ============================================================================
CREATE TRIGGER trg_set_default_reject_reason
BEFORE UPDATE ON applications
FOR EACH ROW
BEGIN
  IF NEW.status = 'Rejected' AND NEW.rejected_reason IS NULL THEN
    SET NEW.rejected_reason = 'Not selected';
  END IF;
END$$

-- ============================================================================
-- USE CASE 5: Exception Handling & Control Structures — Classify Job Pay
-- Statement: Classify a job's pay rate using IF/ELSEIF/ELSE, and handle
--            missing job IDs safely with an EXIT HANDLER.
-- ============================================================================
CREATE PROCEDURE sp_check_job_pay(IN p_job_id BIGINT UNSIGNED)
BEGIN
  DECLARE v_pay   DECIMAL(10, 2);
  DECLARE v_label VARCHAR(30);

  DECLARE EXIT HANDLER FOR NOT FOUND
  BEGIN
    SELECT 'Error: Job ID not found.' AS result;
  END;

  SELECT pay_rate INTO v_pay
  FROM jobs
  WHERE job_id = p_job_id;

  IF v_pay >= 250 THEN
    SET v_label = 'High Pay';
  ELSEIF v_pay >= 180 THEN
    SET v_label = 'Standard Pay';
  ELSE
    SET v_label = 'Entry Pay';
  END IF;

  SELECT p_job_id AS job_id, v_pay AS pay_rate, v_label AS pay_category;
END$$

DELIMITER ;

-- ============================================================================
-- Easy Test Cases to Show Output
-- ============================================================================
-- 1. Stored Procedure:
CALL sp_get_jobs_by_work_type('Remote');

-- 2. Stored Function:
SELECT u.user_id, u.full_name, fn_count_student_apps(u.user_id) AS total_applications
FROM users u
WHERE u.role = 'Student'
LIMIT 5;

-- 3. Cursor:
CALL sp_list_active_job_titles();

-- 4. Trigger:
UPDATE applications SET status = 'Rejected' WHERE application_id = 3;
SELECT application_id, status, rejected_reason FROM applications WHERE application_id = 3;

-- 5. Exception Handling & Control Structures:
CALL sp_check_job_pay(1);
CALL sp_check_job_pay(999);
