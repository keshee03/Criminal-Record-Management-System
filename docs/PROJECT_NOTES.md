# Project Notes

## Refactoring performed for portfolio publication

The original academic submission contained multiple overlapping SQL files and repeated definitions of the same procedures/triggers. The portfolio version consolidates those objects into a reproducible execution order.

### Improvements

- Renamed files to a numbered execution order.
- Consolidated duplicate PL/SQL definitions.
- Added explicit column lists to important INSERT statements.
- Added NOT NULL, UNIQUE and CHECK constraints where appropriate.
- Added indexes for common foreign-key lookups.
- Corrected authentication logic to handle missing usernames through `NO_DATA_FOUND` rather than mixing `COUNT(*)` with non-aggregated columns.
- Removed the hard-coded officer password from the officer-creation procedure; the initial password is now a parameter.
- Wrapped cursor examples in executable PL/SQL procedures.
- Added database views for common case and prison reports.
- Added a safe demo script.
- Added an ER diagram generated from the final schema.

## Important design note

The original project report is preserved in the source ZIP but is not required to run the database. The GitHub version focuses on reproducibility and recruiter readability rather than uploading a large academic report with student-submission metadata.
