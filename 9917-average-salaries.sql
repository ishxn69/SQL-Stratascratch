WITH dept_avg AS (
SELECT department, AVG(salary) AS av_sal
FROM employee
GROUP BY department
)
SELECT e.department, e.first_name, e.salary, d.av_sal
FROM employee e
JOIN dept_avg d
ON e.department = d.department
