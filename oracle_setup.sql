-- =================================================================
-- COURSE REGISTRATION SYSTEM - ORACLE XE FIXED SETUP
-- Uses SEQUENCES instead of IDENTITY (works on all Oracle versions)
-- =================================================================

-- Drop sequences if exist
BEGIN EXECUTE IMMEDIATE 'DROP SEQUENCE seq_roles'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP SEQUENCE seq_departments'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP SEQUENCE seq_users'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP SEQUENCE seq_programs'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP SEQUENCE seq_students'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP SEQUENCE seq_faculty'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP SEQUENCE seq_semesters'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP SEQUENCE seq_courses'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP SEQUENCE seq_offerings'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP SEQUENCE seq_registrations'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP SEQUENCE seq_vouchers'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP SEQUENCE seq_payments'; EXCEPTION WHEN OTHERS THEN NULL; END;
/

-- Drop tables if exist
BEGIN EXECUTE IMMEDIATE 'DROP TABLE payments CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE fee_vouchers CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE registrations CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE prerequisites CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE course_offerings CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE courses CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE students CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE faculty CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE programs CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE semesters CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE users CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE roles CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE departments CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/

-- =================================================================
-- CREATE SEQUENCES
-- =================================================================
CREATE SEQUENCE seq_roles START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_departments START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_users START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_programs START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_students START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_faculty START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_semesters START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_courses START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_offerings START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_registrations START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_vouchers START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_payments START WITH 1 INCREMENT BY 1;

-- =================================================================
-- CREATE TABLES
-- =================================================================

CREATE TABLE roles (
    role_id   NUMBER PRIMARY KEY,
    role_name VARCHAR2(50) NOT NULL
);

CREATE TABLE departments (
    department_id   NUMBER PRIMARY KEY,
    department_name VARCHAR2(255) NOT NULL
);

CREATE TABLE users (
    user_id       NUMBER PRIMARY KEY,
    first_name    VARCHAR2(100),
    last_name     VARCHAR2(100),
    email         VARCHAR2(255) UNIQUE NOT NULL,
    phone         VARCHAR2(20),
    password_hash VARCHAR2(255),
    date_of_birth DATE,
    gender        VARCHAR2(10),
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status        VARCHAR2(20) DEFAULT 'active',
    role_id       NUMBER REFERENCES roles(role_id)
);

CREATE TABLE programs (
    program_id     NUMBER PRIMARY KEY,
    program_name   VARCHAR2(255) NOT NULL,
    department_id  NUMBER REFERENCES departments(department_id),
    duration_years NUMBER DEFAULT 4
);

CREATE TABLE students (
    student_id       NUMBER PRIMARY KEY,
    roll_number      VARCHAR2(50) UNIQUE NOT NULL,
    program_id       NUMBER REFERENCES programs(program_id),
    current_semester NUMBER DEFAULT 1,
    enrollment_year  NUMBER,
    user_id          NUMBER REFERENCES users(user_id)
);

CREATE TABLE faculty (
    faculty_id    NUMBER PRIMARY KEY,
    employee_id   VARCHAR2(50) UNIQUE NOT NULL,
    department_id NUMBER REFERENCES departments(department_id),
    designation   VARCHAR2(100),
    user_id       NUMBER REFERENCES users(user_id)
);

CREATE TABLE semesters (
    semester_id NUMBER PRIMARY KEY,
    term        VARCHAR2(20),
    year        NUMBER,
    start_date  DATE,
    end_date    DATE
);

CREATE TABLE courses (
    course_id     NUMBER PRIMARY KEY,
    course_code   VARCHAR2(20) UNIQUE NOT NULL,
    course_title  VARCHAR2(255) NOT NULL,
    credit_hours  NUMBER DEFAULT 3,
    department_id NUMBER REFERENCES departments(department_id)
);

CREATE TABLE course_offerings (
    offering_id   NUMBER PRIMARY KEY,
    course_id     NUMBER REFERENCES courses(course_id),
    faculty_id    NUMBER REFERENCES faculty(faculty_id),
    semester_id   NUMBER REFERENCES semesters(semester_id),
    capacity      NUMBER DEFAULT 30,
    schedule_info VARCHAR2(255)
);

CREATE TABLE prerequisites (
    course_id              NUMBER REFERENCES courses(course_id),
    prerequisite_course_id NUMBER REFERENCES courses(course_id),
    PRIMARY KEY (course_id, prerequisite_course_id)
);

CREATE TABLE registrations (
    registration_id   NUMBER PRIMARY KEY,
    student_id        NUMBER REFERENCES students(student_id),
    offering_id       NUMBER REFERENCES course_offerings(offering_id),
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status            VARCHAR2(20) DEFAULT 'active',
    grade             VARCHAR2(5)
);

CREATE TABLE fee_vouchers (
    voucher_id   NUMBER PRIMARY KEY,
    student_id   NUMBER REFERENCES students(student_id),
    semester_id  NUMBER REFERENCES semesters(semester_id),
    total_amount NUMBER(10,2),
    issue_date   DATE,
    due_date     DATE,
    status       VARCHAR2(20) DEFAULT 'pending'
);

CREATE TABLE payments (
    payment_id     NUMBER PRIMARY KEY,
    voucher_id     NUMBER REFERENCES fee_vouchers(voucher_id),
    student_id     NUMBER REFERENCES students(student_id),
    amount_paid    NUMBER(10,2),
    payment_date   DATE,
    payment_method VARCHAR2(50)
);

-- =================================================================
-- INSERT DATA
-- =================================================================

-- ROLES
INSERT INTO roles VALUES (seq_roles.NEXTVAL, 'Admin');
INSERT INTO roles VALUES (seq_roles.NEXTVAL, 'Student');
INSERT INTO roles VALUES (seq_roles.NEXTVAL, 'Faculty');
INSERT INTO roles VALUES (seq_roles.NEXTVAL, 'Staff');
INSERT INTO roles VALUES (seq_roles.NEXTVAL, 'HOD');

-- DEPARTMENTS (20)
INSERT INTO departments VALUES (seq_departments.NEXTVAL, 'Computer Science');
INSERT INTO departments VALUES (seq_departments.NEXTVAL, 'Electrical Engineering');
INSERT INTO departments VALUES (seq_departments.NEXTVAL, 'Mathematics');
INSERT INTO departments VALUES (seq_departments.NEXTVAL, 'Physics');
INSERT INTO departments VALUES (seq_departments.NEXTVAL, 'Business Administration');
INSERT INTO departments VALUES (seq_departments.NEXTVAL, 'Mechanical Engineering');
INSERT INTO departments VALUES (seq_departments.NEXTVAL, 'Civil Engineering');
INSERT INTO departments VALUES (seq_departments.NEXTVAL, 'Software Engineering');
INSERT INTO departments VALUES (seq_departments.NEXTVAL, 'Artificial Intelligence');
INSERT INTO departments VALUES (seq_departments.NEXTVAL, 'Data Science');
INSERT INTO departments VALUES (seq_departments.NEXTVAL, 'Cybersecurity');
INSERT INTO departments VALUES (seq_departments.NEXTVAL, 'Chemistry');
INSERT INTO departments VALUES (seq_departments.NEXTVAL, 'Biology');
INSERT INTO departments VALUES (seq_departments.NEXTVAL, 'Economics');
INSERT INTO departments VALUES (seq_departments.NEXTVAL, 'Psychology');
INSERT INTO departments VALUES (seq_departments.NEXTVAL, 'English Literature');
INSERT INTO departments VALUES (seq_departments.NEXTVAL, 'Islamic Studies');
INSERT INTO departments VALUES (seq_departments.NEXTVAL, 'Architecture');
INSERT INTO departments VALUES (seq_departments.NEXTVAL, 'Media Studies');
INSERT INTO departments VALUES (seq_departments.NEXTVAL, 'Law');

-- USERS - 20 Students
INSERT INTO users VALUES (seq_users.NEXTVAL,'Ali','Hassan','ali.hassan@nu.edu.pk','0300-1111111','e3b0c44298fc1c149afb',DATE '2002-03-15','Male',CURRENT_TIMESTAMP,'active',2);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Sara','Khan','sara.khan@nu.edu.pk','0301-2222222','e3b0c44298fc1c149afb',DATE '2003-06-20','Female',CURRENT_TIMESTAMP,'active',2);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Usman','Malik','usman.malik@nu.edu.pk','0302-3333333','e3b0c44298fc1c149afb',DATE '2002-11-05','Male',CURRENT_TIMESTAMP,'active',2);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Ayesha','Siddiqui','ayesha.siddiqui@nu.edu.pk','0303-4444444','e3b0c44298fc1c149afb',DATE '2003-01-25','Female',CURRENT_TIMESTAMP,'active',2);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Bilal','Ahmed','bilal.ahmed@nu.edu.pk','0304-5555555','e3b0c44298fc1c149afb',DATE '2002-07-10','Male',CURRENT_TIMESTAMP,'active',2);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Hina','Qureshi','hina.qureshi@nu.edu.pk','0305-6666666','e3b0c44298fc1c149afb',DATE '2003-09-18','Female',CURRENT_TIMESTAMP,'active',2);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Zaid','Farooq','zaid.farooq@nu.edu.pk','0306-7777777','e3b0c44298fc1c149afb',DATE '2002-04-22','Male',CURRENT_TIMESTAMP,'active',2);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Fatima','Zahra','fatima.zahra@nu.edu.pk','0307-8888888','e3b0c44298fc1c149afb',DATE '2003-12-30','Female',CURRENT_TIMESTAMP,'active',2);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Omar','Sheikh','omar.sheikh@nu.edu.pk','0308-9999999','e3b0c44298fc1c149afb',DATE '2002-08-14','Male',CURRENT_TIMESTAMP,'active',2);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Nadia','Hussain','nadia.hussain@nu.edu.pk','0309-1010101','e3b0c44298fc1c149afb',DATE '2003-02-28','Female',CURRENT_TIMESTAMP,'active',2);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Hamza','Raza','hamza.raza@nu.edu.pk','0310-1111112','e3b0c44298fc1c149afb',DATE '2002-05-19','Male',CURRENT_TIMESTAMP,'active',2);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Sana','Baig','sana.baig@nu.edu.pk','0311-2222223','e3b0c44298fc1c149afb',DATE '2003-07-07','Female',CURRENT_TIMESTAMP,'active',2);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Kamran','Ali','kamran.ali@nu.edu.pk','0312-3333334','e3b0c44298fc1c149afb',DATE '2002-10-11','Male',CURRENT_TIMESTAMP,'active',2);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Mariam','Tariq','mariam.tariq@nu.edu.pk','0313-4444445','e3b0c44298fc1c149afb',DATE '2003-03-16','Female',CURRENT_TIMESTAMP,'active',2);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Fahad','Nawaz','fahad.nawaz@nu.edu.pk','0314-5555556','e3b0c44298fc1c149afb',DATE '2002-06-23','Male',CURRENT_TIMESTAMP,'active',2);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Zara','Iqbal','zara.iqbal@nu.edu.pk','0315-6666667','e3b0c44298fc1c149afb',DATE '2003-08-04','Female',CURRENT_TIMESTAMP,'active',2);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Asad','Mehmood','asad.mehmood@nu.edu.pk','0316-7777778','e3b0c44298fc1c149afb',DATE '2002-12-01','Male',CURRENT_TIMESTAMP,'active',2);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Rabia','Noor','rabia.noor@nu.edu.pk','0317-8888889','e3b0c44298fc1c149afb',DATE '2003-04-09','Female',CURRENT_TIMESTAMP,'active',2);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Tariq','Javed','tariq.javed@nu.edu.pk','0318-9999990','e3b0c44298fc1c149afb',DATE '2002-09-27','Male',CURRENT_TIMESTAMP,'active',2);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Amna','Waheed','amna.waheed@nu.edu.pk','0319-1010102','e3b0c44298fc1c149afb',DATE '2003-11-13','Female',CURRENT_TIMESTAMP,'active',2);

-- USERS - 20 Faculty
INSERT INTO users VALUES (seq_users.NEXTVAL,'Dr. Irfan','Ullah','irfan.ullah@nu.edu.pk','0320-1111113','e3b0c44298fc1c149afb',DATE '1978-03-10','Male',CURRENT_TIMESTAMP,'active',3);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Dr. Nasreen','Bano','nasreen.bano@nu.edu.pk','0321-2222224','e3b0c44298fc1c149afb',DATE '1980-06-15','Female',CURRENT_TIMESTAMP,'active',3);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Prof. Khalid','Mehmood','khalid.mehmood@nu.edu.pk','0322-3333335','e3b0c44298fc1c149afb',DATE '1975-09-20','Male',CURRENT_TIMESTAMP,'active',3);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Dr. Saima','Rashid','saima.rashid@nu.edu.pk','0323-4444446','e3b0c44298fc1c149afb',DATE '1982-12-05','Female',CURRENT_TIMESTAMP,'active',3);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Dr. Adnan','Bashir','adnan.bashir@nu.edu.pk','0324-5555557','e3b0c44298fc1c149afb',DATE '1979-02-28','Male',CURRENT_TIMESTAMP,'active',3);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Dr. Farzana','Kausar','farzana.kausar@nu.edu.pk','0325-6666668','e3b0c44298fc1c149afb',DATE '1983-07-14','Female',CURRENT_TIMESTAMP,'active',3);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Prof. Zafar','Iqbal','zafar.iqbal@nu.edu.pk','0326-7777779','e3b0c44298fc1c149afb',DATE '1970-11-22','Male',CURRENT_TIMESTAMP,'active',3);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Dr. Huma','Shahid','huma.shahid@nu.edu.pk','0327-8888880','e3b0c44298fc1c149afb',DATE '1985-04-30','Female',CURRENT_TIMESTAMP,'active',3);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Dr. Naveed','Anwar','naveed.anwar@nu.edu.pk','0328-9999991','e3b0c44298fc1c149afb',DATE '1977-08-17','Male',CURRENT_TIMESTAMP,'active',3);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Dr. Lubna','Mirza','lubna.mirza@nu.edu.pk','0329-1010103','e3b0c44298fc1c149afb',DATE '1981-01-09','Female',CURRENT_TIMESTAMP,'active',3);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Prof. Shoaib','Akhtar','shoaib.akhtar@nu.edu.pk','0330-1111114','e3b0c44298fc1c149afb',DATE '1973-05-25','Male',CURRENT_TIMESTAMP,'active',3);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Dr. Shazia','Parveen','shazia.parveen@nu.edu.pk','0331-2222225','e3b0c44298fc1c149afb',DATE '1984-10-03','Female',CURRENT_TIMESTAMP,'active',3);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Dr. Imran','Ghani','imran.ghani@nu.edu.pk','0332-3333336','e3b0c44298fc1c149afb',DATE '1976-03-18','Male',CURRENT_TIMESTAMP,'active',3);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Dr. Rukhsana','Begum','rukhsana.begum@nu.edu.pk','0333-4444447','e3b0c44298fc1c149afb',DATE '1986-06-27','Female',CURRENT_TIMESTAMP,'active',3);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Prof. Waqar','Younis','waqar.younis@nu.edu.pk','0334-5555558','e3b0c44298fc1c149afb',DATE '1971-09-12','Male',CURRENT_TIMESTAMP,'active',3);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Dr. Tahira','Naz','tahira.naz@nu.edu.pk','0335-6666669','e3b0c44298fc1c149afb',DATE '1987-12-21','Female',CURRENT_TIMESTAMP,'active',3);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Dr. Arshad','Saleem','arshad.saleem@nu.edu.pk','0336-7777770','e3b0c44298fc1c149afb',DATE '1974-02-14','Male',CURRENT_TIMESTAMP,'active',3);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Dr. Mehwish','Alam','mehwish.alam@nu.edu.pk','0337-8888881','e3b0c44298fc1c149afb',DATE '1988-07-06','Female',CURRENT_TIMESTAMP,'active',3);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Prof. Ejaz','Ahmad','ejaz.ahmad@nu.edu.pk','0338-9999992','e3b0c44298fc1c149afb',DATE '1969-11-30','Male',CURRENT_TIMESTAMP,'active',3);
INSERT INTO users VALUES (seq_users.NEXTVAL,'Dr. Sobia','Anwar','sobia.anwar@nu.edu.pk','0339-1010104','e3b0c44298fc1c149afb',DATE '1989-04-19','Female',CURRENT_TIMESTAMP,'active',3);

-- PROGRAMS (20)
INSERT INTO programs VALUES (seq_programs.NEXTVAL,'BS Computer Science',1,4);
INSERT INTO programs VALUES (seq_programs.NEXTVAL,'BS Software Engineering',8,4);
INSERT INTO programs VALUES (seq_programs.NEXTVAL,'BS Electrical Engineering',2,4);
INSERT INTO programs VALUES (seq_programs.NEXTVAL,'BS Mechanical Engineering',6,4);
INSERT INTO programs VALUES (seq_programs.NEXTVAL,'BS Civil Engineering',7,4);
INSERT INTO programs VALUES (seq_programs.NEXTVAL,'BS Artificial Intelligence',9,4);
INSERT INTO programs VALUES (seq_programs.NEXTVAL,'BS Data Science',10,4);
INSERT INTO programs VALUES (seq_programs.NEXTVAL,'BS Cybersecurity',11,4);
INSERT INTO programs VALUES (seq_programs.NEXTVAL,'BS Mathematics',3,4);
INSERT INTO programs VALUES (seq_programs.NEXTVAL,'BS Physics',4,4);
INSERT INTO programs VALUES (seq_programs.NEXTVAL,'BBA Business Administration',5,4);
INSERT INTO programs VALUES (seq_programs.NEXTVAL,'BS Chemistry',12,4);
INSERT INTO programs VALUES (seq_programs.NEXTVAL,'BS Biology',13,4);
INSERT INTO programs VALUES (seq_programs.NEXTVAL,'BS Economics',14,4);
INSERT INTO programs VALUES (seq_programs.NEXTVAL,'BS Psychology',15,4);
INSERT INTO programs VALUES (seq_programs.NEXTVAL,'BS English Literature',16,4);
INSERT INTO programs VALUES (seq_programs.NEXTVAL,'MS Computer Science',1,2);
INSERT INTO programs VALUES (seq_programs.NEXTVAL,'MS Artificial Intelligence',9,2);
INSERT INTO programs VALUES (seq_programs.NEXTVAL,'MBA Business Administration',5,2);
INSERT INTO programs VALUES (seq_programs.NEXTVAL,'BS Architecture',18,5);

-- STUDENTS (20)
INSERT INTO students VALUES (seq_students.NEXTVAL,'K260001',1,4,2022,1);
INSERT INTO students VALUES (seq_students.NEXTVAL,'K260002',2,3,2023,2);
INSERT INTO students VALUES (seq_students.NEXTVAL,'K260003',1,5,2022,3);
INSERT INTO students VALUES (seq_students.NEXTVAL,'K260004',6,2,2024,4);
INSERT INTO students VALUES (seq_students.NEXTVAL,'K260005',3,4,2022,5);
INSERT INTO students VALUES (seq_students.NEXTVAL,'K260006',7,3,2023,6);
INSERT INTO students VALUES (seq_students.NEXTVAL,'K260007',1,6,2021,7);
INSERT INTO students VALUES (seq_students.NEXTVAL,'K260008',2,2,2024,8);
INSERT INTO students VALUES (seq_students.NEXTVAL,'K260009',8,4,2022,9);
INSERT INTO students VALUES (seq_students.NEXTVAL,'K260010',11,3,2023,10);
INSERT INTO students VALUES (seq_students.NEXTVAL,'K260011',1,7,2021,11);
INSERT INTO students VALUES (seq_students.NEXTVAL,'K260012',4,5,2022,12);
INSERT INTO students VALUES (seq_students.NEXTVAL,'K260013',5,4,2022,13);
INSERT INTO students VALUES (seq_students.NEXTVAL,'K260014',6,2,2024,14);
INSERT INTO students VALUES (seq_students.NEXTVAL,'K260015',9,3,2023,15);
INSERT INTO students VALUES (seq_students.NEXTVAL,'K260016',10,4,2022,16);
INSERT INTO students VALUES (seq_students.NEXTVAL,'K260017',2,6,2021,17);
INSERT INTO students VALUES (seq_students.NEXTVAL,'K260018',7,1,2025,18);
INSERT INTO students VALUES (seq_students.NEXTVAL,'K260019',3,5,2022,19);
INSERT INTO students VALUES (seq_students.NEXTVAL,'K260020',1,3,2023,20);

-- FACULTY (20)
INSERT INTO faculty VALUES (seq_faculty.NEXTVAL,'EMP001',1,'Assistant Professor',21);
INSERT INTO faculty VALUES (seq_faculty.NEXTVAL,'EMP002',2,'Associate Professor',22);
INSERT INTO faculty VALUES (seq_faculty.NEXTVAL,'EMP003',1,'Professor',23);
INSERT INTO faculty VALUES (seq_faculty.NEXTVAL,'EMP004',9,'Assistant Professor',24);
INSERT INTO faculty VALUES (seq_faculty.NEXTVAL,'EMP005',8,'Lecturer',25);
INSERT INTO faculty VALUES (seq_faculty.NEXTVAL,'EMP006',3,'Associate Professor',26);
INSERT INTO faculty VALUES (seq_faculty.NEXTVAL,'EMP007',1,'Professor',27);
INSERT INTO faculty VALUES (seq_faculty.NEXTVAL,'EMP008',10,'Assistant Professor',28);
INSERT INTO faculty VALUES (seq_faculty.NEXTVAL,'EMP009',6,'Associate Professor',29);
INSERT INTO faculty VALUES (seq_faculty.NEXTVAL,'EMP010',7,'Lecturer',30);
INSERT INTO faculty VALUES (seq_faculty.NEXTVAL,'EMP011',4,'Professor',31);
INSERT INTO faculty VALUES (seq_faculty.NEXTVAL,'EMP012',5,'Assistant Professor',32);
INSERT INTO faculty VALUES (seq_faculty.NEXTVAL,'EMP013',11,'Associate Professor',33);
INSERT INTO faculty VALUES (seq_faculty.NEXTVAL,'EMP014',2,'Lecturer',34);
INSERT INTO faculty VALUES (seq_faculty.NEXTVAL,'EMP015',1,'Assistant Professor',35);
INSERT INTO faculty VALUES (seq_faculty.NEXTVAL,'EMP016',9,'Professor',36);
INSERT INTO faculty VALUES (seq_faculty.NEXTVAL,'EMP017',8,'Associate Professor',37);
INSERT INTO faculty VALUES (seq_faculty.NEXTVAL,'EMP018',3,'Lecturer',38);
INSERT INTO faculty VALUES (seq_faculty.NEXTVAL,'EMP019',10,'Assistant Professor',39);
INSERT INTO faculty VALUES (seq_faculty.NEXTVAL,'EMP020',5,'Associate Professor',40);

-- SEMESTERS (20)
INSERT INTO semesters VALUES (seq_semesters.NEXTVAL,'Fall',2021,DATE '2021-09-01',DATE '2022-01-15');
INSERT INTO semesters VALUES (seq_semesters.NEXTVAL,'Spring',2022,DATE '2022-02-01',DATE '2022-06-30');
INSERT INTO semesters VALUES (seq_semesters.NEXTVAL,'Summer',2022,DATE '2022-07-01',DATE '2022-08-31');
INSERT INTO semesters VALUES (seq_semesters.NEXTVAL,'Fall',2022,DATE '2022-09-01',DATE '2023-01-15');
INSERT INTO semesters VALUES (seq_semesters.NEXTVAL,'Spring',2023,DATE '2023-02-01',DATE '2023-06-30');
INSERT INTO semesters VALUES (seq_semesters.NEXTVAL,'Summer',2023,DATE '2023-07-01',DATE '2023-08-31');
INSERT INTO semesters VALUES (seq_semesters.NEXTVAL,'Fall',2023,DATE '2023-09-01',DATE '2024-01-15');
INSERT INTO semesters VALUES (seq_semesters.NEXTVAL,'Spring',2024,DATE '2024-02-01',DATE '2024-06-30');
INSERT INTO semesters VALUES (seq_semesters.NEXTVAL,'Summer',2024,DATE '2024-07-01',DATE '2024-08-31');
INSERT INTO semesters VALUES (seq_semesters.NEXTVAL,'Fall',2024,DATE '2024-09-01',DATE '2025-01-15');
INSERT INTO semesters VALUES (seq_semesters.NEXTVAL,'Spring',2025,DATE '2025-02-01',DATE '2025-06-30');
INSERT INTO semesters VALUES (seq_semesters.NEXTVAL,'Summer',2025,DATE '2025-07-01',DATE '2025-08-31');
INSERT INTO semesters VALUES (seq_semesters.NEXTVAL,'Fall',2025,DATE '2025-09-01',DATE '2026-01-15');
INSERT INTO semesters VALUES (seq_semesters.NEXTVAL,'Spring',2026,DATE '2026-02-01',DATE '2026-06-30');
INSERT INTO semesters VALUES (seq_semesters.NEXTVAL,'Fall',2019,DATE '2019-09-01',DATE '2020-01-15');
INSERT INTO semesters VALUES (seq_semesters.NEXTVAL,'Spring',2020,DATE '2020-02-01',DATE '2020-06-30');
INSERT INTO semesters VALUES (seq_semesters.NEXTVAL,'Fall',2020,DATE '2020-09-01',DATE '2021-01-15');
INSERT INTO semesters VALUES (seq_semesters.NEXTVAL,'Spring',2021,DATE '2021-02-01',DATE '2021-06-30');
INSERT INTO semesters VALUES (seq_semesters.NEXTVAL,'Summer',2021,DATE '2021-07-01',DATE '2021-08-31');
INSERT INTO semesters VALUES (seq_semesters.NEXTVAL,'Summer',2026,DATE '2026-07-01',DATE '2026-08-31');

-- COURSES (20)
INSERT INTO courses VALUES (seq_courses.NEXTVAL,'CS101','Introduction to Programming',3,1);
INSERT INTO courses VALUES (seq_courses.NEXTVAL,'CS201','Data Structures',3,1);
INSERT INTO courses VALUES (seq_courses.NEXTVAL,'CS301','Algorithms',3,1);
INSERT INTO courses VALUES (seq_courses.NEXTVAL,'CS401','Database Systems',3,1);
INSERT INTO courses VALUES (seq_courses.NEXTVAL,'CS501','Operating Systems',3,1);
INSERT INTO courses VALUES (seq_courses.NEXTVAL,'AI101','Introduction to AI',3,9);
INSERT INTO courses VALUES (seq_courses.NEXTVAL,'AI201','Machine Learning',3,9);
INSERT INTO courses VALUES (seq_courses.NEXTVAL,'SE101','Software Engineering',3,8);
INSERT INTO courses VALUES (seq_courses.NEXTVAL,'SE201','Software Design Patterns',3,8);
INSERT INTO courses VALUES (seq_courses.NEXTVAL,'MT101','Calculus I',3,3);
INSERT INTO courses VALUES (seq_courses.NEXTVAL,'MT201','Linear Algebra',3,3);
INSERT INTO courses VALUES (seq_courses.NEXTVAL,'PH101','Physics I',3,4);
INSERT INTO courses VALUES (seq_courses.NEXTVAL,'EE101','Circuit Analysis',3,2);
INSERT INTO courses VALUES (seq_courses.NEXTVAL,'EE201','Digital Electronics',3,2);
INSERT INTO courses VALUES (seq_courses.NEXTVAL,'DS101','Data Science Fundamentals',3,10);
INSERT INTO courses VALUES (seq_courses.NEXTVAL,'CY101','Cybersecurity Basics',3,11);
INSERT INTO courses VALUES (seq_courses.NEXTVAL,'BA101','Business Communication',3,5);
INSERT INTO courses VALUES (seq_courses.NEXTVAL,'CS601','Computer Networks',3,1);
INSERT INTO courses VALUES (seq_courses.NEXTVAL,'CS701','Web Development',3,1);
INSERT INTO courses VALUES (seq_courses.NEXTVAL,'CS801','Mobile App Development',3,1);

-- COURSE OFFERINGS (20) - semester_id 11 = Spring 2025
INSERT INTO course_offerings VALUES (seq_offerings.NEXTVAL,1,1,11,40,'Mon/Wed 9:00-10:30');
INSERT INTO course_offerings VALUES (seq_offerings.NEXTVAL,2,3,11,35,'Tue/Thu 11:00-12:30');
INSERT INTO course_offerings VALUES (seq_offerings.NEXTVAL,3,7,11,30,'Mon/Wed 14:00-15:30');
INSERT INTO course_offerings VALUES (seq_offerings.NEXTVAL,4,1,11,40,'Tue/Thu 9:00-10:30');
INSERT INTO course_offerings VALUES (seq_offerings.NEXTVAL,5,15,11,35,'Fri 9:00-12:00');
INSERT INTO course_offerings VALUES (seq_offerings.NEXTVAL,6,4,11,30,'Mon/Wed 11:00-12:30');
INSERT INTO course_offerings VALUES (seq_offerings.NEXTVAL,7,16,11,25,'Tue/Thu 14:00-15:30');
INSERT INTO course_offerings VALUES (seq_offerings.NEXTVAL,8,5,11,40,'Mon/Wed 9:00-10:30');
INSERT INTO course_offerings VALUES (seq_offerings.NEXTVAL,9,17,11,30,'Tue/Thu 11:00-12:30');
INSERT INTO course_offerings VALUES (seq_offerings.NEXTVAL,10,6,11,45,'Fri 13:00-16:00');
INSERT INTO course_offerings VALUES (seq_offerings.NEXTVAL,11,18,11,40,'Mon/Wed 14:00-15:30');
INSERT INTO course_offerings VALUES (seq_offerings.NEXTVAL,12,11,11,50,'Tue/Thu 9:00-10:30');
INSERT INTO course_offerings VALUES (seq_offerings.NEXTVAL,13,2,11,35,'Mon/Wed 11:00-12:30');
INSERT INTO course_offerings VALUES (seq_offerings.NEXTVAL,14,14,11,30,'Tue/Thu 14:00-15:30');
INSERT INTO course_offerings VALUES (seq_offerings.NEXTVAL,15,8,11,35,'Fri 9:00-12:00');
INSERT INTO course_offerings VALUES (seq_offerings.NEXTVAL,16,13,11,30,'Mon/Wed 9:00-10:30');
INSERT INTO course_offerings VALUES (seq_offerings.NEXTVAL,17,12,11,40,'Tue/Thu 11:00-12:30');
INSERT INTO course_offerings VALUES (seq_offerings.NEXTVAL,18,7,11,35,'Mon/Wed 14:00-15:30');
INSERT INTO course_offerings VALUES (seq_offerings.NEXTVAL,19,1,11,40,'Tue/Thu 9:00-10:30');
INSERT INTO course_offerings VALUES (seq_offerings.NEXTVAL,20,3,11,35,'Fri 13:00-16:00');

-- PREREQUISITES (20)
INSERT INTO prerequisites VALUES (2,1);
INSERT INTO prerequisites VALUES (3,2);
INSERT INTO prerequisites VALUES (4,1);
INSERT INTO prerequisites VALUES (5,4);
INSERT INTO prerequisites VALUES (7,6);
INSERT INTO prerequisites VALUES (7,10);
INSERT INTO prerequisites VALUES (9,8);
INSERT INTO prerequisites VALUES (11,10);
INSERT INTO prerequisites VALUES (14,13);
INSERT INTO prerequisites VALUES (15,10);
INSERT INTO prerequisites VALUES (15,7);
INSERT INTO prerequisites VALUES (16,1);
INSERT INTO prerequisites VALUES (18,5);
INSERT INTO prerequisites VALUES (19,1);
INSERT INTO prerequisites VALUES (20,19);
INSERT INTO prerequisites VALUES (6,1);
INSERT INTO prerequisites VALUES (6,10);
INSERT INTO prerequisites VALUES (3,10);
INSERT INTO prerequisites VALUES (5,1);
INSERT INTO prerequisites VALUES (4,10);

-- REGISTRATIONS (20)
INSERT INTO registrations VALUES (seq_registrations.NEXTVAL,1,1,TIMESTAMP '2025-02-05 10:00:00','completed','A');
INSERT INTO registrations VALUES (seq_registrations.NEXTVAL,2,2,TIMESTAMP '2025-02-05 10:05:00','completed','B+');
INSERT INTO registrations VALUES (seq_registrations.NEXTVAL,3,3,TIMESTAMP '2025-02-05 10:10:00','active',NULL);
INSERT INTO registrations VALUES (seq_registrations.NEXTVAL,4,6,TIMESTAMP '2025-02-05 10:15:00','active',NULL);
INSERT INTO registrations VALUES (seq_registrations.NEXTVAL,5,13,TIMESTAMP '2025-02-05 10:20:00','active',NULL);
INSERT INTO registrations VALUES (seq_registrations.NEXTVAL,6,15,TIMESTAMP '2025-02-05 10:25:00','active',NULL);
INSERT INTO registrations VALUES (seq_registrations.NEXTVAL,7,4,TIMESTAMP '2025-02-05 10:30:00','completed','A+');
INSERT INTO registrations VALUES (seq_registrations.NEXTVAL,8,8,TIMESTAMP '2025-02-05 10:35:00','active',NULL);
INSERT INTO registrations VALUES (seq_registrations.NEXTVAL,9,16,TIMESTAMP '2025-02-05 10:40:00','active',NULL);
INSERT INTO registrations VALUES (seq_registrations.NEXTVAL,10,17,TIMESTAMP '2025-02-05 10:45:00','active',NULL);
INSERT INTO registrations VALUES (seq_registrations.NEXTVAL,11,5,TIMESTAMP '2025-02-05 10:50:00','completed','B');
INSERT INTO registrations VALUES (seq_registrations.NEXTVAL,12,14,TIMESTAMP '2025-02-05 10:55:00','active',NULL);
INSERT INTO registrations VALUES (seq_registrations.NEXTVAL,13,7,TIMESTAMP '2025-02-05 11:00:00','active',NULL);
INSERT INTO registrations VALUES (seq_registrations.NEXTVAL,14,6,TIMESTAMP '2025-02-05 11:05:00','active',NULL);
INSERT INTO registrations VALUES (seq_registrations.NEXTVAL,15,10,TIMESTAMP '2025-02-05 11:10:00','completed','A');
INSERT INTO registrations VALUES (seq_registrations.NEXTVAL,16,12,TIMESTAMP '2025-02-05 11:15:00','active',NULL);
INSERT INTO registrations VALUES (seq_registrations.NEXTVAL,17,19,TIMESTAMP '2025-02-05 11:20:00','active',NULL);
INSERT INTO registrations VALUES (seq_registrations.NEXTVAL,18,1,TIMESTAMP '2025-02-05 11:25:00','active',NULL);
INSERT INTO registrations VALUES (seq_registrations.NEXTVAL,19,3,TIMESTAMP '2025-02-05 11:30:00','dropped',NULL);
INSERT INTO registrations VALUES (seq_registrations.NEXTVAL,20,2,TIMESTAMP '2025-02-05 11:35:00','active',NULL);

-- FEE VOUCHERS (20)
INSERT INTO fee_vouchers VALUES (seq_vouchers.NEXTVAL,1,11,45000,DATE '2025-01-15',DATE '2025-02-15','paid');
INSERT INTO fee_vouchers VALUES (seq_vouchers.NEXTVAL,2,11,45000,DATE '2025-01-15',DATE '2025-02-15','paid');
INSERT INTO fee_vouchers VALUES (seq_vouchers.NEXTVAL,3,11,47000,DATE '2025-01-15',DATE '2025-02-15','pending');
INSERT INTO fee_vouchers VALUES (seq_vouchers.NEXTVAL,4,11,45000,DATE '2025-01-15',DATE '2025-02-15','paid');
INSERT INTO fee_vouchers VALUES (seq_vouchers.NEXTVAL,5,11,50000,DATE '2025-01-15',DATE '2025-02-15','overdue');
INSERT INTO fee_vouchers VALUES (seq_vouchers.NEXTVAL,6,11,45000,DATE '2025-01-15',DATE '2025-02-15','paid');
INSERT INTO fee_vouchers VALUES (seq_vouchers.NEXTVAL,7,11,47000,DATE '2025-01-15',DATE '2025-02-15','paid');
INSERT INTO fee_vouchers VALUES (seq_vouchers.NEXTVAL,8,11,45000,DATE '2025-01-15',DATE '2025-02-15','pending');
INSERT INTO fee_vouchers VALUES (seq_vouchers.NEXTVAL,9,11,48000,DATE '2025-01-15',DATE '2025-02-15','paid');
INSERT INTO fee_vouchers VALUES (seq_vouchers.NEXTVAL,10,11,45000,DATE '2025-01-15',DATE '2025-02-15','paid');
INSERT INTO fee_vouchers VALUES (seq_vouchers.NEXTVAL,11,11,47000,DATE '2025-01-15',DATE '2025-02-15','overdue');
INSERT INTO fee_vouchers VALUES (seq_vouchers.NEXTVAL,12,11,50000,DATE '2025-01-15',DATE '2025-02-15','paid');
INSERT INTO fee_vouchers VALUES (seq_vouchers.NEXTVAL,13,11,45000,DATE '2025-01-15',DATE '2025-02-15','pending');
INSERT INTO fee_vouchers VALUES (seq_vouchers.NEXTVAL,14,11,45000,DATE '2025-01-15',DATE '2025-02-15','paid');
INSERT INTO fee_vouchers VALUES (seq_vouchers.NEXTVAL,15,11,47000,DATE '2025-01-15',DATE '2025-02-15','paid');
INSERT INTO fee_vouchers VALUES (seq_vouchers.NEXTVAL,16,11,45000,DATE '2025-01-15',DATE '2025-02-15','paid');
INSERT INTO fee_vouchers VALUES (seq_vouchers.NEXTVAL,17,11,48000,DATE '2025-01-15',DATE '2025-02-15','overdue');
INSERT INTO fee_vouchers VALUES (seq_vouchers.NEXTVAL,18,11,45000,DATE '2025-01-15',DATE '2025-02-15','pending');
INSERT INTO fee_vouchers VALUES (seq_vouchers.NEXTVAL,19,11,45000,DATE '2025-01-15',DATE '2025-02-15','paid');
INSERT INTO fee_vouchers VALUES (seq_vouchers.NEXTVAL,20,11,47000,DATE '2025-01-15',DATE '2025-02-15','paid');

-- PAYMENTS (20)
INSERT INTO payments VALUES (seq_payments.NEXTVAL,1,1,45000,DATE '2025-02-10','Bank Transfer');
INSERT INTO payments VALUES (seq_payments.NEXTVAL,2,2,45000,DATE '2025-02-08','Online');
INSERT INTO payments VALUES (seq_payments.NEXTVAL,4,4,45000,DATE '2025-02-12','Cash');
INSERT INTO payments VALUES (seq_payments.NEXTVAL,6,6,45000,DATE '2025-02-07','Bank Transfer');
INSERT INTO payments VALUES (seq_payments.NEXTVAL,7,7,47000,DATE '2025-02-09','Online');
INSERT INTO payments VALUES (seq_payments.NEXTVAL,9,9,48000,DATE '2025-02-11','Cash');
INSERT INTO payments VALUES (seq_payments.NEXTVAL,10,10,45000,DATE '2025-02-06','Bank Transfer');
INSERT INTO payments VALUES (seq_payments.NEXTVAL,12,12,50000,DATE '2025-02-10','Online');
INSERT INTO payments VALUES (seq_payments.NEXTVAL,14,14,45000,DATE '2025-02-13','Cash');
INSERT INTO payments VALUES (seq_payments.NEXTVAL,15,15,47000,DATE '2025-02-08','Bank Transfer');
INSERT INTO payments VALUES (seq_payments.NEXTVAL,16,16,45000,DATE '2025-02-07','Online');
INSERT INTO payments VALUES (seq_payments.NEXTVAL,19,19,45000,DATE '2025-02-09','Cash');
INSERT INTO payments VALUES (seq_payments.NEXTVAL,20,20,47000,DATE '2025-02-11','Bank Transfer');
INSERT INTO payments VALUES (seq_payments.NEXTVAL,1,1,500,DATE '2025-01-20','Online');
INSERT INTO payments VALUES (seq_payments.NEXTVAL,2,2,500,DATE '2025-01-18','Cash');
INSERT INTO payments VALUES (seq_payments.NEXTVAL,4,4,500,DATE '2025-01-22','Bank Transfer');
INSERT INTO payments VALUES (seq_payments.NEXTVAL,6,6,500,DATE '2025-01-19','Online');
INSERT INTO payments VALUES (seq_payments.NEXTVAL,7,7,500,DATE '2025-01-21','Cash');
INSERT INTO payments VALUES (seq_payments.NEXTVAL,9,9,500,DATE '2025-01-23','Bank Transfer');
INSERT INTO payments VALUES (seq_payments.NEXTVAL,10,10,500,DATE '2025-01-17','Online');

COMMIT;

-- VERIFY ROW COUNTS
SELECT 'roles' AS tbl, COUNT(*) AS total FROM roles UNION ALL
SELECT 'departments', COUNT(*) FROM departments UNION ALL
SELECT 'users', COUNT(*) FROM users UNION ALL
SELECT 'programs', COUNT(*) FROM programs UNION ALL
SELECT 'students', COUNT(*) FROM students UNION ALL
SELECT 'faculty', COUNT(*) FROM faculty UNION ALL
SELECT 'semesters', COUNT(*) FROM semesters UNION ALL
SELECT 'courses', COUNT(*) FROM courses UNION ALL
SELECT 'course_offerings', COUNT(*) FROM course_offerings UNION ALL
SELECT 'prerequisites', COUNT(*) FROM prerequisites UNION ALL
SELECT 'registrations', COUNT(*) FROM registrations UNION ALL
SELECT 'fee_vouchers', COUNT(*) FROM fee_vouchers UNION ALL
SELECT 'payments', COUNT(*) FROM payments;