-- Sample data for demonstration purposes only.
-- All identities, contact details and case information are fictional.

INSERT INTO Criminal VALUES (1, 'Ravi Kumar', DATE '1985-06-15', 'Male', 'Delhi', '9876543210');
INSERT INTO Criminal VALUES (2, 'Sunita Sharma', DATE '1990-03-22', 'Female', 'Mumbai', '9898989898');
INSERT INTO Criminal VALUES (3, 'Ajay Verma', DATE '1982-09-10', 'Male', 'Lucknow', '9765432109');
INSERT INTO Criminal VALUES (4, 'Neha Patil', DATE '1995-11-02', 'Female', 'Pune', '9123456780');
INSERT INTO Criminal VALUES (5, 'Rahul Mehta', DATE '1987-12-05', 'Male', 'Chennai', '9988776655');
INSERT INTO Criminal VALUES (6, 'Pooja Reddy', DATE '1992-08-08', 'Female', 'Hyderabad', '9871234567');

INSERT INTO Police_Officer VALUES (101, 'Inspector Rajeev', 'Inspector', '9000000001', 'rajeev@police.in', 'Delhi Central');
INSERT INTO Police_Officer VALUES (102, 'SI Anjali', 'Sub-Inspector', '9000000002', 'anjali@police.in', 'Mumbai South');
INSERT INTO Police_Officer VALUES (103, 'Inspector Kiran', 'Inspector', '9000000003', 'kiran@police.in', 'Lucknow North');
INSERT INTO Police_Officer VALUES (104, 'SI Mohan', 'Sub-Inspector', '9000000004', 'mohan@police.in', 'Pune West');
INSERT INTO Police_Officer VALUES (105, 'Inspector Iqbal', 'Inspector', '9000000005', 'iqbal@police.in', 'Chennai Central');
INSERT INTO Police_Officer VALUES (106, 'SI Leela', 'Sub-Inspector', '9000000006', 'leela@police.in', 'Hyderabad East');

INSERT INTO Cases VALUES (201, 'Delhi High Court', 'Adv. Kapoor', 'Guilty', '7 Years Jail', 1);
INSERT INTO Cases VALUES (202, 'Mumbai Sessions', 'Adv. Rane', 'Under Trial', NULL, 2);
INSERT INTO Cases VALUES (203, 'Lucknow District', 'Adv. Yadav', 'Pending', NULL, 3);
INSERT INTO Cases VALUES (204, 'Pune Court', 'Adv. Joshi', 'Guilty', '3 Years Jail', 4);
INSERT INTO Cases VALUES (205, 'Chennai Court', 'Adv. Menon', 'Pending', NULL, 5);
INSERT INTO Cases VALUES (206, 'Hyderabad Court', 'Adv. Rao', 'Guilty', '5 Years Jail', 6);

INSERT INTO Offence VALUES (301, 'Robbery', 'Delhi', DATE '2022-01-15', 'Bank robbery at Connaught Place.', 1);
INSERT INTO Offence VALUES (302, 'Assault', 'Mumbai', DATE '2023-03-05', 'Physical assault case in Bandra.', 2);
INSERT INTO Offence VALUES (303, 'Theft', 'Lucknow', DATE '2021-09-20', 'Bike theft near Hazratganj.', 3);
INSERT INTO Offence VALUES (304, 'Cyber Crime', 'Pune', DATE '2022-11-11', 'Phishing scam.', 4);
INSERT INTO Offence VALUES (305, 'Fraud', 'Chennai', DATE '2023-02-18', 'Bank account fraud.', 5);
INSERT INTO Offence VALUES (306, 'Kidnapping', 'Hyderabad', DATE '2021-07-10', 'Child abduction case.', 6);

INSERT INTO Victims VALUES (401, 'Arjun Singh', 'Delhi', '9911223344', 301, DATE '1985-01-01');
INSERT INTO Victims VALUES (402, 'Meena Kumari', 'Mumbai', '9922334455', 302, DATE '1990-02-01');
INSERT INTO Victims VALUES (403, 'Raj Malhotra', 'Lucknow', '9933445566', 303, DATE '1988-05-15');
INSERT INTO Victims VALUES (404, 'Sneha Rao', 'Pune', '9944556677', 304, DATE '1991-06-20');
INSERT INTO Victims VALUES (405, 'Ankit Verma', 'Chennai', '9955667788', 305, DATE '1993-08-25');
INSERT INTO Victims VALUES (406, 'Komal Das', 'Hyderabad', '9966778899', 306, DATE '1992-11-11');

INSERT INTO Witnesses VALUES (501, 'Deepak Sharma', '9990001111', 'Saw the robbery.', 201);
INSERT INTO Witnesses VALUES (502, 'Anil Mehta', '9991112222', 'Was present during the assault.', 202);
INSERT INTO Witnesses VALUES (503, 'Kavita Singh', '9992223333', 'Reported the theft.', 203);
INSERT INTO Witnesses VALUES (504, 'Farhan Ali', '9993334444', 'Received phishing emails.', 204);
INSERT INTO Witnesses VALUES (505, 'Rekha Jain', '9994445555', 'Gave bank fraud information.', 205);
INSERT INTO Witnesses VALUES (506, 'Rohit Das', '9995556666', 'Saw the kidnapping.', 206);

INSERT INTO Evidences VALUES (601, 'CCTV Footage', 'Video of robbery.', 201);
INSERT INTO Evidences VALUES (602, 'Medical Report', 'Assault injury proof.', 202);
INSERT INTO Evidences VALUES (603, 'Stolen Item', 'Recovered bike.', 203);
INSERT INTO Evidences VALUES (604, 'Email Trace', 'Phishing mail headers.', 204);
INSERT INTO Evidences VALUES (605, 'Bank Statement', 'Fraudulent transfers.', 205);
INSERT INTO Evidences VALUES (606, 'CCTV Clip', 'Child abduction recording.', 206);

INSERT INTO Prison VALUES (701, 'Tihar Jail', 'Delhi', 1000, 450);
INSERT INTO Prison VALUES (702, 'Arthur Road Jail', 'Mumbai', 800, 350);
INSERT INTO Prison VALUES (703, 'Lucknow Jail', 'Lucknow', 700, 300);
INSERT INTO Prison VALUES (704, 'Yerwada Jail', 'Pune', 850, 400);
INSERT INTO Prison VALUES (705, 'Puzhal Jail', 'Chennai', 600, 200);
INSERT INTO Prison VALUES (706, 'Cherlapally Jail', 'Hyderabad', 750, 350);

INSERT INTO Case_Assignments VALUES (201, 101);
INSERT INTO Case_Assignments VALUES (202, 102);
INSERT INTO Case_Assignments VALUES (203, 103);
INSERT INTO Case_Assignments VALUES (204, 104);
INSERT INTO Case_Assignments VALUES (205, 105);
INSERT INTO Case_Assignments VALUES (206, 106);

INSERT INTO Criminal_Prison_Assignment VALUES (1, 201, 701, DATE '2022-01-20');
INSERT INTO Criminal_Prison_Assignment VALUES (2, 202, 702, DATE '2023-03-10');
INSERT INTO Criminal_Prison_Assignment VALUES (3, 203, 703, DATE '2021-09-25');
INSERT INTO Criminal_Prison_Assignment VALUES (4, 204, 704, DATE '2022-11-15');
INSERT INTO Criminal_Prison_Assignment VALUES (5, 205, 705, DATE '2023-02-20');
INSERT INTO Criminal_Prison_Assignment VALUES (6, 206, 706, DATE '2021-07-15');

-- Demo accounts. Passwords are for local demonstration only.
INSERT INTO Login_Users VALUES ('admin@system.com', STANDARD_HASH('admin123', 'SHA256'), 'admin');
INSERT INTO Login_Users VALUES ('rajeev@police.in', STANDARD_HASH('officer123', 'SHA256'), 'officer');

COMMIT;
