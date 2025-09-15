--alter table employees add hire_date DATE;
--
--UPDATE employees SET hire_date = ADD_MONTHS(SYSDATE, -12*6) WHERE emp_name = 'Alice';  
--UPDATE employees SET hire_date = ADD_MONTHS(SYSDATE, -12*10) WHERE emp_name = 'Bob';   
--UPDATE employees SET hire_date = ADD_MONTHS(SYSDATE, -12*5) WHERE emp_name = 'Noor'; 
--UPDATE employees SET hire_date = ADD_MONTHS(SYSDATE, -12*15) WHERE emp_name = 'Bilal'; 
--UPDATE employees SET hire_date = ADD_MONTHS(SYSDATE, -12*3) WHERE emp_name = 'Omid';   
SET SERVEROUTPUT ON;

DECLARE
    CURSOR anniversary_cursor IS
        SELECT emp_name, hire_date,
               TRUNC(MONTHS_BETWEEN(SYSDATE, hire_date)/12) AS years_completed
        FROM employees
        WHERE EXTRACT(MONTH FROM hire_date) = EXTRACT(MONTH FROM SYSDATE)
          AND TRUNC(MONTHS_BETWEEN(SYSDATE, hire_date)/12) IN (5, 10, 15);

    v_emp_name         employees.emp_name%TYPE;
    v_hire_date        employees.hire_date%TYPE;
    v_years_completed  NUMBER;

BEGIN
    
    OPEN anniversary_cursor;
    LOOP
        FETCH anniversary_cursor INTO v_emp_name, v_hire_date, v_years_completed;
        EXIT WHEN anniversary_cursor%NOTFOUND;
        
        DBMS_OUTPUT.PUT_LINE('Employee: ' || v_emp_name ||
                             ' | Hire Date: ' || TO_CHAR(v_hire_date, 'DD-MON-YYYY') ||
                             ' | Years Completed: ' || v_years_completed);
    END LOOP;
    CLOSE anniversary_cursor;
END;
/
