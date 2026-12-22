SELECT
    department,
    COUNT(worker_id) AS num_worker
FROM worker
GROUP BY department
HAVING COUNT(worker_id) < 4;
