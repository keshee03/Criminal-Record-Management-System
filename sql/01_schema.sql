-- Criminal Record Management System
-- Oracle Database / PL/SQL
-- Schema definition

CREATE TABLE Criminal (
    criminal_id NUMBER PRIMARY KEY,
    name VARCHAR2(100) NOT NULL,
    dob DATE NOT NULL,
    gender VARCHAR2(10),
    address VARCHAR2(200),
    phone VARCHAR2(15),
    CONSTRAINT chk_criminal_gender CHECK (gender IN ('Male', 'Female', 'Other'))
);

CREATE TABLE Police_Officer (
    officer_id NUMBER PRIMARY KEY,
    name VARCHAR2(100) NOT NULL,
    rank VARCHAR2(50) NOT NULL,
    phone VARCHAR2(15),
    email VARCHAR2(100) NOT NULL UNIQUE,
    station VARCHAR2(100) NOT NULL
);

CREATE TABLE Cases (
    case_id NUMBER PRIMARY KEY,
    court_name VARCHAR2(100) NOT NULL,
    lawyer_assigned VARCHAR2(100),
    verdict VARCHAR2(50) DEFAULT 'Pending' NOT NULL,
    sentence VARCHAR2(100),
    criminal_id NUMBER NOT NULL,
    CONSTRAINT fk_case_criminal FOREIGN KEY (criminal_id)
        REFERENCES Criminal(criminal_id),
    CONSTRAINT chk_case_verdict CHECK (
        verdict IN ('Pending', 'Under Trial', 'Guilty', 'Not Guilty', 'Acquitted')
    )
);

CREATE TABLE Offence (
    offence_id NUMBER PRIMARY KEY,
    crime_type VARCHAR2(100) NOT NULL,
    location VARCHAR2(100),
    date_of_offence DATE NOT NULL,
    description VARCHAR2(500),
    criminal_id NUMBER NOT NULL,
    CONSTRAINT fk_offence_criminal FOREIGN KEY (criminal_id)
        REFERENCES Criminal(criminal_id)
);

CREATE TABLE Victims (
    victim_id NUMBER PRIMARY KEY,
    name VARCHAR2(100) NOT NULL,
    address VARCHAR2(200),
    contact_info VARCHAR2(15),
    offence_id NUMBER NOT NULL,
    dob DATE,
    CONSTRAINT fk_victim_offence FOREIGN KEY (offence_id)
        REFERENCES Offence(offence_id)
);

CREATE TABLE Witnesses (
    witness_id NUMBER PRIMARY KEY,
    name VARCHAR2(100) NOT NULL,
    contact_info VARCHAR2(15),
    statement VARCHAR2(1000),
    case_id NUMBER NOT NULL,
    CONSTRAINT fk_witness_case FOREIGN KEY (case_id)
        REFERENCES Cases(case_id)
);

CREATE TABLE Evidences (
    evidence_id NUMBER PRIMARY KEY,
    evidence_type VARCHAR2(100) NOT NULL,
    description VARCHAR2(500),
    case_id NUMBER NOT NULL,
    CONSTRAINT fk_evidence_case FOREIGN KEY (case_id)
        REFERENCES Cases(case_id)
);

CREATE TABLE Prison (
    prison_id NUMBER PRIMARY KEY,
    name VARCHAR2(100) NOT NULL,
    location VARCHAR2(100) NOT NULL,
    capacity NUMBER NOT NULL,
    inmates_count NUMBER DEFAULT 0 NOT NULL,
    CONSTRAINT chk_prison_capacity CHECK (capacity > 0),
    CONSTRAINT chk_prison_inmates CHECK (inmates_count >= 0 AND inmates_count <= capacity)
);

CREATE TABLE Case_Assignments (
    case_id NUMBER NOT NULL,
    officer_id NUMBER NOT NULL,
    CONSTRAINT pk_case_assignments PRIMARY KEY (case_id, officer_id),
    CONSTRAINT fk_assignment_case FOREIGN KEY (case_id)
        REFERENCES Cases(case_id),
    CONSTRAINT fk_assignment_officer FOREIGN KEY (officer_id)
        REFERENCES Police_Officer(officer_id)
);

CREATE TABLE Criminal_Prison_Assignment (
    criminal_id NUMBER NOT NULL,
    case_id NUMBER NOT NULL,
    prison_id NUMBER NOT NULL,
    date_assigned DATE DEFAULT SYSDATE NOT NULL,
    CONSTRAINT pk_criminal_prison PRIMARY KEY (criminal_id, case_id),
    CONSTRAINT fk_cp_criminal FOREIGN KEY (criminal_id)
        REFERENCES Criminal(criminal_id),
    CONSTRAINT fk_cp_case FOREIGN KEY (case_id)
        REFERENCES Cases(case_id),
    CONSTRAINT fk_cp_prison FOREIGN KEY (prison_id)
        REFERENCES Prison(prison_id)
);

CREATE TABLE Login_Users (
    username VARCHAR2(50) PRIMARY KEY,
    password_hash VARCHAR2(100) NOT NULL,
    role VARCHAR2(20) NOT NULL,
    CONSTRAINT chk_login_role CHECK (role IN ('admin', 'officer'))
);

CREATE TABLE officer_deletion_log (
    officer_id NUMBER NOT NULL,
    name VARCHAR2(100) NOT NULL,
    deleted_on DATE DEFAULT SYSDATE NOT NULL
);

CREATE TABLE case_audit_log (
    case_id NUMBER NOT NULL,
    added_on DATE DEFAULT SYSDATE NOT NULL
);

CREATE TABLE sentence_log (
    case_id NUMBER NOT NULL,
    old_sentence VARCHAR2(100),
    new_sentence VARCHAR2(100),
    changed_on DATE DEFAULT SYSDATE NOT NULL
);

-- Indexes for common joins and lookups
CREATE INDEX idx_cases_criminal ON Cases(criminal_id);
CREATE INDEX idx_offence_criminal ON Offence(criminal_id);
CREATE INDEX idx_victims_offence ON Victims(offence_id);
CREATE INDEX idx_witnesses_case ON Witnesses(case_id);
CREATE INDEX idx_evidence_case ON Evidences(case_id);
CREATE INDEX idx_assignment_officer ON Case_Assignments(officer_id);
CREATE INDEX idx_cp_prison ON Criminal_Prison_Assignment(prison_id);
CREATE INDEX idx_login_role ON Login_Users(role);
