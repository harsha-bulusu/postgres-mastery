-- Drop tables if they exist
DROP TABLE IF EXISTS dept_emp, dept_manager, titles, salaries, employees, departments CASCADE;

-- Create tables
CREATE TABLE employees (
    emp_no      INT PRIMARY KEY,
    birth_date  DATE NOT NULL,
    first_name  VARCHAR(14) NOT NULL,
    last_name   VARCHAR(16) NOT NULL,
    gender      CHAR(1) NOT NULL CHECK (gender IN ('M','F')),
    hire_date   DATE NOT NULL
);

CREATE TABLE departments (
    dept_no     CHAR(4) PRIMARY KEY,
    dept_name   VARCHAR(40) UNIQUE NOT NULL
);

CREATE TABLE dept_manager (
   emp_no       INT NOT NULL REFERENCES employees(emp_no) ON DELETE CASCADE,
   dept_no      CHAR(4) NOT NULL REFERENCES departments(dept_no) ON DELETE CASCADE,
   from_date    DATE NOT NULL,
   to_date      DATE NOT NULL,
   PRIMARY KEY (emp_no, dept_no)
); 

CREATE TABLE dept_emp (
    emp_no      INT NOT NULL REFERENCES employees(emp_no) ON DELETE CASCADE,
    dept_no     CHAR(4) NOT NULL REFERENCES departments(dept_no) ON DELETE CASCADE,
    from_date   DATE NOT NULL,
    to_date     DATE NOT NULL,
    PRIMARY KEY (emp_no, dept_no)
);

CREATE TABLE titles (
    emp_no      INT NOT NULL REFERENCES employees(emp_no) ON DELETE CASCADE,
    title       VARCHAR(50) NOT NULL,
    from_date   DATE NOT NULL,
    to_date     DATE,
    PRIMARY KEY (emp_no, title, from_date)
); 

CREATE TABLE salaries (
    emp_no      INT NOT NULL REFERENCES employees(emp_no) ON DELETE CASCADE,
    salary      INT NOT NULL,
    from_date   DATE NOT NULL,
    to_date     DATE NOT NULL,
    PRIMARY KEY (emp_no, from_date)
); 

-- Views
CREATE OR REPLACE VIEW dept_emp_latest_date AS
    SELECT emp_no, MAX(from_date) AS from_date, MAX(to_date) AS to_date
    FROM dept_emp
    GROUP BY emp_no;

CREATE OR REPLACE VIEW current_dept_emp AS
    SELECT l.emp_no, d.dept_no, l.from_date, l.to_date
    FROM dept_emp d
    INNER JOIN dept_emp_latest_date l
      ON d.emp_no = l.emp_no AND d.from_date = l.from_date AND l.to_date = d.to_date;
