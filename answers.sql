-- Q1. A SQL query to showcase INNER JOIN implementation

-- e -> alias for the employees table
-- o -> alias for the offices table.
SELECT 
    e.firstName,
    e.lastName,
    e.email,
    o.officeCode
FROM employees e
INNER JOIN offices o -- INNER JOIN -> ensures only employees that have a matching officeCode in the offices table are returned.
ON e.officeCode = o.officeCode;
-- From the query above we are getting the columns firstName, lastName, email (from employees), and officeCode (from offices).