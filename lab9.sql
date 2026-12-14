SELECT
    category,
    COUNT(*) AS product_count
FROM Products
GROUP BY category;


SELECT
    SUM(quantity * price_per_unit) AS total_revenue
FROM Order_Items;


SELECT
    Customers.full_name,
    COUNT(Orders.order_id) AS order_count
FROM Customers
LEFT JOIN Orders
    ON Customers.customer_id = Orders.customer_id
GROUP BY Customers.customer_id, Customers.full_name;


SELECT
    AVG(order_total) AS average_check
FROM (
    SELECT
        order_id,
        SUM(quantity * price_per_unit) AS order_total
    FROM Order_Items
    GROUP BY order_id
) AS order_totals;


SELECT
    status,
    COUNT(*) AS order_count
FROM Orders
GROUP BY status;


SELECT
    category,
    COUNT(*) AS product_count
FROM Products
GROUP BY category
HAVING COUNT(*) > 1;


SELECT
    Customers.full_name,
    COUNT(Orders.order_id) AS order_count
FROM Customers
INNER JOIN Orders
    ON Customers.customer_id = Orders.customer_id
GROUP BY Customers.customer_id, Customers.full_name
HAVING COUNT(Orders.order_id) > 1;


WITH product_sales AS (
    SELECT
        Products.product_id,
        Products.product_name,
        SUM(Order_Items.quantity) AS total_sold
    FROM Products
    INNER JOIN Order_Items
        ON Products.product_id = Order_Items.product_id
    GROUP BY Products.product_id, Products.product_name
)
SELECT
    product_name,
    total_sold
FROM product_sales
WHERE total_sold = (
    SELECT MAX(total_sold)
    FROM product_sales
);