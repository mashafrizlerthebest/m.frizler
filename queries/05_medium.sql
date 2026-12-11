select s.last_name, s.first_name, d.short_name 
from student as s 
left join department as d using (department_id) 
order by d.short_name nulls last, s.last_name;