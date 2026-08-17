-- Stored procedures, functions, cursors, authentication and views.

CREATE OR REPLACE FUNCTION get_criminal_age (
    p_criminal_id IN NUMBER
) RETURN NUMBER
IS
    v_dob Criminal.dob%TYPE;
BEGIN
    SELECT dob INTO v_dob
    FROM Criminal
    WHERE criminal_id = p_criminal_id;

    RETURN FLOOR(MONTHS_BETWEEN(SYSDATE, v_dob) / 12);
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20010, 'Criminal ID not found: ' || p_criminal_id);
END;
/

CREATE OR REPLACE FUNCTION count_cases_for_criminal (
    p_criminal_id IN NUMBER
) RETURN NUMBER
IS
    v_count NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_count
    FROM Cases
    WHERE criminal_id = p_criminal_id;

    RETURN v_count;
END;
/

CREATE OR REPLACE FUNCTION get_officer_name (
    p_officer_id IN NUMBER
) RETURN VARCHAR2
IS
    v_name Police_Officer.name%TYPE;
BEGIN
    SELECT name INTO v_name
    FROM Police_Officer
    WHERE officer_id = p_officer_id;

    RETURN v_name;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20011, 'Officer ID not found: ' || p_officer_id);
END;
/

CREATE OR REPLACE PROCEDURE add_case (
    p_case_id IN NUMBER,
    p_court_name IN VARCHAR2,
    p_lawyer IN VARCHAR2,
    p_verdict IN VARCHAR2,
    p_sentence IN VARCHAR2,
    p_criminal_id IN NUMBER
) AS
BEGIN
    INSERT INTO Cases (case_id, court_name, lawyer_assigned, verdict, sentence, criminal_id)
    VALUES (p_case_id, p_court_name, p_lawyer, p_verdict, p_sentence, p_criminal_id);

    DBMS_OUTPUT.PUT_LINE('Case ' || p_case_id || ' added successfully.');
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        RAISE_APPLICATION_ERROR(-20012, 'Case ID already exists: ' || p_case_id);
    WHEN OTHERS THEN
        RAISE;
END;
/

CREATE OR REPLACE PROCEDURE assign_case_to_officer (
    p_case_id IN NUMBER,
    p_officer_id IN NUMBER
) AS
BEGIN
    INSERT INTO Case_Assignments (case_id, officer_id)
    VALUES (p_case_id, p_officer_id);

    DBMS_OUTPUT.PUT_LINE('Case ' || p_case_id || ' assigned to officer ' || p_officer_id || '.');
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        RAISE_APPLICATION_ERROR(-20013, 'Assignment already exists.');
END;
/

CREATE OR REPLACE PROCEDURE view_case (
    p_case_id IN NUMBER
) AS
    v_case Cases%ROWTYPE;
BEGIN
    SELECT * INTO v_case
    FROM Cases
    WHERE case_id = p_case_id;

    DBMS_OUTPUT.PUT_LINE('Case ID: ' || v_case.case_id);
    DBMS_OUTPUT.PUT_LINE('Court: ' || v_case.court_name);
    DBMS_OUTPUT.PUT_LINE('Lawyer: ' || v_case.lawyer_assigned);
    DBMS_OUTPUT.PUT_LINE('Verdict: ' || v_case.verdict);
    DBMS_OUTPUT.PUT_LINE('Sentence: ' || NVL(v_case.sentence, 'Not assigned'));
    DBMS_OUTPUT.PUT_LINE('Criminal ID: ' || v_case.criminal_id);
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20014, 'Case ID not found: ' || p_case_id);
END;
/

CREATE OR REPLACE PROCEDURE remove_case (
    p_case_id IN NUMBER
) AS
BEGIN
    -- Child rows are removed first because foreign keys are enforced.
    DELETE FROM Case_Assignments WHERE case_id = p_case_id;
    DELETE FROM Evidences WHERE case_id = p_case_id;
    DELETE FROM Witnesses WHERE case_id = p_case_id;
    DELETE FROM Criminal_Prison_Assignment WHERE case_id = p_case_id;
    DELETE FROM Cases WHERE case_id = p_case_id;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20015, 'Case ID not found: ' || p_case_id);
    END IF;

    DBMS_OUTPUT.PUT_LINE('Case ' || p_case_id || ' removed successfully.');
END;
/

CREATE OR REPLACE PROCEDURE add_officer (
    p_officer_id IN NUMBER,
    p_name IN VARCHAR2,
    p_rank IN VARCHAR2,
    p_phone IN VARCHAR2,
    p_email IN VARCHAR2,
    p_station IN VARCHAR2,
    p_initial_password IN VARCHAR2
) AS
BEGIN
    INSERT INTO Police_Officer (officer_id, name, rank, phone, email, station)
    VALUES (p_officer_id, p_name, p_rank, p_phone, p_email, p_station);

    INSERT INTO Login_Users (username, password_hash, role)
    VALUES (p_email, STANDARD_HASH(p_initial_password, 'SHA256'), 'officer');
END;
/

CREATE OR REPLACE PROCEDURE login_user (
    p_username IN VARCHAR2,
    p_password IN VARCHAR2,
    p_role OUT VARCHAR2
) AS
    v_hash Login_Users.password_hash%TYPE;
BEGIN
    SELECT password_hash, role
    INTO v_hash, p_role
    FROM Login_Users
    WHERE username = p_username;

    IF v_hash <> STANDARD_HASH(p_password, 'SHA256') THEN
        RAISE_APPLICATION_ERROR(-20002, 'Invalid password.');
    END IF;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20001, 'Invalid username.');
END;
/

CREATE OR REPLACE PROCEDURE view_assigned_cases (
    p_username IN VARCHAR2
) AS
    v_officer_id Police_Officer.officer_id%TYPE;
    v_count NUMBER := 0;
BEGIN
    SELECT po.officer_id
    INTO v_officer_id
    FROM Police_Officer po
    JOIN Login_Users lu ON lu.username = po.email
    WHERE lu.username = p_username
      AND lu.role = 'officer';

    FOR rec IN (
        SELECT c.case_id, c.court_name, c.verdict, c.sentence
        FROM Cases c
        JOIN Case_Assignments ca ON ca.case_id = c.case_id
        WHERE ca.officer_id = v_officer_id
        ORDER BY c.case_id
    ) LOOP
        v_count := v_count + 1;
        DBMS_OUTPUT.PUT_LINE(
            'Case ' || rec.case_id || ' | ' || rec.court_name ||
            ' | ' || rec.verdict || ' | ' || NVL(rec.sentence, 'No sentence')
        );
    END LOOP;

    IF v_count = 0 THEN
        DBMS_OUTPUT.PUT_LINE('No cases assigned.');
    END IF;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20003, 'Officer account not found: ' || p_username);
END;
/

-- Views make common recruiter/demo queries easy to understand.
CREATE OR REPLACE VIEW v_case_overview AS
SELECT c.case_id,
       cr.name AS criminal_name,
       c.court_name,
       c.verdict,
       c.sentence,
       po.name AS officer_name,
       po.station
FROM Cases c
JOIN Criminal cr ON cr.criminal_id = c.criminal_id
LEFT JOIN Case_Assignments ca ON ca.case_id = c.case_id
LEFT JOIN Police_Officer po ON po.officer_id = ca.officer_id;

CREATE OR REPLACE VIEW v_prison_assignments AS
SELECT cr.name AS criminal_name,
       p.name AS prison_name,
       p.location,
       c.case_id,
       c.sentence,
       cp.date_assigned
FROM Criminal_Prison_Assignment cp
JOIN Criminal cr ON cr.criminal_id = cp.criminal_id
JOIN Prison p ON p.prison_id = cp.prison_id
JOIN Cases c ON c.case_id = cp.case_id;

-- Explicit cursor examples wrapped in procedures so they can be executed in SQL*Plus/SQL Developer.
CREATE OR REPLACE PROCEDURE report_ongoing_cases AS
    CURSOR ongoing_cases_cursor IS
        SELECT c.case_id, c.court_name, c.verdict,
               po.name AS officer_name, po.station
        FROM Cases c
        JOIN Case_Assignments ca ON ca.case_id = c.case_id
        JOIN Police_Officer po ON po.officer_id = ca.officer_id
        WHERE c.verdict IN ('Under Trial', 'Pending')
        ORDER BY c.case_id;
BEGIN
    FOR rec IN ongoing_cases_cursor LOOP
        DBMS_OUTPUT.PUT_LINE(
            'Case ' || rec.case_id || ' | ' || rec.verdict ||
            ' | Officer: ' || rec.officer_name || ' | ' || rec.station
        );
    END LOOP;
END;
/

CREATE OR REPLACE PROCEDURE report_evidence_cursor AS
    CURSOR evidence_cursor IS
        SELECT e.case_id, cr.name AS criminal_name,
               e.evidence_type, e.description
        FROM Evidences e
        JOIN Cases c ON c.case_id = e.case_id
        JOIN Criminal cr ON cr.criminal_id = c.criminal_id
        ORDER BY e.case_id;
BEGIN
    FOR rec IN evidence_cursor LOOP
        DBMS_OUTPUT.PUT_LINE(
            'Case ' || rec.case_id || ' | ' || rec.criminal_name ||
            ' | ' || rec.evidence_type || ' | ' || rec.description
        );
    END LOOP;
END;
/
