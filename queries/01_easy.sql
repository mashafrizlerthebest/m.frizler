select student_id, last_name, first_name, email 
from student 
where department_id = 1 and is_active 
order by last_name, first_name;