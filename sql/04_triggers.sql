-- Audit and integrity triggers.

CREATE OR REPLACE TRIGGER trg_prevent_officer_delete
BEFORE DELETE ON Police_Officer
FOR EACH ROW
DECLARE
    v_count NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_count
    FROM Case_Assignments
    WHERE officer_id = :OLD.officer_id;

    IF v_count > 0 THEN
        RAISE_APPLICATION_ERROR(
            -20020,
            'Cannot delete officer ' || :OLD.officer_id || ': assigned to existing cases.'
        );
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_log_officer_deletion
AFTER DELETE ON Police_Officer
FOR EACH ROW
BEGIN
    INSERT INTO officer_deletion_log (officer_id, name, deleted_on)
    VALUES (:OLD.officer_id, :OLD.name, SYSDATE);
END;
/

CREATE OR REPLACE TRIGGER trg_log_case_insertion
AFTER INSERT ON Cases
FOR EACH ROW
BEGIN
    INSERT INTO case_audit_log (case_id, added_on)
    VALUES (:NEW.case_id, SYSDATE);
END;
/

CREATE OR REPLACE TRIGGER trg_log_sentence_change
BEFORE UPDATE OF sentence ON Cases
FOR EACH ROW
BEGIN
    IF NVL(:OLD.sentence, '#NULL#') <> NVL(:NEW.sentence, '#NULL#') THEN
        INSERT INTO sentence_log (case_id, old_sentence, new_sentence, changed_on)
        VALUES (:OLD.case_id, :OLD.sentence, :NEW.sentence, SYSDATE);
    END IF;
END;
/
