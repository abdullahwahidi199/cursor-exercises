SET SERVEROUTPUT ON;

DECLARE
    CURSOR top_emps_cursor IS
        SELECT dept_name, emp_name, salary
        FROM (
            SELECT dept_name, emp_name, salary,
                   RANK() OVER (PARTITION BY dept_name ORDER BY salary DESC) AS rnk
            FROM employees
        )
        WHERE rnk <= 3
        ORDER BY dept_name, salary DESC;

    v_dept_name employees.dept_name%TYPE;
    v_emp_name  employees.emp_name%TYPE;
    v_salary    employees.salary%TYPE;

BEGIN
    
    
    OPEN top_emps_cursor;
    LOOP
        FETCH top_emps_cursor INTO v_dept_name, v_emp_name, v_salary;
        EXIT WHEN top_emps_cursor%NOTFOUND;
        
        DBMS_OUTPUT.PUT_LINE('Dept: ' || v_dept_name ||
                             ' | Name: ' || v_emp_name ||
                             ' | Salary: ' || v_salary);
    END LOOP;
    CLOSE top_emps_cursor;
END;
/
