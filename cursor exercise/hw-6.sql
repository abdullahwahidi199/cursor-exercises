--
--CREATE TABLE products (
--    product_id    NUMBER PRIMARY KEY,
--    product_name  VARCHAR2(50),
--    category      VARCHAR2(50),
--    stock_qty     NUMBER
--);
--
--
--INSERT INTO products VALUES (1, 'Laptop', 'Electronics', 5);
--INSERT INTO products VALUES (2, 'Smartphone', 'Electronics', 20);
--INSERT INTO products VALUES (3, 'Keyboard', 'Electronics', 8);
--INSERT INTO products VALUES (4, 'Desk Chair', 'Furniture', 15);
--INSERT INTO products VALUES (5, 'Pen', 'Stationery', 3);
--
--COMMIT;

SET SERVEROUTPUT ON;

DECLARE
    CURSOR low_stock_cursor IS
        SELECT product_name, category, stock_qty
        FROM products
        WHERE stock_qty < 10;

    v_product_name products.product_name%TYPE;
    v_category     products.category%TYPE;
    v_stock_qty    products.stock_qty%TYPE;

BEGIN
   
    
    OPEN low_stock_cursor;
    LOOP
        FETCH low_stock_cursor INTO v_product_name, v_category, v_stock_qty;
        EXIT WHEN low_stock_cursor%NOTFOUND;
        
        DBMS_OUTPUT.PUT_LINE('Product: ' || v_product_name ||
                             ' | Category: ' || v_category ||
                             ' | Stock: ' || v_stock_qty);
    END LOOP;
    CLOSE low_stock_cursor;
END;
/
