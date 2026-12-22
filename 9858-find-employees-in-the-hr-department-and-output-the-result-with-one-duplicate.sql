-- select first_name, department from worker

-- group by department
-- having department = "HR";

--union allows us to combine two queries.
--union all -> allows duplicates.
SELECT
    first_name,
    department
FROM worker
GROUP BY department, first_name
HAVING department = 'HR'
UNION ALL
SELECT
    first_name,
    department
FROM worker
GROUP BY department, first_name
HAVING department = 'HR'

ORDER BY first_name, department
LIMIT 100;
