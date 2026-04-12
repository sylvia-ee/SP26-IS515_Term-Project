USE travel_reimbursement;

INSERT INTO Employee VALUES
('EMP001','Alice','Nguyen',   '1985-03-12','Computer Science','Female','101 Main St, Lexington KY','ACC100001'),
('EMP002','Brian','Kapoor',   '1979-07-04','Biology',         'Male',  '202 Oak Ave, Lexington KY','ACC100002'),
('EMP003','Carmen','Liu',     '1990-11-22','Computer Science','Female','303 Elm Rd, Lexington KY', 'ACC100003'),
('EMP004','David','Osei',     '1983-05-18','Biology',         'Male',  '404 Pine St, Lexington KY','ACC100004'),
('EMP005','Elena','Ruiz',     '1992-08-30','Engineering',     'Female','505 Cedar Ln, Lexington KY','ACC100005'),
('EMP006','Frank','Williams', '1975-01-15','Engineering',     'Male',  '606 Maple Dr, Lexington KY','ACC100006'),
('EMP007','Grace','Thompson', '1980-09-20','Accounting',      'Female','707 Birch Blvd, Lexington KY','ACC100007');

INSERT INTO Employee_Position VALUES
('EMP001','Faculty'),
('EMP002','Faculty'),
('EMP003','Graduate Research Assistant'),
('EMP004','Post-Doctoral Researcher'),
('EMP005','Faculty'),
('EMP006','Department Administrator'),
('EMP006','Budget Officer'),
('EMP007','Payroll Officer'),
('EMP001','Department Administrator');

INSERT INTO Travel_Request VALUES
('TRIP001','EMP001',1500.00,'2024-02-10','2024-02-13','Conference: ACM SIGMOD','Air','Approved','EMP006'),
('TRIP002','EMP002',800.00, '2024-03-05','2024-03-06','Lab Supply Procurement','Personal Vehicle','Approved','EMP006'),
('TRIP003','EMP003',2200.00,'2024-04-15','2024-04-19','Research Workshop: NLP Summit','Air','Approved','EMP006'),
('TRIP004','EMP004',600.00, '2024-05-01','2024-05-02','Seminar: Genomics Advances','Personal Vehicle','Disapproved','EMP006'),
('TRIP005','EMP005',1800.00,'2024-06-10','2024-06-14','Conference: IEEE IROS','Air','Approved','EMP006'),
('TRIP006','EMP001',950.00, '2024-07-08','2024-07-09','Guest Lecture at Purdue','Personal Vehicle','Approved','EMP006'),
('TRIP007','EMP002',3100.00,'2024-08-20','2024-08-25','International Workshop: BioTech EU','Air','Approved','EMP006'),
('TRIP008','EMP003',400.00, '2024-09-03','2024-09-03','Regional Symposium (Day Trip)','Personal Vehicle','Disapproved','EMP006'),
('TRIP009','EMP004',1200.00,'2024-10-14','2024-10-16','Grant Review Meeting (NIH)','Air','Approved','EMP006'),
('TRIP010','EMP005',750.00, '2024-11-04','2024-11-05','Industry Partner Visit','Personal Vehicle','Approved','EMP006'),
('TRIP011','EMP001',2500.00,'2024-12-02','2024-12-06','Annual Faculty Summit','Air','Approved','EMP006');

INSERT INTO Route VALUES
('TRIP001','Lexington, KY','San Diego, CA'),
('TRIP002','Lexington, KY','Louisville, KY'),
('TRIP003','Lexington, KY','Seattle, WA'),
('TRIP004','Lexington, KY','Cincinnati, OH'),
('TRIP005','Lexington, KY','Chicago, IL'),
('TRIP006','Lexington, KY','West Lafayette, IN'),
('TRIP007','Lexington, KY','Frankfurt, Germany'),
('TRIP007','Frankfurt, Germany','Munich, Germany'),
('TRIP008','Lexington, KY','Columbus, OH'),
('TRIP009','Lexington, KY','Bethesda, MD'),
('TRIP010','Lexington, KY','Louisville, KY'),
('TRIP011','Lexington, KY','Washington, DC');

INSERT INTO Trip_Funder VALUES
('TRIP001','NSF Grant CS-2024',  100.00),
('TRIP002','Departmental Budget', 100.00),
('TRIP003','NIH Training Grant',  60.00),
('TRIP003','Departmental Budget', 40.00),
('TRIP004','Departmental Budget', 100.00),
('TRIP005','NSF Grant ENG-2024',  100.00),
('TRIP006','Discretionary Funds', 100.00),
('TRIP007','NIH Research Grant',  80.00),
('TRIP007','Departmental Budget', 20.00),
('TRIP008','Departmental Budget', 100.00),
('TRIP009','NIH Research Grant',  100.00),
('TRIP010','NSF Grant ENG-2024',  50.00),
('TRIP010','Departmental Budget', 50.00),
('TRIP011','Discretionary Funds', 100.00);

INSERT INTO Travel_Reimbursement VALUES
('REIMB001','EMP001','TRIP001','Airfare',       654.00,'EMP007','Paid',   1,NULL,   0,0.00,0,654.00),
('REIMB002','EMP001','TRIP001','Per Diem',        0.00,'EMP007','Paid',   0,NULL,   1,69.00,4,276.00),
('REIMB003','EMP001','TRIP001','Ground Transport',45.00,'EMP007','Paid',  1,'r001.pdf',0,0.00,0,45.00),
('REIMB004','EMP002','TRIP002','Personal Vehicle Mileage',0.00,'EMP007','Paid',0,NULL,0,0.00,0,113.90),
('REIMB005','EMP003','TRIP003','Airfare',       489.00,'EMP007','Paid',  1,'r003a.pdf',0,0.00,0,489.00),
('REIMB006','EMP003','TRIP003','Per Diem',        0.00,'EMP007','Paid',  0,NULL,   1,69.00,5,345.00),
('REIMB007','EMP003','TRIP003','Registration',  350.00,'EMP007','Paid',  1,'r003b.pdf',0,0.00,0,350.00),
('REIMB008','EMP005','TRIP005','Airfare',       312.00,'EMP007','Paid',  1,'r005a.pdf',0,0.00,0,312.00),
('REIMB009','EMP005','TRIP005','Per Diem',        0.00,'EMP007','Paid',  0,NULL,   1,69.00,5,345.00),
('REIMB010','EMP005','TRIP005','Lodging',       780.00,'EMP007','Paid',  1,'r005b.pdf',0,0.00,0,780.00),
('REIMB011','EMP001','TRIP006','Personal Vehicle Mileage',0.00,'EMP007','Approved',0,NULL,0,0.00,0,321.60),
('REIMB012','EMP001','TRIP006','Per Diem',        0.00,'EMP007','Approved',0,NULL,1,69.00,2,138.00),
('REIMB013','EMP002','TRIP007','Airfare',      1850.00,'EMP007','Paid',  1,'r007a.pdf',0,0.00,0,1850.00),
('REIMB014','EMP002','TRIP007','Per Diem',        0.00,'EMP007','Paid',  0,NULL,   1,148.00,6,888.00),
('REIMB015','EMP002','TRIP007','Registration',  400.00,'EMP007','Paid',  1,'r007b.pdf',0,0.00,0,400.00),
('REIMB016','EMP003','TRIP008','Personal Vehicle Mileage',0.00,'EMP007','Rejected',0,NULL,0,0.00,0,134.00),
('REIMB017','EMP004','TRIP009','Airfare',       520.00,'EMP007','Paid',  1,'r009a.pdf',0,0.00,0,520.00),
('REIMB018','EMP004','TRIP009','Per Diem',        0.00,'EMP007','Paid',  0,NULL,   1,69.00,3,207.00),
('REIMB019','EMP005','TRIP010','Personal Vehicle Mileage',0.00,'EMP007','Submitted',0,NULL,0,0.00,0,134.00),
('REIMB020','EMP005','TRIP010','Per Diem',        0.00,'EMP007','Submitted',0,NULL,1,69.00,2,138.00),
('REIMB021','EMP001','TRIP011','Airfare',       430.00,'EMP007','Approved',1,'r011a.pdf',0,0.00,0,430.00),
('REIMB022','EMP001','TRIP011','Per Diem',        0.00,'EMP007','Approved',0,NULL,1,69.00,5,345.00),
('REIMB023','EMP001','TRIP011','Lodging',       950.00,'EMP007','Approved',1,'r011b.pdf',0,0.00,0,950.00);

INSERT INTO Personal_Vehicle_Reimbursement VALUES
('MVR-2024-001','REIMB004','INS-KY-00123','State Farm',    170.00),
('MVR-2024-002','REIMB011','INS-KY-00456','Nationwide',    480.00),
('MVR-2024-003','REIMB016','INS-KY-00789','Allstate',      200.00),
('MVR-2024-004','REIMB019','INS-KY-00321','State Farm',    200.00);