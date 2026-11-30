SELECT
    Customers.full_name,
    Orders.order_date
FROM Customers
INNER JOIN Orders
ON Customers.customer_id = Orders.customer_id;
SELECT Customers.full_name
FROM Customers
LEFT JOIN Orders
ON Customers.customer_id = Orders.customer_id
WHERE Orders.order_id IS NULL;
SELECT
    Products.product_name,
    Order_Items.quantity,
    Order_Items.price_per_unit
FROM Order_Items
INNER JOIN Products
ON Order_Items.product_id = Products.product_id
WHERE Order_Items.order_id = 1;
SELECT full_name
FROM Customers
WHERE customer_id IN (
    SELECT customer_id
    FROM Orders
    WHERE order_id IN (
        SELECT order_id
        FROM Order_Items
        WHERE product_id = (
            SELECT product_id
            FROM Products
            WHERE product_name = 'Смартфон'
        )
    )
);
SELECT product_name, price
FROM Products
WHERE price > (
    SELECT AVG(price)
    FROM Products
);
SELECT Orders.order_id, Orders.order_date
FROM Orders
WHERE EXISTS (
    SELECT 1
    FROM Order_Items
    INNER JOIN Products
    ON Order_Items.product_id = Products.product_id
    WHERE Order_Items.order_id = Orders.order_id
    AND Products.price > 100000
);
SELECT Customers.full_name
FROM Customers
LEFT JOIN (
    SELECT DISTINCT Orders.customer_id
    FROM Orders
    INNER JOIN Order_Items
    ON Orders.order_id = Order_Items.order_id
    INNER JOIN Products
    ON Order_Items.product_id = Products.product_id
    WHERE Products.product_name = 'Ноутбук'
) AS Laptop_Customers
ON Customers.customer_id = Laptop_Customers.customer_id
WHERE Laptop_Customers.customer_id IS NULL;
SELECT full_name
FROM Customers
WHERE customer_id NOT IN (
    SELECT Orders.customer_id
    FROM Orders
    INNER JOIN Order_Items
    ON Orders.order_id = Order_Items.order_id
    INNER JOIN Products
    ON Order_Items.product_id = Products.product_id
    WHERE Products.product_name = 'Ноутбук'
    AND Orders.customer_id IS NOT NULL
);
SELECT Products.product_name
FROM Products
LEFT JOIN Order_Items
ON Products.product_id = Order_Items.product_id
WHERE Order_Items.product_id IS NULL;
SELECT
    Customers.full_name,
    Products.product_name,
    Order_Items.quantity
FROM Customers
FULL OUTER JOIN Orders
ON Customers.customer_id = Orders.customer_id
FULL OUTER JOIN Order_Items
ON Orders.order_id = Order_Items.order_id
FULL OUTER JOIN Products
ON Order_Items.product_id = Products.product_id;
SELECT DISTINCT Customers.full_name
FROM Customers
INNER JOIN Orders
ON Customers.customer_id = Orders.customer_id
INNER JOIN Order_Items
ON Orders.order_id = Order_Items.order_id
INNER JOIN Products
ON Order_Items.product_id = Products.product_id
WHERE Products.price = (
    SELECT MAX(price)
    FROM Products
);
SELECT full_name
FROM Customers
WHERE customer_id IN (
    SELECT customer_id
    FROM Orders
    WHERE order_id IN (
        SELECT order_id
        FROM Order_Items
        WHERE product_id IN (
            SELECT product_id
            FROM Products
            WHERE price = (
                SELECT MAX(price)
                FROM Products
            )
        )
    )
);
SELECT
    Customers.full_name,
    Products.category
FROM Customers
CROSS JOIN (
    SELECT DISTINCT category
    FROM Products
) AS Products
ORDER BY Customers.full_name, Products.category;
SELECT
    NewCustomer.full_name AS new_customer,
    Referrer.full_name AS recommended_by
FROM Customers AS NewCustomer
LEFT JOIN Customers AS Referrer
ON NewCustomer.recommended_by = Referrer.customer_id;
