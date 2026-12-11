select d.short_name, count(s.student_id) as students 
from department as d 
left join student as s using (department_id) 
group by d.department_id, d.short_name 
order by students desc, d.short_name;