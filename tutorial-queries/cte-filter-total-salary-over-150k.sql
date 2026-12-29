WITH dept_totals AS (
    SELECT department, SUM(salary) AS total_salary
    FROM employee
    GROUP BY department
)
SELECT
  department,
  total_salary
FROM dept_totals
-- filter by total_salary
WHERE total_salary > 150000;
