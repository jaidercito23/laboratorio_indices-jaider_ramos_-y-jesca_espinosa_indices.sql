```sql
SELECT index_name, index_type, uniqueness, status
FROM user_indexes
WHERE table_name IN ('EMPLOYEES', 'DEPARTMENTS')
ORDER BY table_name, index_name;

SELECT constraint_name, constraint_type, table_name, status
FROM user_constraints
WHERE table_name IN ('EMPLOYEES', 'DEPARTMENTS')
ORDER BY table_name, constraint_type;

ALTER TABLE employees DISABLE CONSTRAINT EMP_DEPT_FK;
ALTER TABLE employees DISABLE CONSTRAINT EMP_JOB_FK;
ALTER TABLE employees DISABLE CONSTRAINT EMP_MANAGER_FK;
ALTER TABLE employees DISABLE CONSTRAINT EMP_EMAIL_UK;
ALTER TABLE employees DISABLE CONSTRAINT EMP_LAST_NAME_NN;
ALTER TABLE employees DISABLE CONSTRAINT EMP_SALARY_MIN;
ALTER TABLE employees DISABLE CONSTRAINT EMP_JOB_NN;
ALTER TABLE employees DISABLE CONSTRAINT EMP_HIRE_DATE_NN;
ALTER TABLE employees DISABLE CONSTRAINT EMP_EMAIL_NN;
ALTER TABLE employees DISABLE CONSTRAINT EMP_EMP_ID_PK CASCADE;
ALTER TABLE departments DISABLE CONSTRAINT DEPT_LOC_FK;
ALTER TABLE departments DISABLE CONSTRAINT DEPT_MGR_FK;
ALTER TABLE departments DISABLE CONSTRAINT DEPT_NAME_NN;
ALTER TABLE departments DISABLE CONSTRAINT DEPT_ID_PK CASCADE;

INSERT INTO departments (department_id, department_name, manager_id, location_id)
VALUES (10, 'Duplicate Dept', NULL, NULL);
INSERT INTO departments (department_id, department_name, manager_id, location_id)
VALUES (9999, NULL, NULL, NULL);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, job_id)
VALUES (100, 'Test', 'User', 'test@test.com', SYSDATE, NULL);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, job_id)
VALUES (9999, 'Test', NULL, 'otro@test.com', SYSDATE, NULL);
COMMIT;

DELETE FROM employees WHERE employee_id IN (9999) OR last_name IS NULL;
DELETE FROM departments WHERE department_id = 9999 OR department_name IS NULL;
DELETE FROM employees WHERE employee_id = 100 AND last_name = 'User';
DELETE FROM departments WHERE department_id = 10 AND department_name = 'Duplicate Dept';
COMMIT;

ALTER TABLE employees ENABLE CONSTRAINT EMP_EMP_ID_PK;
ALTER TABLE employees ENABLE CONSTRAINT EMP_EMAIL_UK;
ALTER TABLE employees ENABLE CONSTRAINT EMP_DEPT_FK;
ALTER TABLE employees ENABLE CONSTRAINT EMP_JOB_FK;
ALTER TABLE employees ENABLE CONSTRAINT EMP_MANAGER_FK;
ALTER TABLE employees ENABLE CONSTRAINT EMP_LAST_NAME_NN;
ALTER TABLE employees ENABLE CONSTRAINT EMP_SALARY_MIN;
ALTER TABLE employees ENABLE CONSTRAINT EMP_JOB_NN;
ALTER TABLE employees ENABLE CONSTRAINT EMP_HIRE_DATE_NN;
ALTER TABLE employees ENABLE CONSTRAINT EMP_EMAIL_NN;
ALTER TABLE departments ENABLE CONSTRAINT DEPT_ID_PK;
ALTER TABLE departments ENABLE CONSTRAINT DEPT_LOC_FK;
ALTER TABLE departments ENABLE CONSTRAINT DEPT_MGR_FK;
ALTER TABLE departments ENABLE CONSTRAINT DEPT_NAME_NN;

CREATE TABLE departments2 AS SELECT * FROM departments;
INSERT INTO departments2 VALUES (300, 'Marketing Digital', 100, 1700);
INSERT INTO departments2 VALUES (310, 'Inteligencia Artificial', 101, 1800);
INSERT INTO departments2 VALUES (320, 'Ciberseguridad', 102, 1900);
COMMIT;

SELECT * FROM departments2;

SET SERVEROUTPUT ON
BEGIN
    DBMS_OUTPUT.PUT_LINE('Inicio de transaccion');
    INSERT INTO departments2 VALUES (330, 'Data Science', 100, 1700);
    DBMS_OUTPUT.PUT_LINE('Fila insertada en departments2');
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Transaccion finalizada con COMMIT');
END;
/

INSERT INTO departments2 VALUES (340, 'Prueba Rollback', 100, 1700);
SELECT * FROM departments2 WHERE department_id = 340;
ROLLBACK;
SELECT * FROM departments2 WHERE department_id = 340;

SELECT l.group#, l.members, l.status, l.bytes/1024/1024 AS mb
FROM v$log l
ORDER BY l.group#;
```

