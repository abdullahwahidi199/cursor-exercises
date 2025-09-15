--
--CREATE TABLE exam_results (
--    result_id    NUMBER PRIMARY KEY,
--    student_name VARCHAR2(50),
--    subject      VARCHAR2(50),
--    marks        NUMBER,
--    exam_date    DATE
--);
--
--
--INSERT INTO exam_results VALUES (101, 'Alice', 'Math', 85, SYSDATE);
--INSERT INTO exam_results VALUES (102, 'Bob', 'Math', 60, SYSDATE);
--INSERT INTO exam_results VALUES (103, 'Charlie', 'Math', 75, SYSDATE);
--INSERT INTO exam_results VALUES (104, 'David', 'Math', 50, SYSDATE);
--
--COMMIT;


set serveroutput on;

declare 
  v_avg_marks  NUMBER;
  cursor low_perf_cursor is
  select student_name,subject,marks 
  from exam_results
  where exam_date=(select max(exam_date) from exam_results)
   and marks<v_avg_marks;
   
  v_student_name  exam_results.student_name%TYPE;
  v_subject       exam_results.subject%TYPE;
  v_marks         exam_results.marks%TYPE;
  
begin
  select avg(marks) into v_avg_marks
  from exam_results
  WHERE exam_date = (SELECT MAX(exam_date) FROM exam_results);
  
  OPEN low_perf_cursor;
    LOOP
        FETCH low_perf_cursor INTO v_student_name, v_subject, v_marks;
        EXIT WHEN low_perf_cursor%NOTFOUND;

        DBMS_OUTPUT.PUT_LINE('Student: ' || v_student_name ||
                             ' | Subject: ' || v_subject ||
                             ' | Marks: ' || v_marks);
    END LOOP;
    CLOSE low_perf_cursor;
END;
/