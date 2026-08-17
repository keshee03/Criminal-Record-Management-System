# Criminal Record Management System

A **Oracle SQL / PL/SQL-based Criminal Record Management System** designed to centralize criminal profiles, offences, cases, evidence, witnesses, police-officer assignments and prison allocations while demonstrating core database engineering concepts.

> **Academic portfolio project:** the sample identities and records are fictional and are included only for demonstration.

## Why this project?

Criminal justice workflows involve highly related records: a criminal can have multiple offences and cases; cases can have officers, witnesses and evidence; sentenced individuals can be assigned to prisons. The project models these relationships in a normalized relational schema and uses PL/SQL to enforce business rules, provide reusable operations and maintain audit history.

## Key Features

- **Relational case management** — criminals, cases, offences, victims, witnesses and evidence.
- **Officer assignment** — many-to-many case/officer relationship through a junction table.
- **Prison management** — tracks prison capacity and criminal-case assignments.
- **Role-based authentication** — admin/officer roles with SHA-256 password hashing for the demo.
- **Stored procedures & functions** — reusable case operations, authentication, age calculation and reporting.
- **Cursors** — procedural reports for ongoing cases and evidence.
- **Triggers & audit logs** — sentence-change history, case insertion audit and officer deletion audit.
- **Integrity controls** — primary/foreign keys, unique constraints, check constraints and deletion protection.
- **Analytical SQL** — joins, subqueries, aggregation and database views.

## Database Architecture

![ER Diagram](docs/ER_DIAGRAM.png)

### Main entities

| Entity | Purpose |
|---|---|
| `Criminal` | Criminal profile and demographic information |
| `Cases` | Court case, verdict, lawyer and sentence |
| `Offence` | Offence type, location and date |
| `Victims` | Victims associated with offences |
| `Witnesses` | Witness statements linked to cases |
| `Evidences` | Evidence records linked to cases |
| `Police_Officer` | Officer profile and station |
| `Case_Assignments` | Resolves the case ↔ officer many-to-many relationship |
| `Prison` | Prison capacity and occupancy |
| `Criminal_Prison_Assignment` | Resolves criminal/case ↔ prison assignment |
| `Login_Users` | Authentication and role information |
| Audit tables | Trace case additions, sentence changes and officer deletions |

## Tech Stack

- **Database:** Oracle Database
- **Language:** SQL, PL/SQL
- **Concepts:** Relational modeling, normalization, constraints, joins, subqueries, aggregation, views, procedures, functions, cursors, triggers, exception handling and audit logging
- **Tools:** Oracle SQL Developer / SQL*Plus

## Project Structure

```text
Criminal-Record-Management-System/
├── README.md
├── .gitignore
├── sql/
│   ├── 01_schema.sql
│   ├── 02_sample_data.sql
│   ├── 03_plsql_objects.sql
│   ├── 04_triggers.sql
│   ├── 05_queries.sql
│   └── 06_demo.sql
├── docs/
│   ├── ER_DIAGRAM.dot
│   └── ER_DIAGRAM.png
└── screenshots/
    ├── prison-assignment-query.png
    ├── case-officer-join-query.png
    ├── witness-query.png
    ├── add-case-procedure.png
    └── sentence-audit-trigger.png
```

## Setup

### 1. Create the schema

Open Oracle SQL Developer or SQL*Plus and execute the scripts in this order:

```sql
@sql/01_schema.sql
@sql/02_sample_data.sql
@sql/03_plsql_objects.sql
@sql/04_triggers.sql
```

### 2. Explore the database

Run:

```sql
@sql/05_queries.sql
```

### 3. Run the demonstration

Enable DBMS output and execute:

```sql
@sql/06_demo.sql
```

The demo exercises authentication, stored functions, officer-case reporting, cursors and audit triggers.

## Example Operations

### Calculate a criminal's age

```sql
SELECT get_criminal_age(1) AS age FROM dual;
```

### Count cases for a criminal

```sql
SELECT count_cases_for_criminal(1) AS total_cases FROM dual;
```

### View an officer's assigned cases

```sql
BEGIN
    view_assigned_cases('rajeev@police.in');
END;
/
```

### Authenticate a user

```sql
DECLARE
    v_role Login_Users.role%TYPE;
BEGIN
    login_user('admin@system.com', 'admin123', v_role);
    DBMS_OUTPUT.PUT_LINE('Role: ' || v_role);
END;
/
```

## Demonstrated DBMS Concepts

### 1. Referential Integrity

Foreign keys connect criminal records with cases/offences, cases with evidence/witnesses, officers with assignments and prisoners with prison assignments.

### 2. Many-to-Many Relationships

`Case_Assignments` models the relationship between cases and police officers, allowing multiple officers to work on a case and an officer to handle multiple cases.

### 3. Stored Procedures

Examples include:

- `add_case`
- `remove_case`
- `assign_case_to_officer`
- `add_officer`
- `view_case`
- `login_user`
- `view_assigned_cases`

### 4. User-Defined Functions

- `get_criminal_age`
- `count_cases_for_criminal`
- `get_officer_name`

### 5. Cursors

Procedural reporting uses explicit cursors for ongoing cases and evidence records.

### 6. Triggers & Auditability

- Prevent deletion of officers who are still assigned to cases.
- Log officer deletions.
- Log newly inserted cases.
- Record sentence changes with old/new values and timestamps.

### 7. Exception Handling

PL/SQL routines handle duplicate IDs, missing records, invalid authentication and business-rule violations with meaningful application errors.

## Demo Credentials

These credentials are **fictional and intended only for local demonstration**:

| Role | Username | Password |
|---|---|---|
| Admin | `admin@system.com` | `admin123` |
| Officer | `rajeev@police.in` | `officer123` |

For a production system, passwords should use a dedicated authentication layer and a salted password hashing/KDF strategy rather than a simple database hash.

## Screenshots

### Case ↔ Officer Join
![Case Officer Query](screenshots/case-officer-join-query.png)

### Prison Assignment Query
![Prison Assignment Query](screenshots/prison-assignment-query.png)

### Stored Procedure Execution
![Add Case Procedure](screenshots/add-case-procedure.png)

### Sentence Audit Trigger
![Sentence Audit](screenshots/sentence-audit-trigger.png)

## Future Enhancements

- Build a REST API using FastAPI/Node.js over the Oracle database.
- Add a React dashboard for administrators and officers.
- Add finer-grained authorization for case/evidence operations.
- Replace demo authentication with a production-grade identity service.
- Add dashboard analytics for case status, offence categories and prison utilization.
- Add automated SQL test scripts for constraints, procedures and triggers.

## Author

**Keshee Jain**  
B.Tech — Computer Engineering  
Thapar Institute of Engineering & Technology

## License

This project is intended for educational and portfolio demonstration purposes.
