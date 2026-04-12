CREATE DATABASE travel_reimbursement;
USE travel_reimbursement;

CREATE TABLE Employee (
    Employee_ID      VARCHAR(10)  NOT NULL,
    First_name       VARCHAR(50)  NOT NULL,
    Last_name        VARCHAR(50)  NOT NULL,
    Date_of_birth    DATE,
    Department_Name  VARCHAR(100) NOT NULL,
    Gender           VARCHAR(20),
    Address          VARCHAR(255),
    Bank_Account_No  VARCHAR(20),
    CONSTRAINT pk_employee PRIMARY KEY (Employee_ID)
);

CREATE TABLE Employee_Position (
    Employee_ID  VARCHAR(10)  NOT NULL,
    Position     VARCHAR(100) NOT NULL,
    CONSTRAINT pk_emp_pos PRIMARY KEY (Employee_ID, Position),
    CONSTRAINT fk_emppos_emp FOREIGN KEY (Employee_ID)
        REFERENCES Employee(Employee_ID)
        ON DELETE CASCADE
);

CREATE TABLE Travel_Request (
    Trip_ID          VARCHAR(10)  NOT NULL,
    Traveller_ID     VARCHAR(10)  NOT NULL,
    Estimated_cost   DECIMAL(10,2),
    Start_date       DATE         NOT NULL,
    End_date         DATE         NOT NULL,
    Purpose          VARCHAR(255) NOT NULL,
    Transport_Mode   VARCHAR(50)  NOT NULL,
    Approval_Status  VARCHAR(20)  NOT NULL
                         CHECK (Approval_Status IN ('Approved','Pending','Disapproved')),
    Approver_ID      VARCHAR(10),
    CONSTRAINT pk_trip        PRIMARY KEY (Trip_ID),
    CONSTRAINT fk_trip_trav   FOREIGN KEY (Traveller_ID)
        REFERENCES Employee(Employee_ID),
    CONSTRAINT fk_trip_appr   FOREIGN KEY (Approver_ID)
        REFERENCES Employee(Employee_ID)
);

CREATE TABLE Route (
    Trip_ID      VARCHAR(10)  NOT NULL,
    Origin       VARCHAR(100) NOT NULL,
    Destination  VARCHAR(100) NOT NULL,
    CONSTRAINT pk_route PRIMARY KEY (Trip_ID, Origin, Destination),
    CONSTRAINT fk_route_trip FOREIGN KEY (Trip_ID)
        REFERENCES Travel_Request(Trip_ID)
        ON DELETE CASCADE
);

CREATE TABLE Trip_Funder (
    Trip_ID             VARCHAR(10)   NOT NULL,
    Funder              VARCHAR(100)  NOT NULL,
    Funding_Percentage  DECIMAL(5,2)  NOT NULL
                            CHECK (Funding_Percentage > 0 AND Funding_Percentage <= 100),
    CONSTRAINT pk_funder PRIMARY KEY (Trip_ID, Funder),
    CONSTRAINT fk_funder_trip FOREIGN KEY (Trip_ID)
        REFERENCES Travel_Request(Trip_ID)
        ON DELETE CASCADE
);

CREATE TABLE Travel_Reimbursement (
    Reimbursement_ID      VARCHAR(10)   NOT NULL,
    Traveller_ID          VARCHAR(10)   NOT NULL,
    Trip_ID               VARCHAR(10)   NOT NULL,
    Expense_Category      VARCHAR(100)  NOT NULL,
    Cost                  DECIMAL(10,2) DEFAULT 0.00,
    Payroll_Officer_ID    VARCHAR(10),
    Reimbursement_Status  VARCHAR(20)   NOT NULL
                              CHECK (Reimbursement_Status IN ('Submitted','Approved','Paid','Rejected')),
    Receipt_Flag          TINYINT(1)    NOT NULL DEFAULT 0,
    Receipt_File          VARCHAR(255),
    Per_Diem_Flag         TINYINT(1)    NOT NULL DEFAULT 0,
    Per_Diem_Rate         DECIMAL(8,2)  DEFAULT 0.00,
    Number_Days           INT           DEFAULT 0,
    Total_Amount          DECIMAL(10,2) NOT NULL,
    CONSTRAINT pk_reimb      PRIMARY KEY (Reimbursement_ID),
    CONSTRAINT fk_reimb_trav FOREIGN KEY (Traveller_ID)
        REFERENCES Employee(Employee_ID),
    CONSTRAINT fk_reimb_trip FOREIGN KEY (Trip_ID)
        REFERENCES Travel_Request(Trip_ID),
    CONSTRAINT fk_reimb_po   FOREIGN KEY (Payroll_Officer_ID)
        REFERENCES Employee(Employee_ID)
);

CREATE TABLE Personal_Vehicle_Reimbursement (
    MVR_Form_No           VARCHAR(15)  NOT NULL,
    Reimbursement_ID      VARCHAR(10)  NOT NULL,
    Insurance_Policy_No   VARCHAR(30),
    Insurance_Provider    VARCHAR(100),
    Mileage               DECIMAL(8,2) NOT NULL,
    CONSTRAINT pk_mvr      PRIMARY KEY (MVR_Form_No),
    CONSTRAINT fk_mvr_reimb FOREIGN KEY (Reimbursement_ID)
        REFERENCES Travel_Reimbursement(Reimbursement_ID)
        ON DELETE CASCADE
);