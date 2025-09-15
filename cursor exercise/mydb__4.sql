--
--DROP TABLE invoices CASCADE CONSTRAINTS;
--DROP TABLE customers CASCADE CONSTRAINTS;
--
--
--CREATE TABLE customers (
--    cust_id     NUMBER PRIMARY KEY,
--    cust_name   VARCHAR2(50)
--);
--
--
--CREATE TABLE invoices (
--    invoice_id    NUMBER PRIMARY KEY,
--    cust_id       NUMBER REFERENCES customers(cust_id),
--    due_date      DATE,
--    pending_amt   NUMBER(10,2)
--);
--
--
--INSERT INTO customers VALUES (1, 'Walid');
--INSERT INTO customers VALUES (2, 'Noor');
--INSERT INTO customers VALUES (3, 'Ali Khan');
--
--
--INSERT INTO invoices VALUES (201, 1, SYSDATE - 70, 500); 
--INSERT INTO invoices VALUES (202, 1, SYSDATE - 30, 300);  
--INSERT INTO invoices VALUES (203, 2, SYSDATE - 90, 800);  
--INSERT INTO invoices VALUES (204, 3, SYSDATE - 10, 200);   
--INSERT INTO invoices VALUES (205, 3, SYSDATE - 100, 1200); 
--
--COMMIT;



SET SERVEROUTPUT ON;

DECLARE
    CURSOR overdue_invoices_cursor IS
        SELECT c.cust_name, i.invoice_id, i.due_date, i.pending_amt
        FROM invoices i
        JOIN customers c ON i.cust_id = c.cust_id
        WHERE i.due_date < SYSDATE - 60;

    v_cust_name   customers.cust_name%TYPE;
    v_invoice_id  invoices.invoice_id%TYPE;
    v_due_date    invoices.due_date%TYPE;
    v_pending_amt invoices.pending_amt%TYPE;

BEGIN
    
    
    OPEN overdue_invoices_cursor;
    LOOP
        FETCH overdue_invoices_cursor INTO v_cust_name, v_invoice_id, v_due_date, v_pending_amt;
        EXIT WHEN overdue_invoices_cursor%NOTFOUND;
        
        DBMS_OUTPUT.PUT_LINE('Customer: ' || v_cust_name ||
                             ' | Invoice ID: ' || v_invoice_id ||
                             ' | Due Date: ' || TO_CHAR(v_due_date, 'DD-MON-YYYY') ||
                             ' | Pending Amount: ' || v_pending_amt);
    END LOOP;
    CLOSE overdue_invoices_cursor;
END;
/


