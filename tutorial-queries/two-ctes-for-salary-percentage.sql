WITH dept_totals AS (
  SELECT
    department,
    SUM(salary) AS total_salary
  FROM employee
  GROUP BY department
),
company_total AS (
    -- calculate company-wide total salary
    SELECT SUM(total_salary) AS grand_total
    FROM dept_totals
)
SELECT
  d.department,
d.total_salary,
ROUND((d.total_salary * 100.0) / NULLIF(c.grand_total, 0), 2) AS pct
FROM dept_totals d
CROSS JOIN company_total c
ORDER BY pct DESC;
