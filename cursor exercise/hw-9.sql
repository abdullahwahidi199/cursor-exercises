--
--
--CREATE TABLE sales (
--    sale_id       NUMBER PRIMARY KEY,
--    salesperson   VARCHAR2(50),
--    sale_amount   NUMBER(10,2),
--    sale_date     DATE
--);
--
--
--INSERT INTO sales VALUES (1, 'Alice', 5000, SYSDATE - 10);
--INSERT INTO sales VALUES (2, 'Alice', 3000, SYSDATE - 5);
--INSERT INTO sales VALUES (3, 'Bob', 7000, SYSDATE - 15);
--INSERT INTO sales VALUES (4, 'Charlie', 2000, SYSDATE - 20);
--INSERT INTO sales VALUES (5, 'Bob', 1000, SYSDATE - 40); -- last month, ignored
--
--COMMIT;


SET SERVEROUTPUT ON;

DECLARE
    CURSOR sales_cursor IS
        SELECT salesperson, SUM(sale_amount) AS total_sales
        FROM sales
        WHERE TRUNC(sale_date, 'MM') = TRUNC(SYSDATE, 'MM')
        GROUP BY salesperson;

    v_salesperson  sales.salesperson%TYPE;
    v_total_sales  NUMBER;
    v_commission   NUMBER;

BEGIN
   
    OPEN sales_cursor;
    LOOP
        FETCH sales_cursor INTO v_salesperson, v_total_sales;
        EXIT WHEN sales_cursor%NOTFOUND;
        
        v_commission := v_total_sales * 0.05;
        
        DBMS_OUTPUT.PUT_LINE('Salesperson: ' || v_salesperson ||
                             ' | Total Sales: ' || v_total_sales ||
                             ' | Commission (5%): ' || v_commission);
    END LOOP;
    CLOSE sales_cursor;
END;
/
