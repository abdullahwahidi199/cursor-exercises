SET SERVEROUTPUT ON;

declare
  cursor high_salary_cursor is 
    select e.emp_name, e.salary, e.dept_name
    from employees e
    where e.salary >( select AVG(salary) from employees 
    where dept_name =e.dept_name);
    
    v_emp_name    employees.emp_name%type;
    v_salary      employees.salary%type;
    v_dept_name   employees.dept_name%type;
    
    
begin
  open high_salary_cursor;
  
  loop
    fetch high_salary_cursor into v_emp_name, v_salary, v_dept_name;
    exit when high_salary_cursor%NOTFOUND;
    
    dbms_output.put_line('name:' ||v_emp_name ||
                        ', salary:' || v_salary ||
                        ', department:' ||v_dept_name);
                        
  end loop;
  close high_salary_cursor;
  
end;
    
