Error starting at line : 2 in command -
DROP TABLE orders CASCADE CONSTRAINTS
Error report -
SQL Error: ORA-00942: table or view does not exist
00942. 00000 -  "table or view does not exist"
*Cause:    
*Action:

Error starting at line : 3 in command -
DROP TABLE customers CASCADE CONSTRAINTS
Error report -
SQL Error: ORA-00942: table or view does not exist
00942. 00000 -  "table or view does not exist"
*Cause:    
*Action:

Table CUSTOMERS created.


Table ORDERS created.


1 row inserted.


1 row inserted.


1 row inserted.


1 row inserted.


1 row inserted.


1 row inserted.


1 row inserted.


1 row inserted.


Commit complete.

Error starting at line : 3 in command -
declare 
    cursor cust_oreders_cursor is
    select c.cust_name,
      count(o.order_id) as total_orders,
      sum(o.amount) as total_amount
      
    from customers c
    join orders o on c.cust_id=o.cust_id
    
    where o.orders_date >= sysdate-30
    group by c.cust_name;
  
  
  v_cust_name cutomers.cust_name%type;
  v_total_orders  Number;
  v_total_amount   Number;
  

BEGIN
    DBMS_OUTPUT.PUT_LINE('Customer Orders in Last 30 Days:');
    DBMS_OUTPUT.PUT_LINE('--------------------------------');
    
    OPEN cust_orders_cursor;
    LOOP
        FETCH cust_orders_cursor INTO v_cust_name, v_total_orders, v_total_amount;
        EXIT WHEN cust_orders_cursor%NOTFOUND;
        
        DBMS_OUTPUT.PUT_LINE('Customer: ' || v_cust_name ||
                             ' | Orders: ' || v_total_orders ||
                             ' | Total Amount: ' || v_total_amount);
    END LOOP;
    CLOSE cust_orders_cursor;
END;
Error report -
ORA-06550: line 10, column 11:
PL/SQL: ORA-00904: "O"."ORDERS_DATE": invalid identifier
ORA-06550: line 3, column 5:
PL/SQL: SQL Statement ignored
ORA-06550: line 14, column 15:
PLS-00201: identifier 'CUTOMERS.CUST_NAME' must be declared
ORA-06550: line 14, column 15:
PL/SQL: Item ignored
ORA-06550: line 23, column 10:
PLS-00201: identifier 'CUST_ORDERS_CURSOR' must be declared
ORA-06550: line 23, column 5:
PL/SQL: SQL Statement ignored
ORA-06550: line 25, column 15:
PLS-00201: identifier 'CUST_ORDERS_CURSOR' must be declared
ORA-06550: line 25, column 9:
PL/SQL: SQL Statement ignored
ORA-06550: line 26, column 19:
PLS-00201: identifier 'CUST_ORDERS_CURSOR' must be declared
ORA-06550: line 26, column 9:
PL/SQL: Statement ignored
ORA-06550: line 28, column 46:
PLS-00320: the declaration of the type of this expression is incomplete or malformed
ORA-06550: line 28, column 9:
PL/SQL: Statement ignored
ORA-06550: line 32, column 11:
PLS-00201: identifier 'CUST_ORDERS_CURSOR' must be declared
ORA-06550: line 32, column 5:
PL/SQL: SQL Statement ignored
06550. 00000 -  "line %s, column %s:\n%s"
*Cause:    Usually a PL/SQL compilation error.
*Action:
Error starting at line : 3 in command -
declare 
    cursor cust_orders_cursor is
    select c.cust_name,
      count(o.order_id) as total_orders,
      sum(o.amount) as total_amount
      
    from customers c
    join orders o on c.cust_id=o.cust_id
    
    where o.orders_date >= sysdate-30
    group by c.cust_name;
  
  
  v_cust_name cutomers.cust_name%type;
  v_total_orders  Number;
  v_total_amount   Number;
  

BEGIN
    DBMS_OUTPUT.PUT_LINE('Customer Orders in Last 30 Days:');
    DBMS_OUTPUT.PUT_LINE('--------------------------------');
    
    OPEN cust_orders_cursor;
    LOOP
        FETCH cust_orders_cursor INTO v_cust_name, v_total_orders, v_total_amount;
        EXIT WHEN cust_orders_cursor%NOTFOUND;
        
        DBMS_OUTPUT.PUT_LINE('Customer: ' || v_cust_name ||
                             ' | Orders: ' || v_total_orders ||
                             ' | Total Amount: ' || v_total_amount);
    END LOOP;
    CLOSE cust_orders_cursor;
END;
Error report -
ORA-06550: line 10, column 11:
PL/SQL: ORA-00904: "O"."ORDERS_DATE": invalid identifier
ORA-06550: line 3, column 5:
PL/SQL: SQL Statement ignored
ORA-06550: line 14, column 15:
PLS-00201: identifier 'CUTOMERS.CUST_NAME' must be declared
ORA-06550: line 14, column 15:
PL/SQL: Item ignored
ORA-06550: line 25, column 39:
PLS-00320: the declaration of the type of this expression is incomplete or malformed
ORA-06550: line 25, column 9:
PL/SQL: SQL Statement ignored
ORA-06550: line 28, column 46:
PLS-00320: the declaration of the type of this expression is incomplete or malformed
ORA-06550: line 28, column 9:
PL/SQL: Statement ignored
06550. 00000 -  "line %s, column %s:\n%s"
*Cause:    Usually a PL/SQL compilation error.
*Action:
PL/SQL procedure successfully completed.

Customer: Jane Smith | Orders: 1 | Total Amount: 500
Customer: Ali Khan | Orders: 1 | Total Amount: 1000
Customer: John Doe | Orders: 2 | Total Amount: 350

