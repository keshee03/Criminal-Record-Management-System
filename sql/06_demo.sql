-- Safe demonstration script.
-- Run after 01_schema.sql, 02_sample_data.sql, 03_plsql_objects.sql and 04_triggers.sql.

SET SERVEROUTPUT ON;

-- Function calls
SELECT name,
       get_criminal_age(criminal_id) AS age,
       count_cases_for_criminal(criminal_id) AS total_cases
FROM Criminal
ORDER BY criminal_id;

-- Login test
DECLARE
    v_role Login_Users.role%TYPE;
BEGIN
    login_user('admin@system.com', 'admin123', v_role);
    DBMS_OUTPUT.PUT_LINE('Login successful. Role: ' || v_role);
END;
/

-- View assigned cases
BEGIN
    view_assigned_cases('rajeev@police.in');
END;
/

-- Cursor report
BEGIN
    report_ongoing_cases;
END;
/

-- Audit trigger demo: update a sentence and inspect sentence_log afterwards.
UPDATE Cases
SET sentence = '10 Years Jail'
WHERE case_id = 201;
COMMIT;

SELECT *
FROM sentence_log
WHERE case_id = 201
ORDER BY changed_on DESC;

-- Case insertion trigger demo.
BEGIN
    add_case(220, 'New Delhi Court', 'Adv. Sharma', 'Pending', NULL, 1);
END;
/
COMMIT;

SELECT *
FROM case_audit_log
WHERE case_id = 220;

-- Officer deletion protection demo.
-- The following intentionally fails because officer 101 has an assigned case.
-- DELETE FROM Police_Officer WHERE officer_id = 101;
