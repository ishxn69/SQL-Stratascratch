-- job title should be in title table
-- output - job title(s) with the highest salary
    -- if multiple, include all, sort by alphabetical order.
select title.worker_title as title --note: table name is specified for readability, avoiding confusion with duplicate row names, and future proofing any modifications to the database.
from worker
join title
on worker.worker_id = title.worker_ref_id
where salary = (
select max(worker.salary) from worker
join title
on worker.worker_id = title.worker_ref_id
where title.worker_title IS NOT NULL -- may result in a match with empty worker title, which is what we don't want. It needs to be official job title.
)
order by worker_title asc;
