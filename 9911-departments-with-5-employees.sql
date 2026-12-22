select department
from employee
group by department
having count(DISTINCT id) >= 5; --Alice could hold 2 roles in the same department
