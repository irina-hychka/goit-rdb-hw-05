USE hw_3;

-- ЗАВДАННЯ 1: Вкладений запит в SELECT

SELECT 
    od.*,
    (SELECT o.customer_id 
     FROM orders o 
     WHERE o.id = od.order_id) AS customer_id
FROM order_details od;


-- ЗАВДАННЯ 2: Вкладений запит в WHERE

SELECT od.*
FROM order_details od
WHERE od.order_id IN (
    SELECT o.id 
    FROM orders o 
    WHERE o.shipper_id = 3
);


-- ЗАВДАННЯ 3: Вкладений запит в FROM

SELECT 
    order_id,
    AVG(quantity) AS avg_quantity
FROM (
    SELECT order_id, quantity
    FROM order_details
    WHERE quantity > 10
) AS filtered_orders
GROUP BY order_id;


-- ЗАВДАННЯ 4: Використання WITH (CTE)

WITH temp AS (
    SELECT order_id, quantity
    FROM order_details
    WHERE quantity > 10
)
SELECT 
    order_id,
    AVG(quantity) AS avg_quantity
FROM temp
GROUP BY order_id;


-- ЗАВДАННЯ 5: Створення функції

DROP FUNCTION IF EXISTS divide_floats;

DELIMITER //

CREATE FUNCTION divide_floats(numerator FLOAT, denominator FLOAT)
RETURNS FLOAT
DETERMINISTIC
NO SQL
BEGIN
    -- Перевірка на ділення на нуль
    IF denominator = 0 THEN
        RETURN NULL;
    ELSE
        RETURN numerator / denominator;
    END IF;
END //

DELIMITER ;

-- Застосування функції до quantity з order_details
-- Ділимо quantity на 2.5 (довільне число)
SELECT 
    id,
    order_id,
    product_id,
    quantity,
    divide_floats(quantity, 2.5) AS divided_quantity
FROM order_details
LIMIT 10;
