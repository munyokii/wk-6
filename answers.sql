-- Q1. A SQL query to showcase INNER JOIN implementation

-- e -> alias for the employees table
-- o -> alias for the offices table.
SELECT 
    e.firstName,
    e.lastName,
    e.email,
    o.officeCode
FROM employees AS e
INNER JOIN offices AS o -- INNER JOIN -> ensures only employees that have a matching officeCode in the offices table are returned.
ON e.officeCode = o.officeCode;
-- From the query above we are getting the columns firstName, lastName, email (from employees), and officeCode (from offices).


-- Q2. A SQL query to showcase LEFT JOIN implementation

-- p -> alias for the products table
-- pl -> alias for the productlines table.
SELECT 
    p.productName,
    p.productVendor,
    pl.productLine
FROM products AS p
LEFT JOIN productlines AS pl -- Productlines is the table joined from the left
ON p.productLine = pl.productLine;
-- From the query above we are getting the columns productName, productVendor (from product), and joining (productslines table)from the left using productLine column.


-- Q3. A SQL query to showcase RIGHT JOIN implementation

-- o -> alias for the orders table
-- c -> alias for the customers table.
SELECT 
    o.orderDate,
    o.shippedDate,
    o.status,
    c.customerNumber
FROM customers AS c
RIGHT JOIN orders AS o
ON c.customerNumber = o.customerNumber
ORDER BY o.orderDate ASC -- Ordering the results in ascending to get only the first
LIMIT 10; -- Getting first ten orders
-- The query joins customer tables to orders table from the right