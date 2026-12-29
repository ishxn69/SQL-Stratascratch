WITH highest_paid AS (
    SELECT
        department,
        MAX(salary) AS highest_salary
    FROM employee
    GROUP BY department
)

SELECT
    e.department,
    e.first_name,
    e.salary
FROM employee AS e
JOIN
    highest_paid AS h
ON e.salary = h.highest_salary
AND e.department = h.department;

-- if department level check is not included, we can wrongly match
-- an employee whose salary matches one of the highest earning salaries
-- but is not the highest earner in their department.
-- Eg. Charlie from sales earns 80, which is not the highest in sales but is highest in HR,
-- Charlie will be included in query because there was not department check.
