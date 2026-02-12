SELECT SYSDATE, 'Manahil_Amjad' AS "NAMES" FROM DUAL;

CREATE TABLE EXHIBITS
(Name VARCHAR2(20) NOT NULL,
    Hall VARCHAR2(4) NOT NULL,
    Opening_Time VARCHAR2(10) NOT NULL,
    Closing_Time VARCHAR2 (10) NOT NULL,
    CONSTRAINT exhibits_pk PRIMARY KEY(name)
    );

CREATE TABLE EMPLOYEES (
    employee_id NUMBER(3) NOT NULL,
    first_name VARCHAR2(15) NOT NULL,
    last_name VARCHAR2(15) NOT NULL,
    salary NUMBER(8,2) NOT NULL,
    phone_num NUMBER(10) NOT NULL,
    exhibit VARCHAR(20) NOT NULL,
    PRIMARY KEY(employee_id),
    FOREIGN KEY(exhibit) REFERENCES EXHIBITS(name)
);

CREATE TABLE PATRONS(
    patron_id NUMBER(7) NOT NULL,
    first_name VARCHAR2(15) NOT NULL,
    last_name VARCHAR2(15) NOT NULL,
    PRIMARY KEY (patron_id)
);

CREATE TABLE VIEWING_RECORDS(
    exhibit_name VARCHAR2(20) NOT NULL,
    patron_id NUMBER(7) NOT NULL,
    PRIMARY KEY(exhibit_name, patron_id),
    FOREIGN KEY(exhibit_name) REFERENCES EXHIBITS(name),
    FOREIGN KEY(patron_id) REFERENCES PATRONS(patron_id)
);

CREATE TABLE PIECES(
    ID NUMBER(4),
    Medium VARCHAR(2) NOT NULL,
    Name VARCHAR2(60),
    Artist VARCHAR2(20),
    Yr_of_Creation NUMBER(4),
    Country VARCHAR2(20),
    Exhibit VARCHAR2(20) NOT NULL,
    Employee_id NUMBER(3) NOT NULL,
    CONSTRAINT pieces_id_pk PRIMARY KEY(id),
    FOREIGN KEY(exhibit) references EXHIBITS(name),
    FOREIGN KEY(employee_id) REFERENCES EMPLOYEES(employee_id)
);
