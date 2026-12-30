--grouping bonuses together in sf_bonus
WITH total_bonus AS (
    SELECT
        worker_ref_id,
        SUM(bonus) AS total_bonus
    FROM sf_bonus
    GROUP BY worker_ref_id
),

--disregarding employees without bonus
emp_with_bonus AS (
    SELECT
        e.id,
        e.first_name,
        e.sex,
        e.employee_title,
        e.salary,
        b.total_bonus
    FROM sf_employee AS e
    INNER JOIN total_bonus AS b
        ON e.id = b.worker_ref_id
),

-- average total compensation for each employee by employee_title and gender
total_compensation AS (
    SELECT
        sex,
        employee_title,
        AVG(salary + total_bonus) AS avg_total_comp
    FROM emp_with_bonus
    GROUP BY employee_title, sex
)

--output -> employee title, gender, average total compensation
SELECT
    employee_title,
    sex,
    avg_total_comp AS compensation
FROM total_compensation
ORDER BY compensation DESC;
